package api

import (
	"bytes"
	"context"
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"os"
	"strings"
	"testing"
	"time"

	"github.com/openpak/rewards/internal/core"
	"github.com/openpak/rewards/internal/rules"
	"github.com/openpak/rewards/internal/store"
)

const (
	alice = "aaaaaaaa-0000-0000-0000-000000000001"
	admin = "cccccccc-0000-0000-0000-000000000003"
	ikey  = "internal-key-internal-key-internal-key"
	akey  = "admin-key-admin-key-admin-key-admin-k"
	ekey  = "events-key-events-key-events-key-ev"
	bob   = "bbbbbbbb-0000-0000-0000-000000000002"
)

type ident map[string]string

func (i ident) Whoami(_ context.Context, b string) (string, error) {
	if a, ok := i[b]; ok {
		return a, nil
	}
	return "", core.ErrUnauthenticated
}

func setup(t *testing.T) (*httptest.Server, *store.Store) {
	t.Helper()
	url := os.Getenv("REWARDS_TEST_DATABASE_URL")
	if url == "" {
		t.Skip("REWARDS_TEST_DATABASE_URL not set")
	}
	ctx := context.Background()
	s, err := store.Open(ctx, url, t.TempDir(), rules.Default())
	if err != nil {
		t.Fatal(err)
	}
	s.Pool().Exec(ctx, `DROP SCHEMA public CASCADE; CREATE SCHEMA public`)
	s.Close()
	if s, err = store.Open(ctx, url, t.TempDir(), rules.Default()); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(s.Close)
	srv := httptest.NewServer((&Server{Store: s, Core: ident{"tok-alice": alice}, Dir: fakeDir{}, EventsKey: ekey, InternalKey: ikey, AdminKey: akey, RatePerMin: 1000}).Handler())
	t.Cleanup(srv.Close)
	return srv, s
}

func do(t *testing.T, method, url string, hdr map[string]string, body any) (int, map[string]any) {
	t.Helper()
	var rd *bytes.Reader
	if raw, ok := body.([]byte); ok {
		rd = bytes.NewReader(raw)
	} else if body != nil {
		b, _ := json.Marshal(body)
		rd = bytes.NewReader(b)
	} else {
		rd = bytes.NewReader(nil)
	}
	req, _ := http.NewRequest(method, url, rd)
	for k, v := range hdr {
		req.Header.Set(k, v)
	}
	resp, err := http.DefaultClient.Do(req)
	if err != nil {
		t.Fatal(err)
	}
	defer resp.Body.Close()
	m := map[string]any{}
	json.NewDecoder(resp.Body).Decode(&m)
	return resp.StatusCode, m
}

func TestAuthBoundaries(t *testing.T) {
	srv, _ := setup(t)
	u := srv.URL
	if c, _ := do(t, "GET", u+"/healthz", nil, nil); c != 200 {
		t.Fatalf("healthz %d", c)
	}
	if c, _ := do(t, "GET", u+"/v1/catalog", nil, nil); c != 200 {
		t.Fatalf("catalog is public: %d", c)
	}
	if c, _ := do(t, "GET", u+"/v1/me", nil, nil); c != 401 {
		t.Fatalf("me without a session: %d", c)
	}
	if c, _ := do(t, "GET", u+"/v1/me", map[string]string{"Authorization": "Bearer nope"}, nil); c != 401 {
		t.Fatalf("me with a bad session: %d", c)
	}
	if c, _ := do(t, "GET", u+"/v1/me", map[string]string{"Authorization": "Bearer tok-alice"}, nil); c != 200 {
		t.Fatalf("me: %d", c)
	}
	adm := "/internal/v1/admin/stats"
	if c, _ := do(t, "GET", u+adm, nil, nil); c != 401 {
		t.Fatalf("admin without key: %d", c)
	}
	if c, _ := do(t, "GET", u+adm, map[string]string{"X-Admin-Key": ikey, "X-Admin-Actor": admin}, nil); c != 401 {
		t.Fatalf("the website key is not the admin key: %d", c)
	}
	if c, _ := do(t, "GET", u+adm, map[string]string{"X-Admin-Key": akey}, nil); c != 400 {
		t.Fatalf("admin without actor: %d", c)
	}
	if c, _ := do(t, "GET", u+adm, map[string]string{"X-Admin-Key": akey, "X-Admin-Actor": admin}, nil); c != 200 {
		t.Fatalf("admin: %d", c)
	}
	if c, _ := do(t, "GET", u+"/internal/v1/adapter/entitlements?account="+alice+"&platform=web", map[string]string{"X-Admin-Key": akey}, nil); c != 401 {
		t.Fatalf("adapter routes need the internal key: %d", c)
	}
	// A user session cannot reach admin or adapter routes.
	if c, _ := do(t, "GET", u+adm, map[string]string{"Authorization": "Bearer tok-alice"}, nil); c != 401 {
		t.Fatalf("user on admin: %d", c)
	}
}

