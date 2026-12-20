package migrations_test

import (
	"regexp"
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestSeasonalWindowsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0043_seasonal_windows.sql")
	if err != nil {
		t.Fatalf("read 0043_seasonal_windows.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"ADD COLUMN IF NOT EXISTS season_start TEXT",
		"ADD COLUMN IF NOT EXISTS season_end   TEXT",
		"items_season_window_chk",
		"splatoon-2-head-2-24000-3-0",
		"splatoon-3-head-0-24016-8-1",
		"dst-pack-pack-hallowed-all",
		"dst-pack-pack-yule-all",
		"among-us-nameplate-nameplate-lny-dragon",
		"among-us-pet-pet-yulegoatpet",
		"astroneer-bundle-summerbundle",
		"fall-guys-lower-bottom-s11-6-leprechaun-01",
		"super-animal-royale-hat-hatthanksgiving",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("0043_seasonal_windows.sql missing %q", want)
		}
	}

	// Ensure no item ID is assigned twice across seasonal UPDATE blocks.
	idRe := regexp.MustCompile(`'([a-z0-9][a-z0-9-]{4,})'`)
	seen := map[string]bool{}
	for _, line := range strings.Split(s, "\n") {
		trim := strings.TrimSpace(line)
		if !strings.HasPrefix(trim, "'") {
			continue
		}
		m := idRe.FindStringSubmatch(trim)
		if len(m) != 2 {
			continue
		}
		if seen[m[1]] {
			t.Fatalf("duplicate item id in 0043_seasonal_windows.sql: %s", m[1])
		}
		seen[m[1]] = true
	}
	if len(seen) < 450 {
		t.Fatalf("expected >=450 seasonal item IDs in 0043_seasonal_windows.sql, got %d", len(seen))
	}
}
