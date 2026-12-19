package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestHumanFallFlatRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0039_human_fall_flat_rewards.sql")
	if err != nil {
		t.Fatalf("read 0039_human_fall_flat_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"human_fall_flat_sessions_hosted",
		"human_fall_flat_party_sessions",
		"human_fall_flat_full_house",
		"human_fall_flat_levels_played",
		"human-fall-flat-coop-5",
		"human-fall-flat-coop-25",
		"human-fall-flat-host-first",
		"human-fall-flat-host-10",
		"human-fall-flat-squad-4",
		"human-fall-flat-full-house",
		"human-fall-flat-levels-3",
		"human-fall-flat-levels-10",
		"3200",
		"3207",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