func TestShopFlowThroughHTTP(t *testing.T) {
	srv, _ := setup(t)
	u := srv.URL
	ah := map[string]string{"X-Admin-Key": akey, "X-Admin-Actor": admin}
	uh := map[string]string{"Authorization": "Bearer tok-alice"}

	if c, _ := do(t, "POST", u+"/internal/v1/admin/items", ah, map[string]any{"id": "badge-x", "kind": "badge", "name": "X", "price": 40, "platforms": []string{"web"}}); c != 200 {
		t.Fatalf("create item %d", c)
	}
	if c, _ := do(t, "POST", u+"/internal/v1/admin/items/badge-x/state", ah, map[string]any{"state": "active"}); c != 400 {
		t.Fatalf("activate without assets %d", c)
	}
	h := map[string]string{"X-Admin-Key": akey, "X-Admin-Actor": admin, "Content-Type": "image/png"}
	if c, _ := do(t, "PUT", u+"/internal/v1/admin/items/badge-x/asset?platform=web&role=asset", h, []byte("a")); c != 200 {
		t.Fatalf("asset %d", c)
	}
	if c, _ := do(t, "PUT", u+"/internal/v1/admin/items/badge-x/asset?platform=web&role=preview", h, []byte("p")); c != 200 {
		t.Fatalf("preview %d", c)
	}
	if c, _ := do(t, "POST", u+"/internal/v1/admin/items/badge-x/state", ah, map[string]any{"state": "active"}); c != 204 {
		t.Fatalf("activate %d", c)
	}
	if c, body := do(t, "GET", u+"/v1/catalog?kind=badge", nil, nil); c != 200 || len(body["items"].([]any)) != 1 {
		t.Fatalf("catalog %d %v", c, body)
	}
	if c, _ := do(t, "POST", u+"/v1/me/redeem", uh, map[string]any{"item_id": "badge-x"}); c != 402 {
		t.Fatalf("no points should be 402, got %d", c)
	}
	if c, _ := do(t, "POST", u+"/internal/v1/admin/accounts/"+alice+"/adjust", ah, map[string]any{"delta": 100, "reason": "welcome"}); c != 200 {
		t.Fatalf("adjust %d", c)
	}
	if c, body := do(t, "POST", u+"/v1/me/redeem", uh, map[string]any{"item_id": "badge-x"}); c != 201 || body["balance"].(float64) != 60 {
		t.Fatalf("redeem %d %v", c, body)
	}
	if c, _ := do(t, "POST", u+"/v1/me/redeem", uh, map[string]any{"item_id": "badge-x"}); c != 409 {
		t.Fatalf("owned should be 409, got %d", c)
	}
	if c, _ := do(t, "PUT", u+"/v1/me/equipped/badge", uh, map[string]any{"item_id": "badge-x"}); c != 204 {
		t.Fatalf("equip %d", c)
	}
	req, _ := http.NewRequest("GET", u+"/v1/me/items/badge-x/asset?platform=web", nil)
	req.Header.Set("Authorization", "Bearer tok-alice")
	resp, _ := http.DefaultClient.Do(req)
	b := new(strings.Builder)
	buf := make([]byte, 16)
	n, _ := resp.Body.Read(buf)
	b.Write(buf[:n])
	resp.Body.Close()
	if resp.StatusCode != 200 || b.String() != "a" || resp.Header.Get("ETag") == "" {
		t.Fatalf("owner asset: %d %q", resp.StatusCode, b.String())
	}
	if c, body := do(t, "GET", u+"/internal/v1/adapter/entitlements?account="+alice+"&platform=web", map[string]string{"X-Internal-Key": ikey}, nil); c != 200 || len(body["entitlements"].([]any)) != 1 {
		t.Fatalf("entitlements %d %v", c, body)
	}
	// Private by default; opt in; then public.
	if _, body := do(t, "GET", u+"/internal/v1/accounts/"+alice+"/showcase", map[string]string{"X-Internal-Key": ikey}, nil); len(body["equipped"].(map[string]any)) != 0 {
		t.Fatalf("showcase leaked: %v", body)
	}
	do(t, "PUT", u+"/v1/me/settings", uh, map[string]any{"showcase_public": true})
	if _, body := do(t, "GET", u+"/internal/v1/accounts/"+alice+"/showcase", map[string]string{"X-Internal-Key": ikey}, nil); body["equipped"].(map[string]any)["badge"] != "badge-x" {
		t.Fatalf("showcase: %v", body)
	}
	// A user cannot see another user's asset: unknown item for bob-like token.
	if c, _ := do(t, "DELETE", u+"/v1/me", uh, nil); c != 204 {
		t.Fatalf("erase %d", c)
	}
	if _, body := do(t, "GET", u+"/v1/me", uh, nil); body["account"].(map[string]any)["balance"].(float64) != 0 {
		t.Fatalf("erased account kept balance: %v", body)
	}
}

