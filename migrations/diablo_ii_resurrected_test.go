package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestDiabloIIResurrectedRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0057_diablo_ii_resurrected_rewards.sql")
	if err != nil {
		t.Fatalf("read 0057_diablo_ii_resurrected_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"d2r_party_sessions",
		"d2r_bosses_slain",
		"d2r_levels_gained",
		"d2r_acts_cleared",
		"title-d2r-rogue-wanderer",
		"title-d2r-horadric-scholar",
		"title-d2r-sanctuary-slayer",
		"title-d2r-lord-of-destruction",
		"d2r-sessions-5",
		"d2r-sessions-25",
		"d2r-party-first",
		"d2r-party-10",
		"d2r-boss-first",
		"d2r-boss-all",
		"d2r-level-10",
		"d2r-act-clear",
		"3370",
		"3377",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
