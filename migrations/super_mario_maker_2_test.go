package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestSuperMarioMaker2RewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0052_super_mario_maker_2_rewards.sql")
	if err != nil {
		t.Fatalf("read 0052_super_mario_maker_2_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"maker_courses_cleared",
		"smm2_first_clears",
		"smm2_world_records",
		"smm2_likes_received",
		"smm2_endless_clears",
		"smm2_versus_wins",
		"smm2_coop_clears",
		"smm2_super_worlds_published",
		"smm2_super_worlds_cleared",
		"smm2_comments_posted",
		"smm2_ninji_clears",
		"badge-smm2-first-clear",
		"badge-smm2-world-record",
		"badge-smm2-endless-runner",
		"badge-smm2-versus-champ",
		"badge-smm2-world-architect",
		"badge-smm2-world-conqueror",
		"title-smm2-course-architect",
		"title-smm2-speedrun-ace",
		"title-smm2-endless-legend",
		"3310",
		"3329",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