func TestUpcomingCatalog(t *testing.T) {
	srv, _ := setup(t)
	u := srv.URL
	ah := map[string]string{"X-Admin-Key": akey, "X-Admin-Actor": admin}
	ih := map[string]string{"X-Admin-Key": akey, "X-Admin-Actor": admin, "Content-Type": "image/png"}
	mk := func(id string, from, until time.Time) {
		t.Helper()
		it := map[string]any{"id": id, "kind": "badge", "name": id, "price": 40, "platforms": []string{"web"}, "available_from": from}
		if !until.IsZero() {
			it["available_until"] = until
		}
		if c, _ := do(t, "POST", u+"/internal/v1/admin/items", ah, it); c != 200 {
			t.Fatalf("create %s %d", id, c)
		}
		for _, role := range []string{"asset", "preview"} {
			if c, _ := do(t, "PUT", u+"/internal/v1/admin/items/"+id+"/asset?platform=web&role="+role, ih, []byte("a")); c != 200 {
				t.Fatalf("asset %s %d", id, c)
			}
		}
		if c, _ := do(t, "POST", u+"/internal/v1/admin/items/"+id+"/state", ah, map[string]any{"state": "active"}); c != 204 {
			t.Fatalf("activate %s %d", id, c)
		}
	}
	now := time.Now()
	mk("badge-soon", now.Add(48*time.Hour), time.Time{})
	mk("badge-later", now.Add(96*time.Hour), time.Time{})
	mk("badge-closed", now.Add(48*time.Hour), now.Add(-time.Hour))
	mk("badge-now", now.Add(-time.Hour), time.Time{})
	_, body := do(t, "GET", u+"/v1/catalog?upcoming=1", nil, nil)
	items := body["items"].([]any)
	if len(items) != 2 || items[0].(map[string]any)["id"] != "badge-soon" || items[1].(map[string]any)["id"] != "badge-later" {
		t.Fatalf("upcoming %v", body)
	}
	if items[0].(map[string]any)["available_from"] == nil {
		t.Fatalf("the date is part of the answer: %v", items[0])
	}
	_, plain := do(t, "GET", u+"/v1/catalog", nil, nil)
	current := 0
	for _, row := range plain["items"].([]any) {
		switch row.(map[string]any)["id"] {
		case "badge-now":
			current++
		case "badge-soon", "badge-later", "badge-closed":
			t.Fatal("unavailable badge in plain catalogue")
		}
	}
	if current != 1 {
		t.Fatalf("current badge appeared %d times", current)
	}
	if c, _ := do(t, "POST", u+"/v1/me/redeem", map[string]string{"Authorization": "Bearer tok-alice"}, map[string]any{"item_id": "badge-soon"}); c == 201 {
		t.Fatal("an upcoming item must not be buyable")
	}
}

func TestSharedRoomsPrivateAndDeduplicated(t *testing.T) {
	srv, db := setup(t)
	url := srv.URL + "/internal/v1/admin/shared-rooms"
	if c, _ := do(t, "GET", url, nil, nil); c != 401 {
		t.Fatal(c)
	}
	if c, _ := do(t, "GET", url, map[string]string{"X-Admin-Key": akey}, nil); c != 400 {
		t.Fatal(c)
	}
	_, err := db.Pool().Exec(context.Background(), `
 INSERT INTO events(event_id,source,account_id,metric,delta,keys,state,occurred_at)
 SELECT n::text,'switch-nex-arms',acct,'game_sessions.arms',1,ARRAY[room],state,now()-age
 FROM (VALUES (1,'a','private','counted',interval '1 hour'),(2,'b','private','counted','1 hour'),
 (3,'a','private','counted','1 hour'),(4,'a','old','counted','8 days'),(5,'b','old','counted','8 days'),
 (6,'a','single','counted','1 hour'),(7,'a','single','counted','1 hour'),(8,'b','single','held','1 hour'),
 (9,'a','expired','counted','16 days'),(10,'b','expired','counted','16 days')) AS x(n,acct,room,state,age)`)
	if err != nil {
		t.Fatal(err)
	}
	c, body := do(t, "GET", url, map[string]string{"X-Admin-Key": akey, "X-Admin-Actor": admin}, nil)
	if c != 200 {
		t.Fatal(c)
	}
	rooms := body["rooms"].([]any)
	if len(rooms) != 1 {
		t.Fatal(body)
	}
	row := rooms[0].(map[string]any)
	if len(row) != 4 || row["game"] != "arms" || row["recent"] != float64(1) || row["previous"] != float64(1) {
		t.Fatal(body)
	}
	path := srv.URL + "/internal/v1/compatibility/switch"
	if c, _ := do(t, "GET", path, nil, nil); c != 401 {
		t.Fatal(c)
	}
	code, public := do(t, "GET", path, map[string]string{"X-Internal-Key": ikey}, nil)
	if code != 200 || len(public) != 1 || len(public["games"].([]any)) != 1 || public["games"].([]any)[0] != "arms" {
		t.Fatal(code, public)
	}
}

