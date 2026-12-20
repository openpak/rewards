package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestArmsRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0050_arms_rewards.sql")
	if err != nil {
		t.Fatalf("read 0050_arms_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"arms_party_sessions",
		"arms_ranked_sessions",
		"arms_friend_sessions",
		"title-arms-spring-brawler",
		"title-arms-grand-prix-champ",
		"title-arms-party-crash-star",
		"arms-sessions-5",
		"arms-sessions-25",
		"arms-party-first",
		"arms-party-10",
		"arms-ranked-first",
		"arms-ranked-10",
		"arms-friends-first",
		"arms-party-crash-points-500",
		"arms-party-crash-points-2500",
		"3290",
		"3298",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
