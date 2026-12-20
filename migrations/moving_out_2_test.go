package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestMovingOut2RewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0055_moving_out_2_rewards.sql")
	if err != nil {
		t.Fatalf("read 0055_moving_out_2_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"moving_out_2_sessions_hosted",
		"moving_out_2_full_crew",
		"title-moving-out-2-mover",
		"title-moving-out-2-captain",
		"title-moving-out-2-dimension-hauler",
		"moving-out-2-sessions-5",
		"moving-out-2-sessions-25",
		"moving-out-2-host-first",
		"moving-out-2-host-10",
		"moving-out-2-full-crew-first",
		"moving-out-2-full-crew-5",
		"3350",
		"3355",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
