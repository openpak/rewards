package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestLiveEventsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0022_live_events.sql")
	if err != nil {
		t.Fatalf("read 0022_live_events.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"s3_big_run_shifts",
		"s3_eggstra_work_shifts",
		"s3_challenge_matches",
		"arms_party_crash_joined",
		"arms_party_crash_points",
		"tetris99_maximus_cups_joined",
		"kart-tournaments-1",
		"kart-tournaments-100",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
