package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestMinecraftDungeonsRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0045_minecraft_dungeons_rewards.sql")
	if err != nil {
		t.Fatalf("read 0045_minecraft_dungeons_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"mcd1_trials_completed",
		"mcd1_coop_sessions",
		"mcd1_rewards_claimed",
		"mcd1_adventure_points",
		"mcd1_cloud_uploads",
		"first-session-minecraft-dungeons",
		"mcd1-sessions-5",
		"mcd1-sessions-25",
		"mcd1-trial-first",
		"mcd1-trial-15",
		"mcd1-coop-first",
		"mcd1-cloud-hero",
		"mcd1-reward-claim",
		"mcd1-ap-5000",
		"game_dungeons_one_year_anniversary_cape",
		"game_dungeons_anniversary2022_cape",
		"game_dungeons_anniversary2022_pet",
		"game_dungeons_spooky2_cape",
		"game_dungeons_spooky3_pet",
		"game_dungeons_s01_premium_cape_01",
		"game_dungeons_s02_premium_skin_01",
		"game_dungeons_s03_premium_emote_01",
		"game_dungeons_s03_premium_respawn_01",
		"minecraft-dungeons",
		"season_start = '10-01'",
		"3260",
		"3270",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
