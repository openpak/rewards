package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestMinecraftDungeons2RewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0044_minecraft_dungeons_2_rewards.sql")
	if err != nil {
		t.Fatalf("read 0044_minecraft_dungeons_2_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"game_sessions.minecraft-dungeons-2",
		"mcd2_characters_created",
		"mcd2_characters_synced",
		"mcd2_parties_formed",
		"mcd2_coop_sessions",
		"mcd2_codes_claimed",
		"first-session-minecraft-dungeons-2",
		"mcd2-sessions-5",
		"mcd2-sessions-25",
		"mcd2-hero-first",
		"mcd2-hero-3",
		"mcd2-cloud-sync",
		"mcd2-party-first",
		"mcd2-party-5",
		"mcd2-code-claim",
		"mcd2-coop-first",
		"mcd2-coop-5",
		"SW.Item.Cosmetic.Cape.Hero",
		"SW.Item.Cosmetic.Cape.SnowGolem",
		"SW.Item.Cosmetic.Cape.Nacreous",
		"SW.Item.Cosmetic.Pet.Blub",
		"SW.Item.Cosmetic.Pet.BabyNuzzle",
		"SW.Skin.ValorieDeluxe",
		"SW.Skin.Pearl",
		"SW.Skin.PizzaChef",
		"minecraft-dungeons-2",
		"season_start = '12-01'",
		"3240",
		"3250",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
