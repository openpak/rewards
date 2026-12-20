package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestHelloKittyIslandAdventureRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0042_hello_kitty_island_adventure_rewards.sql")
	if err != nil {
		t.Fatalf("read 0042_hello_kitty_island_adventure_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"hkia_sessions_hosted",
		"hkia_sessions_visited",
		"game_sessions.hello-kitty-island-adventure",
		"first-session-hello-kitty-island-adventure",
		"hkia-coop-5",
		"hkia-coop-25",
		"hkia-host-first",
		"hkia-host-10",
		"hkia-visit-first",
		"hkia-visit-10",
		"3230",
		"3235",
		"hkia-furn-hellokitty-bed",
		"hkia-furn-hellokitty-sofa",
		"hkia-furn-kuromi-couch",
		"hkia-furn-cinnamoroll-sofa",
		"hkia-furn-dreamy-bed",
		"hkia-furn-friendship-bed",
		"hkia-decor-kuromi-stuffie",
		"hkia-decor-mymelody-stuffie",
		"hkia-decor-cinnamoroll-stuffie",
		"hkia-decor-friendship-wallpaper",
		"hkia-outfit-kawaii-wings-pink",
		"hkia-outfit-kuromi-hoodie",
		"770131189",
		"1777562638",
		"hkia-switch-v3.1.8",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
