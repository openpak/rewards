package api

import (
	"net/http"
	"net/http/httptest"
	"testing"
)

func TestConsoleUserGuards(t *testing.T) {
	srv := &Server{
		InternalKey: ikey,
		RatePerMin:  2,
	}
	var gotAcct string
	h := srv.consoleUser(func(w http.ResponseWriter, _ *http.Request, acct string) {
		gotAcct = acct
		out(w, http.StatusOK, map[string]any{"account": acct})
	})

	// Missing internal key -> 401
	rec := httptest.NewRecorder()
	req := httptest.NewRequest(http.MethodGet, "/internal/v1/console/me", nil)
	req.Header.Set("X-OpenPak-Account", alice)
	h.ServeHTTP(rec, req)
	if rec.Code != http.StatusUnauthorized {
		t.Fatalf("missing key: got %d, want 401", rec.Code)
	}

	// Wrong internal key -> 401
	rec = httptest.NewRecorder()
	req = httptest.NewRequest(http.MethodGet, "/internal/v1/console/me", nil)
	req.Header.Set("X-Internal-Key", "wrong-key")
	req.Header.Set("X-OpenPak-Account", alice)
	h.ServeHTTP(rec, req)
	if rec.Code != http.StatusUnauthorized {
		t.Fatalf("wrong key: got %d, want 401", rec.Code)
	}

	// Missing or malformed X-OpenPak-Account -> 400
	for _, bad := range []string{"", "not-a-uuid", "../alice"} {
		rec = httptest.NewRecorder()
		req = httptest.NewRequest(http.MethodGet, "/internal/v1/console/me", nil)
		req.Header.Set("X-Internal-Key", ikey)
		if bad != "" {
			req.Header.Set("X-OpenPak-Account", bad)
		}
		h.ServeHTTP(rec, req)
		if rec.Code != http.StatusBadRequest {
			t.Fatalf("bad account %q: got %d, want 400", bad, rec.Code)
		}
	}

	// Valid key + uppercase UUID -> 200 and normalized lowercase
	rec = httptest.NewRecorder()
	req = httptest.NewRequest(http.MethodGet, "/internal/v1/console/me", nil)
	req.Header.Set("X-Internal-Key", ikey)
	req.Header.Set("X-OpenPak-Account", "AAAAAAAA-0000-0000-0000-000000000001")
	h.ServeHTTP(rec, req)
	if rec.Code != http.StatusOK || gotAcct != alice {
		t.Fatalf("valid call: code=%d acct=%q", rec.Code, gotAcct)
	}

	// Second call succeeds, third hits rate limit -> 429
	rec = httptest.NewRecorder()
	h.ServeHTTP(rec, req)
	if rec.Code != http.StatusOK {
		t.Fatalf("second call: got %d, want 200", rec.Code)
	}
	rec = httptest.NewRecorder()
	h.ServeHTTP(rec, req)
	if rec.Code != http.StatusTooManyRequests {
		t.Fatalf("third call: got %d, want 429", rec.Code)
	}
}
