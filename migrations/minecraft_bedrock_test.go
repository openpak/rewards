package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestMinecraftBedrockRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0041_minecraft_bedrock_rewards.sql")
	if err != nil {
		t.Fatalf("read 0041_minecraft_bedrock_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"minecraft_worlds_hosted",
		"minecraft_4p_sessions",
		"minecraft_gallery_uploads",
		"minecraft_featured_server_joins",
		"minecraft-coop-5",
		"minecraft-coop-25",
		"minecraft-host-first",
		"minecraft-host-10",
		"minecraft-4p-world",
		"minecraft-gallery-first",
		"minecraft-gallery-5",
		"minecraft-featured-join",
		"minecraft-openpak-cape-founder",
		"minecraft-openpak-cape-aurora",
		"minecraft-openpak-cape-obsidian",
		"minecraft-openpak-cape-emerald",
		"minecraft-openpak-cape-champion",
		"minecraft-openpak-skinpack-explorers",
		"persona_capes",
		"skin_pack",
		"3220",
		"3227",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
