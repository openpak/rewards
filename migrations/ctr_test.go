package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestCTRNitroFueledRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0056_ctr_nitro_fueled_rewards.sql")
	if err != nil {
		t.Fatalf("read 0056_ctr_nitro_fueled_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"ctr_matchmaking_sessions",
		"ctr_private_sessions",
		"ctr_time_trials_submitted",
		"title-ctr-turbo-booster",
		"title-ctr-blue-fire-ace",
		"title-ctr-time-trial-champ",
		"ctr-sessions-5",
		"ctr-sessions-25",
		"ctr-matchmaking-first",
		"ctr-matchmaking-10",
		"ctr-private-first",
		"ctr-time-trial-first",
		"ctr-time-trial-10",
		"ctr-time-trial-25",
		"3360",
		"3367",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
