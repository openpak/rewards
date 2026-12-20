package store

import (
	"bytes"
	"context"
	"testing"
	"time"
)

func strPtr(s string) *string { return &s }

func TestNormalizeSeasonWindow(t *testing.T) {
	if s, e, err := normalizeSeasonWindow(nil, nil); err != nil || s != nil || e != nil {
		t.Fatalf("nil/nil: got (%v, %v, %v)", s, e, err)
	}
	if s, e, err := normalizeSeasonWindow(strPtr(""), strPtr("")); err != nil || s != nil || e != nil {
		t.Fatalf("empty/empty: got (%v, %v, %v)", s, e, err)
	}
	for _, tc := range [][2]string{
		{"10-01", "11-05"},
		{"12-01", "01-05"},
		{"01-15", "02-29"},
	} {
		s, e, err := normalizeSeasonWindow(strPtr(tc[0]), strPtr(tc[1]))
		if err != nil || s == nil || e == nil || *s != tc[0] || *e != tc[1] {
			t.Fatalf("valid %v: got (%v, %v, %v)", tc, s, e, err)
		}
	}
	for _, tc := range []struct {
		s, e *string
	}{
		{strPtr("10-01"), nil},
		{nil, strPtr("11-05")},
		{strPtr("10-01"), strPtr("")},
		{strPtr("2026-10-01"), strPtr("11-05")},
		{strPtr("02-30"), strPtr("03-10")},
		{strPtr("04-31"), strPtr("05-10")},
		{strPtr("13-01"), strPtr("01-05")},
	} {
		if _, _, err := normalizeSeasonWindow(tc.s, tc.e); err == nil {
			t.Fatalf("expected error for (%v, %v)", tc.s, tc.e)
		}
	}
}

func TestInSeasonWindowAndOnSale(t *testing.T) {
	p := 50
	day := func(s string) time.Time {
		tm, err := time.Parse(time.RFC3339, s)
		if err != nil {
			t.Fatal(err)
		}
		return tm
	}

	// Same-year window: Oct 1 through Nov 5.
	halloween := Item{State: "active", Price: &p, SeasonStart: strPtr("10-01"), SeasonEnd: strPtr("11-05")}
	for _, tc := range []struct {
		at   string
		want bool
	}{
		{"2026-09-30T23:59:59Z", false},
		{"2026-10-01T00:00:00Z", true},
		{"2026-10-31T12:00:00Z", true},
		{"2026-11-05T23:59:59Z", true},
		{"2026-11-06T00:00:00Z", false},
		{"2026-12-20T00:00:00Z", false},
		{"2027-10-15T00:00:00Z", true},
	} {
		if got := halloween.onSale(day(tc.at)); got != tc.want {
			t.Errorf("halloween onSale(%s) = %v, want %v", tc.at, got, tc.want)
		}
	}

	// Year-wrapping window: Dec 1 through Jan 5.
	winter := Item{State: "active", Price: &p, SeasonStart: strPtr("12-01"), SeasonEnd: strPtr("01-05")}
	for _, tc := range []struct {
		at   string
		want bool
	}{
		{"2026-11-30T23:59:59Z", false},
		{"2026-12-01T00:00:00Z", true},
		{"2026-12-20T12:00:00Z", true},
		{"2026-12-31T23:59:59Z", true},
		{"2027-01-01T00:00:00Z", true},
		{"2027-01-05T23:59:59Z", true},
		{"2027-01-06T00:00:00Z", false},
		{"2027-07-04T00:00:00Z", false},
	} {
		if got := winter.onSale(day(tc.at)); got != tc.want {
			t.Errorf("winter onSale(%s) = %v, want %v", tc.at, got, tc.want)
		}
	}

	// Leap-day inclusive window: Jan 15 through Feb 29.
	lny := Item{State: "active", Price: &p, SeasonStart: strPtr("01-15"), SeasonEnd: strPtr("02-29")}
	if !lny.onSale(day("2026-02-28T23:59:59Z")) {
		t.Error("expected non-leap Feb 28 in 01-15..02-29")
	}
	if !lny.onSale(day("2028-02-29T12:00:00Z")) {
		t.Error("expected leap Feb 29 in 01-15..02-29")
	}
	if lny.onSale(day("2028-03-01T00:00:00Z")) {
		t.Error("expected Mar 1 outside 01-15..02-29")
	}
}

