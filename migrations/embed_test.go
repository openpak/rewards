package migrations_test

import (
	"strings"
	"testing"

	"github.com/openpak/rewards/migrations"
)

func TestLiveEventsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0022_live_events.sql")
	if err != nil {
		t.Fatalf("read 0022_live_events.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"s3_big_run_shifts",
		"s3_eggstra_work_shifts",
		"s3_challenge_matches",
		"arms_party_crash_joined",
		"arms_party_crash_points",
		"tetris99_maximus_cups_joined",
		"kart-tournaments-1",
		"kart-tournaments-100",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestWave1FirstSessionMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0026_wave1_first_session_badges.sql")
	if err != nil {
		t.Fatalf("read 0026_wave1_first_session_badges.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"game_sessions.minecraft-dungeons",
		"game_sessions.super-mario-odyssey",
		"smash-first-ult",
		"streets-of-rage-4",
		"animal-crossing-new-horizons",
		"kirbys-dream-buffet",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestWave2AFirstSessionMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0027_wave2a_first_session_badges.sql")
	if err != nil {
		t.Fatalf("read 0027_wave2a_first_session_badges.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"astroneer",
		"bayonetta-3",
		"diablo-ii-resurrected",
		"hello-kitty-island-adventure",
		"lethal-league-blaze",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestWinterKickoffCupBadgeMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0028_winter_kickoff_cup_badge.sql")
	if err != nil {
		t.Fatalf("read 0028_winter_kickoff_cup_badge.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"badge-winter-kickoff-2026",
		"Winter Kickoff Cup 2026",
		"Participated in the Winter Kickoff Cup Weekend Cup (December 2026).",
		"openpak-original",
		"INSERT INTO item_assets",
		"badge-winter-2026",
		"ON CONFLICT",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestWave2BFirstSessionMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0029_wave2b_first_session_badges.sql")
	if err != nil {
		t.Fatalf("read 0029_wave2b_first_session_badges.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"monopoly",
		"moving-out-2",
		"pokemon-legends-arceus",
		"risk-of-rain-returns",
		"tmnt-shredders-revenge",
		"we-were-here",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestWave3FirstSessionMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0030_wave3_wiiu_3ds_first_session_badges.sql")
	if err != nil {
		t.Fatalf("read 0030_wave3_wiiu_3ds_first_session_badges.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"animal-crossing-new-leaf",
		"bayonetta-2",
		"kid-icarus-uprising",
		"leaderboard_new_best.pikmin-3",
		"pokemon-gen6",
		"tri-force-heroes",
		"yo-kai-watch-blasters",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestWave4AMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0031_wave4a_specialty_collectors_ps3_badges.sql")
	if err != nil {
		t.Fatalf("read 0031_wave4a_specialty_collectors_ps3_badges.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"CREATE TABLE IF NOT EXISTS metric_groups",
		"s3_big_run_shifts",
		"s3_challenge_matches",
		"s3_eggstra_work_shifts",
		"spelunky2_daily_runs",
		"spelunky2_ranked_runs",
		"tetris99_maximus_cups_joined",
		"arms_party_crash_joined",
		"family_games:cozy_collector",
		"family_games:indie_coop_collector",
		"family_games:party_collector",
		"family_games:wiiu_explorer",
		"family_games:3ds_explorer",
		"family_games:ps3_classic_collector",
		"demons-souls",
		"littlebigplanet-3",
		"gran-turismo-6",
		"uncharted-3-drakes-deception",
		"killzone-3",
		"resistance-3",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestSplatoon2GearAndMetricsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0032_splatoon2_gear_and_metrics.sql")
	if err != nil {
		t.Fatalf("read 0032_splatoon2_gear_and_metrics.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"splatoon2_battles",
		"splatoon2_anemo_pickups",
		"splatoon2-anemo-first",
		"splatoon2-battles-250",
		"splatoon-2-head-studio-headphones",
		"splatoon-2-clothes-forge-inkling-parka",
		"splatoon-2-shoes-punk-whites",
		"2:3000:201:0",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestSplatoon3RewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0033_splatoon3_rewards.sql")
	if err != nil {
		t.Fatalf("read 0033_splatoon3_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"splatoon3_battles",
		"splatoon3_coop_shifts",
		"splatoon3_replays_shared",
		"splatoon3_plaza_posts",
		"splatoon3_ikasu_given",
		"splatoon3_special_fest_wins",
		"splatoon3_gesotown_pickups",
		"splatoon-first-s3",
		"splatoon3-gesotown-first",
		"splatoon3-battles-250",
		"splatoon3-coop-50",
		"splatoon3-special-fest-win",
		"splatoon-3-head-studio-headphones",
		"splatoon-3-clothes-forge-inkling-parka",
		"splatoon-3-shoes-punk-whites",
		"0:5000:13:1",
		"1:5010:104:1",
		"2:6006:109:1",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestWave4BMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0034_wave4b_ps3_x360_badges.sql")
	if err != nil {
		t.Fatalf("read 0034_wave4b_ps3_x360_badges.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"game_sessions.x360-call-of-duty-black-ops-ii",
		"motorstorm",
		"warhawk",
		"starhawk",
		"journey",
		"battlefield-3",
		"call-of-duty-black-ops-ii",
		"red-dead-redemption",
		"tekken-6",
		"tekken-tag-tournament-2",
		"soulcalibur-v",
		"minecraft-playstation-3-edition",
		"playstation-all-stars-battle-royale",
		"armored-core-v",
		"blur",
		"guilty-gear-xrd-sign",
		"persona-4-arena-ultimax",
		"ultimate-marvel-vs-capcom-3",
		"leaderboard_new_best.x360:4D5307E6",
		"leaderboard_new_best.x360:4D53085B",
		"leaderboard_new_best.x360:4D530919",
		"leaderboard_new_best.x360:4D53082D",
		"leaderboard_new_best.x360:4D5308AB",
		"leaderboard_new_best.x360:4D530910",
		"3140",
		"3163",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestGroundedRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0035_grounded_rewards.sql")
	if err != nil {
		t.Fatalf("read 0035_grounded_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"grounded_shared_worlds_created",
		"grounded_shared_worlds_shared",
		"grounded_playgrounds_published",
		"grounded_playgrounds_downloaded",
		"grounded_playgrounds_votes_given",
		"grounded_playgrounds_upvotes_received",
		"grounded-coop-5",
		"grounded-coop-25",
		"grounded-shared-first",
		"grounded-shared-invite",
		"grounded-playground-publish",
		"grounded-playground-download-5",
		"grounded-playground-votes-5",
		"grounded-playground-upvotes-10",
		"3170",
		"3177",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestFixMissionCopyMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0036_fix_mission_copy.sql")
	if err != nil {
		t.Fatalf("read 0036_fix_mission_copy.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"1 day of play",
		"1 hour online",
		"1 game",
		"1 online session played in any game.",
		"1 Kart tournament entered.",
		"1 Maker course uploaded.",
		"First OpenSplat Gear Order",
		"1,000 Hours Online badge.",
		"50 Different Games badge.",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestOutboundRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0037_outbound_rewards.sql")
	if err != nil {
		t.Fatalf("read 0037_outbound_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"outbound_sessions_hosted",
		"outbound_full_convoy",
		"outbound_biomes_visited",
		"outbound-coop-5",
		"outbound-coop-25",
		"outbound-host-first",
		"outbound-host-10",
		"outbound-full-convoy",
		"outbound-biomes-2",
		"outbound-biomes-4",
		"3180",
		"3186",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}

func TestPlateUpRewardsMigrationEmbedded(t *testing.T) {
	b, err := migrations.FS.ReadFile("0038_plateup_rewards.sql")
	if err != nil {
		t.Fatalf("read 0038_plateup_rewards.sql: %v", err)
	}
	s := string(b)
	for _, want := range []string{
		"leaderboard_new_best.plateup",
		"plateup-coop-5",
		"plateup-coop-25",
		"plateup-speedrun-first",
		"plateup-speedrun-5",
		"plateup-speedrun-20",
		"3190",
		"3194",
	} {
		if !strings.Contains(s, want) {
			t.Fatalf("migration missing %q", want)
		}
	}
}
