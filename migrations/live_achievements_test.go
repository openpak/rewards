package migrations

import (
	"strings"
	"testing"
)

func TestLiveGameAchievementMetricsMigration(t *testing.T) {
	raw, err := FS.ReadFile("0059_live_game_achievement_metrics.sql")
	if err != nil {
		t.Fatalf("read 0059 migration: %v", err)
	}
	sql := string(raw)
	for _, metric := range []string{
		"achievement_unlocked.minecraft",
		"achievement_unlocked.minecraft-dungeons",
		"achievement_unlocked.minecraft-dungeons-2",
		"achievement_unlocked.minecraft-legends",
		"achievement_unlocked.grounded",
		"achievement_unlocked.crash-team-racing-nitro-fueled",
		"achievement_unlocked.astroneer",
	} {
		if !strings.Contains(sql, "'"+metric+"'") {
			t.Errorf("0059_live_game_achievement_metrics.sql missing %s", metric)
		}
	}
}
