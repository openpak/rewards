package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestMinecraftBedrockFullCatalogMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0048_minecraft_bedrock_full_catalog.sql")
	if err != nil {
		t.Fatalf("read 0048_minecraft_bedrock_full_catalog.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"minecraft-openpak-cape-cherry",
		"minecraft-openpak-cape-frost",
		"minecraft-openpak-cape-solstice",
		"minecraft-openpak-cape-autumn",
		"minecraft-openpak-skinpack-builders",
		"minecraft-openpak-skinpack-retro",
		"minecraft-openpak-head-crown",
		"minecraft-openpak-face-redstone-goggles",
		"minecraft-openpak-back-crystal-wings",
		"minecraft-openpak-emote-victory",
		"minecraft-openpak-pack-clean-ui",
		"minecraft-openpak-pack-winter-frost",
		"minecraft-openpak-pack-spring-bloom",
		"minecraft-openpak-world-skyblock",
		"minecraft-openpak-world-harbor",
		"minecraft-openpak-addon-recipes",
		"minecraft-openpak-addon-fireworks",
		"season_start = '12-01', season_end = '02-28'",
		"season_start = '03-01', season_end = '05-31'",
		"season_start = '06-01', season_end = '08-31'",
		"season_start = '09-01', season_end = '11-30'",
		"badge-minecraft-world-host",
		"badge-minecraft-crafting-party",
		"badge-minecraft-photographer",
		"badge-minecraft-veteran",
		"title-minecraft-architect",
		"title-minecraft-explorer",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
