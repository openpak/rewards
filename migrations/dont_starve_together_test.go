package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestDontStarveTogetherRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0040_dont_starve_together_rewards.sql")
	if err != nil {
		t.Fatalf("read 0040_dont_starve_together_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"dst_sessions_hosted",
		"dst_party_sessions",
		"dst_seasons_played",
		"dst_caves_sessions",
		"dst-coop-5",
		"dst-coop-25",
		"dst-host-first",
		"dst-host-10",
		"dst-squad-4",
		"dst-seasons-2",
		"dst-seasons-4",
		"dst-caves-first",
		"3210",
		"3217",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