func TestSeasonalWindowCatalogGameShopAndRedeem(t *testing.T) {
	s, clk := newStore(t)
	ctx := context.Background()

	yes := true
	p := 40
	res, err := s.ImportGameItems(ctx, admin, "fall-guys", "r1", []GameItemIn{
		{GameRef: "pumpkin", Slot: "upper", Name: "Pumpkin", Rarity: "rare", Origin: "store", Deliverable: &yes, Price: &p, Platforms: []string{"switch"}, SeasonStart: strPtr("10-01"), SeasonEnd: strPtr("11-05")},
		{GameRef: "snowman", Slot: "upper", Name: "Snowman", Rarity: "rare", Origin: "store", Deliverable: &yes, Price: &p, Platforms: []string{"switch"}, SeasonStart: strPtr("12-01"), SeasonEnd: strPtr("01-05")},
	})
	if err != nil || res.Created != 2 {
		t.Fatalf("import: %v %+v", err, res)
	}
	pumpkinID := GameItemID("fall-guys", "upper", "pumpkin")
	snowmanID := GameItemID("fall-guys", "upper", "snowman")
	for _, id := range []string{pumpkinID, snowmanID} {
		if _, _, err := s.PutAsset(ctx, admin, id, "", "preview", "image/png", bytes.NewReader([]byte("png"))); err != nil {
			t.Fatalf("preview %s: %v", id, err)
		}
		if err := s.SetItemState(ctx, admin, id, "active"); err != nil {
			t.Fatalf("activate %s: %v", id, err)
		}
	}

	// Re-importing without season_start/season_end must preserve existing seasonal bounds.
	if _, err := s.ImportGameItems(ctx, admin, "fall-guys", "r2", []GameItemIn{
		{GameRef: "pumpkin", Slot: "upper", Name: "Pumpkin", Rarity: "rare", Origin: "store", Deliverable: &yes},
	}); err != nil {
		t.Fatalf("reimport: %v", err)
	}
	gotPumpkin, err := s.GetItem(ctx, pumpkinID)
	if err != nil || gotPumpkin.SeasonStart == nil || *gotPumpkin.SeasonStart != "10-01" || !gotPumpkin.Limited {
		t.Fatalf("reimport lost season: %+v %v", gotPumpkin, err)
	}

	fgItems := func(items []Item) []Item {
		var out []Item
		for _, it := range items {
			if it.Game != nil && it.Game.GameID == "fall-guys" {
				out = append(out, it)
			}
		}
		return out
	}

	// On Dec 20: Snowman is in season, Pumpkin is not.
	clk.t = time.Date(2026, 12, 20, 12, 0, 0, 0, time.UTC)
	cat, err := s.Catalog(ctx, "", KindGame, "", false)
	if err != nil {
		t.Fatal(err)
	}
	fgCat := fgItems(cat)
	if len(fgCat) != 1 || fgCat[0].ID != snowmanID || !fgCat[0].Limited || fgCat[0].SeasonStart == nil || *fgCat[0].SeasonStart != "12-01" || fgCat[0].SeasonEnd == nil || *fgCat[0].SeasonEnd != "01-05" {
		t.Fatalf("Dec 20 fall-guys catalog = %+v, want only snowman", fgCat)
	}
	gshop, err := s.GameShop(ctx, "", "fall-guys")
	if err != nil {
		t.Fatal(err)
	}
	if len(gshop) != 1 || gshop[0].Item != snowmanID {
		t.Fatalf("Dec 20 game shop = %+v, want only snowman", gshop)
	}
	if _, err := s.Adjust(ctx, admin, alice, 200, "test"); err != nil {
		t.Fatal(err)
	}
	if _, err := s.Redeem(ctx, alice, pumpkinID, ""); err != ErrNotForSale {
		t.Fatalf("buying out-of-season pumpkin: got %v, want ErrNotForSale", err)
	}
	if _, err := s.Redeem(ctx, alice, snowmanID, ""); err != nil {
		t.Fatalf("buying in-season snowman: %v", err)
	}

	// On Oct 25: Pumpkin is in season, Snowman is off-season (but alice still owns Snowman in inventory and catalog).
	clk.t = time.Date(2026, 10, 25, 12, 0, 0, 0, time.UTC)
	anonCat, err := s.Catalog(ctx, "", KindGame, "", false)
	if err != nil {
		t.Fatal(err)
	}
	fgAnon := fgItems(anonCat)
	if len(fgAnon) != 1 || fgAnon[0].ID != pumpkinID {
		t.Fatalf("Oct 25 anon fall-guys catalog = %+v, want only pumpkin", fgAnon)
	}
	u1Cat, err := s.Catalog(ctx, alice, KindGame, "", false)
	if err != nil {
		t.Fatal(err)
	}
	fgU1 := fgItems(u1Cat)
	if len(fgU1) != 2 {
		t.Fatalf("Oct 25 alice fall-guys catalog = %+v, want pumpkin (on sale) + snowman (owned)", fgU1)
	}
	inv, err := s.Inventory(ctx, alice)
	if err != nil || len(inv) != 1 || inv[0].ID != snowmanID {
		t.Fatalf("Oct 25 alice inventory = %+v, %v", inv, err)
	}
	if _, err := s.Redeem(ctx, alice, pumpkinID, ""); err != nil {
		t.Fatalf("buying in-season pumpkin on Oct 25: %v", err)
	}
}
