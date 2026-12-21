package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestDinkumRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0054_dinkum_rewards.sql")
	if err != nil {
		t.Fatalf("read 0054_dinkum_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"dinkum_islands_hosted",
		"dinkum_full_island_party",
		"dinkum_islands_visited",
		"badge-dinkum-outback-pioneer",
		"title-dinkum-bush-ranger",
		"title-dinkum-island-mayor",
		"title-dinkum-outback-legend",
		"dinkum-coop-5",
		"dinkum-coop-25",
		"dinkum-host-first",
		"dinkum-host-10",
		"dinkum-full-party",
		"dinkum-visit-3",
		"dinkum-visit-10",
		"3340",
		"3346",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