func TestAdminLedger(t *testing.T) {
	srv, _ := setup(t)
	u := srv.URL
	ah := map[string]string{"X-Admin-Key": akey, "X-Admin-Actor": admin}
	uh := map[string]string{"Authorization": "Bearer tok-alice"}

	// Auth checks
	if c, _ := do(t, "GET", u+"/internal/v1/admin/ledger", nil, nil); c != 401 {
		t.Fatalf("missing key: %d", c)
	}
	if c, _ := do(t, "GET", u+"/internal/v1/admin/ledger", map[string]string{"X-Admin-Key": akey}, nil); c != 400 {
		t.Fatalf("missing actor: %d", c)
	}

	// Grant points and redeem an item so both earn/adjust and spend entries exist.
	if c, _ := do(t, "POST", u+"/internal/v1/admin/accounts/"+alice+"/adjust", ah, map[string]any{"delta": 200, "reason": "test grant"}); c != 200 {
		t.Fatalf("adjust: %d", c)
	}
	if c, _ := do(t, "POST", u+"/internal/v1/admin/items", ah, map[string]any{
		"id": "badge-ledger-test", "kind": "badge", "name": "Ledger Test Badge", "price": 75, "platforms": []string{"web"},
	}); c != 200 {
		t.Fatalf("create item: %d", c)
	}
	for _, role := range []string{"preview", "asset"} {
		if c, _ := do(t, "PUT", u+"/internal/v1/admin/items/badge-ledger-test/asset?platform=web&role="+role,
			map[string]string{"X-Admin-Key": akey, "X-Admin-Actor": admin, "Content-Type": "image/png"}, []byte{0x89, 'P', 'N', 'G'}); c != 200 {
			t.Fatalf("asset %s: %d", role, c)
		}
	}
	if c, _ := do(t, "POST", u+"/internal/v1/admin/items/badge-ledger-test/state", ah, map[string]any{"state": "active"}); c != 204 {
		t.Fatalf("activate: %d", c)
	}
	if c, _ := do(t, "POST", u+"/v1/me/redeem", uh, map[string]any{"item_id": "badge-ledger-test"}); c != 201 {
		t.Fatalf("redeem: %d", c)
	}

	c, body := do(t, "GET", u+"/internal/v1/admin/ledger?limit=10", ah, nil)
	if c != 200 {
		t.Fatalf("admin ledger: %d %v", c, body)
	}
	entries := body["entries"].([]any)
	if len(entries) != 2 {
		t.Fatalf("want 2 entries, got %d: %v", len(entries), body)
	}
	spend := entries[0].(map[string]any)
	if spend["account_id"] != alice || spend["kind"] != "spend" || spend["source"] != "redeem" ||
		spend["delta"] != float64(-75) || spend["ref_label"] != "Ledger Test Badge" || spend["balance"] != float64(125) {
		t.Fatalf("unexpected spend row: %+v", spend)
	}
	adj := entries[1].(map[string]any)
	if adj["account_id"] != alice || adj["kind"] != "adjust" || adj["source"] != "admin" ||
		adj["delta"] != float64(200) || adj["actor"] != admin || adj["balance"] != float64(125) {
		t.Fatalf("unexpected adjust row: %+v", adj)
	}
}

func TestDiscordBonusRoute(t *testing.T) {
	srv, st := setup(t)
	url := srv.URL + "/internal/v1/accounts/" + alice + "/discord-link"
	for _, tc := range []struct {
		key, subject string
		want         int
	}{
		{"", strings.Repeat("b", 64), 401}, {ekey, strings.Repeat("b", 64), 401}, {ikey, "123456789012345678", 400}, {ikey, strings.Repeat("a", 64), 204}, {ikey, strings.Repeat("a", 64), 204},
	} {
		code, _ := do(t, "POST", url, map[string]string{"X-Internal-Key": tc.key}, map[string]string{"subject_hash": tc.subject})
		if code != tc.want {
			t.Fatalf("got %d, want %d", code, tc.want)
		}
	}
	if b, l, err := st.Points(context.Background(), alice); err != nil || b != 5 || l != 5 {
		t.Fatal(b, l, err)
	}
}
