package api

import (
	"net/http/httptest"
	"testing"
	"time"

	"github.com/openpak/rewards/internal/store"
)

const claimKey = "synthetic-key-for-companion-claims"
const claimPath = "/internal/v1/companion/claim"

func seedClaim(t *testing.T, st *store.Store, id string) {
	t.Helper()
	if _, err := st.Pool().Exec(t.Context(), `INSERT INTO mission_progress(account_id,mission_id,period,progress,completed_at) VALUES ($1,'first-online','once',60,now())`, id); err != nil {
		t.Fatal(err)
	}
}
func TestCompanionDisabled(t *testing.T) {
	for _, key := range []string{"", "short", readKey, akey, ikey, ekey} {
		srv := httptest.NewServer((&Server{SummaryKey: readKey, ClaimKey: key, AdminKey: akey, InternalKey: ikey, EventsKey: ekey}).Handler())
		t.Cleanup(srv.Close)
		if c, _ := do(t, "POST", srv.URL+claimPath, map[string]string{"X-Claim-Key": key}, nil); c != 404 {
			t.Fatal(c)
		}
	}
}
func TestCompanionClaimPG(t *testing.T) {
	_, st := setup(t)
	ctx := t.Context()
	seedClaim(t, st, alice)
	seedClaim(t, st, bob)
	s := &Server{SummaryKey: readKey, ClaimKey: claimKey, Store: st}
	srv := httptest.NewServer(s.Handler())
	defer srv.Close()
	_, data := do(t, "GET", srv.URL+readPath, map[string]string{"X-Summary-Key": readKey, "X-OpenPak-Account": alice}, nil)
	var code string
	for _, row := range data["missions"].([]any) {
		if v, ok := row.(map[string]any)["claim_code"].(string); ok {
			code = v
			break
		}
	}
	if len(code) != 32 {
		t.Fatal("missing confirmation")
	}
	submit := func(id, key, token string) int {
		c, _ := do(t, "POST", srv.URL+claimPath, map[string]string{"X-Claim-Key": key, "X-OpenPak-Account": id}, map[string]string{"code": token})
		return c
	}
	if submit(alice, readKey, code) != 401 || submit(bob, claimKey, code) != 409 || submit(alice, claimKey, "bad") != 400 {
		t.Fatal("actor or key")
	}
	ms, err := st.MyMissions(ctx, alice)
	if err != nil {
		t.Fatal(err)
	}
	var offer store.MissionStatus
	for _, m := range ms {
		if m.ID == "first-online" {
			offer = m
		}
	}
	now := st.Now()
	if submit(alice, claimKey, s.claimCode(alice, offer, now.Unix()-300)) != 409 {
		t.Fatal("expired")
	}
	if _, err := st.ClaimOffered(ctx, alice, offer, now.Add(-time.Second)); err == nil {
		t.Fatal("expired inside transaction")
	}
	offer.Title = "changed"
	if _, err := st.ClaimOffered(ctx, alice, offer, now.Add(time.Minute)); err == nil {
		t.Fatal("changed offer")
	}
	results := make(chan int, 2)
	for range 2 {
		go func() { results <- submit(alice, claimKey, code) }()
	}
	a, b := <-results, <-results
	if (a != 200 && b != 200) || a == b || submit(alice, claimKey, code) != 409 {
		t.Fatal(a, b)
	}
	if _, err := st.Claim(ctx, alice, "first-online", "once"); err != nil {
		t.Fatal(err)
	}
	for id, want := range map[string]int64{alice: 3, bob: 0} {
		balance, _, err := st.Points(ctx, id)
		if err != nil || balance != want {
			t.Fatal(balance, err)
		}
	}
}
