package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestSMB35RewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0053_smb35_rewards.sql")
	if err != nil {
		t.Fatalf("read 0053_smb35_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"smb35_matches_completed",
		"smb35_wins",
		"smb35_top5_finishes",
		"smb35_special_battles_played",
		"smb35_coin_haul_1000",
		"badge-smb35-winner",
		"badge-smb35-champion",
		"badge-smb35-special-contender",
		"badge-smb35-coin-tycoon",
		"title-smb35-survivor",
		"title-smb35-speedrunner",
		"title-smb35-coin-hunter",
		"smb35-matches-5",
		"smb35-matches-25",
		"smb35-top5-5",
		"smb35-first-win",
		"smb35-wins-10",
		"smb35-special-first",
		"smb35-special-5",
		"smb35-coin-haul-1000",
		"3330",
		"3337",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
