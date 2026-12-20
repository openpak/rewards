package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestMinecraftLegendsRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0049_minecraft_legends_rewards.sql")
	if err != nil {
		t.Fatalf("read 0049_minecraft_legends_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"game_sessions.minecraft-legends",
		"first-session-minecraft-legends",
		"minecraft-legends-sessions-5",
		"minecraft-legends-sessions-25",
		"badge-minecraft-legends-champion",
		"title-minecraft-legends-hero",
		"title-minecraft-legends-strategist",
		"3280",
		"3282",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
