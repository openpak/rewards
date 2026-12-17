package api

import (
	"encoding/json"
	"net/http/httptest"
	"strings"
	"testing"
)

const readKey = "synthetic-summary-key-for-unit-tests"
const readPath = "/internal/v1/companion/summary"

func TestSummaryKeys(t *testing.T) {
	for _, key := range []string{"", "short", ikey, akey, ekey, readKey} {
		srv := httptest.NewServer((&Server{SummaryKey: key, AdminKey: akey, InternalKey: ikey, EventsKey: ekey}).Handler())
		t.Cleanup(srv.Close)
		for _, other := range []string{"", ikey, akey, ekey} {
			c, _ := do(t, "GET", srv.URL+readPath, map[string]string{"X-Summary-Key": other, "X-OpenPak-Account": alice}, nil)
			if (key == readKey && c != 401) || (key != readKey && c != 404) {
				t.Fatal(c)
			}
		}
		if key != readKey {
			continue
		}
		h := map[string]string{"X-Summary-Key": key}
		if c, _ := do(t, "GET", srv.URL+readPath, h, nil); c != 400 {
			t.Fatal(c)
		}
		if c, _ := do(t, "POST", srv.URL+readPath, h, nil); c != 405 {
			t.Fatal(c)
		}
		if c, _ := do(t, "GET", srv.URL+"/internal/v1/admin/stats", h, nil); c != 401 {
			t.Fatal(c)
		}
	}
}

func TestSummaryPG(t *testing.T) {
	_, st := setup(t)
	ctx := t.Context()
	if _, err := st.Pool().Exec(ctx, "INSERT INTO accounts(account_id,balance,lifetime_earned) VALUES ($1,27,42)", alice); err != nil {
		t.Fatal(err)
	}
	srv := httptest.NewServer((&Server{SummaryKey: readKey, Store: st, RatePerMin: 1}).Handler())
	defer srv.Close()
	for _, id := range []string{alice, bob} {
		h := map[string]string{"X-Summary-Key": readKey, "X-OpenPak-Account": id}
		if c, _ := do(t, "GET", srv.URL+readPath+"?account="+alice, h, nil); c != 400 {
			t.Fatal(c)
		}
		c, data := do(t, "GET", srv.URL+readPath, h, nil)
		if c != 200 || data["account_id"] != id || data["balance"] != map[string]float64{alice: 27, bob: 0}[id] || len(data["missions"].([]any)) == 0 {
			t.Fatal(c, data["balance"])
		}
		b, _ := json.Marshal(data)
		for _, bad := range []string{"frozen", "last_poll", "created_at", "metric", "title_id", "showcase"} {
			if strings.Contains(string(b), "\""+bad+"\"") {
				t.Fatal(bad)
			}
		}
		if c, _ := do(t, "GET", srv.URL+readPath, h, nil); c != 429 {
			t.Fatal(c)
		}
	}
	var exists bool
	if err := st.Pool().QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM accounts WHERE account_id=$1)", bob).Scan(&exists); err != nil || exists {
		t.Fatal(err, exists)
	}
}
