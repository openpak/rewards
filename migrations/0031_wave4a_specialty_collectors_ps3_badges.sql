-- Wave 4A: specialty mode badges (7), collector/explorer meta-badges via metric_groups (6),
-- and flagship PS3 leaderboard starter badges Batch 1 (11) (openpak/prds#583).
-- Existing metrics.family values are left untouched so leaderboard_new_best family counts remain unchanged.

CREATE TABLE IF NOT EXISTS metric_groups (
    group_id  TEXT NOT NULL,
    metric_id TEXT NOT NULL REFERENCES metrics(id) ON DELETE CASCADE,
    PRIMARY KEY (group_id, metric_id)
);

CREATE INDEX IF NOT EXISTS metric_groups_metric_idx ON metric_groups (metric_id);

INSERT INTO metric_groups (group_id, metric_id) VALUES
 -- Cozy Collector (10)
 ('cozy_collector', 'game_sessions.animal-crossing-new-horizons'),
 ('cozy_collector', 'game_sessions.animal-crossing-new-leaf'),
 ('cozy_collector', 'game_sessions.stardew-valley'),
 ('cozy_collector', 'game_sessions.dinkum'),
 ('cozy_collector', 'game_sessions.go-go-town'),
 ('cozy_collector', 'game_sessions.hello-kitty-island-adventure'),
 ('cozy_collector', 'game_sessions.outbound'),
 ('cozy_collector', 'game_sessions.endless-ocean-luminous'),
 ('cozy_collector', 'game_sessions.hamster-playground'),
 ('cozy_collector', 'game_sessions.kirbys-dream-buffet'),
 -- Indie Co-op Collector (21)
 ('indie_coop_collector', 'game_sessions.dont-starve-together'),
 ('indie_coop_collector', 'game_sessions.terraria'),
 ('indie_coop_collector', 'game_sessions.astroneer'),
 ('indie_coop_collector', 'game_sessions.core-keeper'),
 ('indie_coop_collector', 'game_sessions.castle-crashers-remastered'),
 ('indie_coop_collector', 'game_sessions.full-metal-furies'),
 ('indie_coop_collector', 'game_sessions.heroes-of-hammerwatch'),
 ('indie_coop_collector', 'game_sessions.moving-out'),
 ('indie_coop_collector', 'game_sessions.moving-out-2'),
 ('indie_coop_collector', 'game_sessions.nobody-saves-the-world'),
 ('indie_coop_collector', 'game_sessions.northgard'),
 ('indie_coop_collector', 'game_sessions.plateup'),
 ('indie_coop_collector', 'game_sessions.risk-of-rain'),
 ('indie_coop_collector', 'game_sessions.risk-of-rain-2'),
 ('indie_coop_collector', 'game_sessions.risk-of-rain-returns'),
 ('indie_coop_collector', 'game_sessions.tmnt-shredders-revenge'),
 ('indie_coop_collector', 'game_sessions.unrailed'),
 ('indie_coop_collector', 'game_sessions.we-were-here'),
 ('indie_coop_collector', 'game_sessions.streets-of-rage-4'),
 ('indie_coop_collector', 'game_sessions.human-fall-flat'),
 ('indie_coop_collector', 'game_sessions.pico-park'),
 -- Party Collector (16)
 ('party_collector', 'game_sessions.mario-party-superstars'),
 ('party_collector', 'game_sessions.super-mario-party-jamboree'),
 ('party_collector', 'game_sessions.clubhouse-games-51'),
 ('party_collector', 'game_sessions.among-us'),
 ('party_collector', 'game_sessions.fall-guys'),
 ('party_collector', 'game_sessions.stumble-guys'),
 ('party_collector', 'game_sessions.gang-beasts'),
 ('party_collector', 'game_sessions.duck-game'),
 ('party_collector', 'game_sessions.monopoly'),
 ('party_collector', 'game_sessions.pico-park'),
 ('party_collector', 'game_sessions.human-fall-flat'),
 ('party_collector', 'game_sessions.puyo-puyo-tetris'),
 ('party_collector', 'game_sessions.speedrunners'),
 ('party_collector', 'game_sessions.lethal-league-blaze'),
 ('party_collector', 'game_sessions.nidhogg-2'),
 ('party_collector', 'game_sessions.super-animal-royale'),
 -- Wii U Explorer (9)
 ('wiiu_explorer', 'kart_sessions.mk8'),
 ('wiiu_explorer', 'turf_sessions.s1'),
 ('wiiu_explorer', 'brawl_sessions.wiiu'),
 ('wiiu_explorer', 'game_sessions.monster-hunter-3-ultimate'),
 ('wiiu_explorer', 'game_sessions.minecraft-wiiu'),
 ('wiiu_explorer', 'game_sessions.bayonetta-2'),
 ('wiiu_explorer', 'game_sessions.dr-luigi'),
 ('wiiu_explorer', 'game_sessions.sonic-all-stars-racing-transformed-wiiu'),
 ('wiiu_explorer', 'leaderboard_new_best.pikmin-3'),
 -- 3DS Explorer (23)
 ('3ds_explorer', 'kart_sessions.mk7'),
 ('3ds_explorer', 'brawl_sessions.3ds'),
 ('3ds_explorer', 'game_sessions.animal-crossing-new-leaf'),
 ('3ds_explorer', 'game_sessions.f1-2011'),
 ('3ds_explorer', 'game_sessions.ice-station-z'),
 ('3ds_explorer', 'game_sessions.ironfall-invasion'),
 ('3ds_explorer', 'game_sessions.kid-icarus-uprising'),
 ('3ds_explorer', 'game_sessions.luigis-mansion-2'),
 ('3ds_explorer', 'game_sessions.metroid-prime-federation-force'),
 ('3ds_explorer', 'game_sessions.pokemon-gen6'),
 ('3ds_explorer', 'game_sessions.puyo-puyo-20th'),
 ('3ds_explorer', 'game_sessions.resident-evil-the-mercenaries-3d'),
 ('3ds_explorer', 'game_sessions.steel-diver-sub-wars'),
 ('3ds_explorer', 'game_sessions.super-street-fighter-iv'),
 ('3ds_explorer', 'game_sessions.tetris-axis'),
 ('3ds_explorer', 'game_sessions.tri-force-heroes'),
 ('3ds_explorer', 'game_sessions.yo-kai-watch-2'),
 ('3ds_explorer', 'game_sessions.yo-kai-watch-blasters'),
 ('3ds_explorer', 'game_sessions.monster-hunter-4'),
 ('3ds_explorer', 'game_sessions.monster-hunter-4-ultimate'),
 ('3ds_explorer', 'game_sessions.monster-hunter-generations'),
 ('3ds_explorer', 'game_sessions.monster-hunter-xx'),
 ('3ds_explorer', 'game_sessions.monster-hunter-stories'),
 -- PS3 Classic Collector (30)
 ('ps3_classic_collector', 'game_sessions.call-of-duty-modern-warfare-3'),
 ('ps3_classic_collector', 'leaderboard_new_best.metal-gear-solid-peace-walker-hd'),
 ('ps3_classic_collector', 'leaderboard_new_best.demons-souls'),
 ('ps3_classic_collector', 'leaderboard_new_best.littlebigplanet'),
 ('ps3_classic_collector', 'leaderboard_new_best.littlebigplanet-2'),
 ('ps3_classic_collector', 'leaderboard_new_best.littlebigplanet-3'),
 ('ps3_classic_collector', 'leaderboard_new_best.gran-turismo-6'),
 ('ps3_classic_collector', 'leaderboard_new_best.uncharted-2-among-thieves'),
 ('ps3_classic_collector', 'leaderboard_new_best.uncharted-3-drakes-deception'),
 ('ps3_classic_collector', 'leaderboard_new_best.killzone-2'),
 ('ps3_classic_collector', 'leaderboard_new_best.killzone-3'),
 ('ps3_classic_collector', 'leaderboard_new_best.resistance-2'),
 ('ps3_classic_collector', 'leaderboard_new_best.resistance-3'),
 ('ps3_classic_collector', 'leaderboard_new_best.motorstorm'),
 ('ps3_classic_collector', 'leaderboard_new_best.warhawk'),
 ('ps3_classic_collector', 'leaderboard_new_best.starhawk'),
 ('ps3_classic_collector', 'leaderboard_new_best.journey'),
 ('ps3_classic_collector', 'leaderboard_new_best.battlefield-3'),
 ('ps3_classic_collector', 'leaderboard_new_best.call-of-duty-black-ops-ii'),
 ('ps3_classic_collector', 'leaderboard_new_best.red-dead-redemption'),
 ('ps3_classic_collector', 'leaderboard_new_best.tekken-6'),
 ('ps3_classic_collector', 'leaderboard_new_best.tekken-tag-tournament-2'),
 ('ps3_classic_collector', 'leaderboard_new_best.soulcalibur-v'),
 ('ps3_classic_collector', 'leaderboard_new_best.minecraft-playstation-3-edition'),
 ('ps3_classic_collector', 'leaderboard_new_best.playstation-all-stars-battle-royale'),
 ('ps3_classic_collector', 'leaderboard_new_best.armored-core-v'),
 ('ps3_classic_collector', 'leaderboard_new_best.blur'),
 ('ps3_classic_collector', 'leaderboard_new_best.guilty-gear-xrd-sign'),
 ('ps3_classic_collector', 'leaderboard_new_best.persona-4-arena-ultimax'),
 ('ps3_classic_collector', 'leaderboard_new_best.ultimate-marvel-vs-capcom-3')
ON CONFLICT DO NOTHING;

-- 1. Specialty mode badges (7)
INSERT INTO missions (id, title, description, kind, metric, target, reward_points, sort, active, auto_claim) VALUES
 ('s3-big-run-first', 'Big Run Defender', 'Complete a Splatoon 3 Big Run shift.', 'once', 's3_big_run_shifts', 1, 5, 3089, true, true),
 ('s3-challenge-first', 'Challenge Contender', 'Complete a Splatoon 3 Challenge match.', 'once', 's3_challenge_matches', 1, 5, 3090, true, true),
 ('s3-eggstra-work-first', 'Eggstra Worker', 'Complete a Splatoon 3 Eggstra Work shift.', 'once', 's3_eggstra_work_shifts', 1, 5, 3091, true, true),
 ('first-session-spelunky2-daily', 'Daily Delver', 'Submit a Spelunky 2 Daily Challenge run.', 'once', 'spelunky2_daily_runs', 1, 5, 3092, true, true),
 ('first-session-spelunky2-ranked', 'Ranked Spelunker', 'Submit a Spelunky 2 ranked run.', 'once', 'spelunky2_ranked_runs', 1, 5, 3093, true, true),
 ('tetris99-maximus-first', 'Maximus Challenger', 'Join a Tetris 99 Maximus Cup event.', 'once', 'tetris99_maximus_cups_joined', 1, 5, 3094, true, true),
 ('arms-party-crash-first', 'Party Crash Contender', 'Join an ARMS Party Crash event.', 'once', 'arms_party_crash_joined', 1, 5, 3095, true, true)
ON CONFLICT (id) DO NOTHING;

-- 2. Collector / Explorer meta-badges (6)
INSERT INTO missions (id, title, description, kind, metric, target, reward_points, sort, active, auto_claim) VALUES
 ('cozy-collector', 'Cozy Collector', 'Play an online session in 5 different cozy games.', 'once', 'family_games:cozy_collector', 5, 30, 3096, true, true),
 ('indie-coop-collector', 'Indie Co-op Collector', 'Play an online session in 5 different indie co-op games.', 'once', 'family_games:indie_coop_collector', 5, 30, 3097, true, true),
 ('party-collector', 'Party Collector', 'Play an online session in 5 different party games.', 'once', 'family_games:party_collector', 5, 30, 3098, true, true),
 ('wiiu-explorer', 'Wii U Explorer', 'Play an online session or set a record in 5 different Wii U games.', 'once', 'family_games:wiiu_explorer', 5, 30, 3099, true, true),
 ('3ds-explorer', '3DS Explorer', 'Play an online session in 5 different Nintendo 3DS games.', 'once', 'family_games:3ds_explorer', 5, 30, 3100, true, true),
 ('ps3-classic-collector', 'PS3 Classic Collector', 'Play an online session or set a record in 5 different PlayStation 3 games.', 'once', 'family_games:ps3_classic_collector', 5, 30, 3101, true, true)
ON CONFLICT (id) DO NOTHING;

-- 3. Flagship PS3 starter badges — Batch 1 (11)
INSERT INTO missions (id, title, description, kind, metric, target, reward_points, sort, active, auto_claim)
SELECT 'first-session-' || game, 'First online record: ' || label,
       'Post a ' || label || ' online record to the leaderboard.',
       'once', 'leaderboard_new_best.' || game, 1, 5, position, true, true
FROM (VALUES
 ('demons-souls', 'Demon''s Souls', 3102),
 ('littlebigplanet', 'LittleBigPlanet', 3103),
 ('littlebigplanet-2', 'LittleBigPlanet 2', 3104),
 ('littlebigplanet-3', 'LittleBigPlanet 3', 3105),
 ('gran-turismo-6', 'Gran Turismo 6', 3106),
 ('uncharted-2-among-thieves', 'Uncharted 2: Among Thieves', 3107),
 ('uncharted-3-drakes-deception', 'Uncharted 3: Drake''s Deception', 3108),
 ('killzone-2', 'Killzone 2', 3109),
 ('killzone-3', 'Killzone 3', 3110),
 ('resistance-2', 'Resistance 2', 3111),
 ('resistance-3', 'Resistance 3', 3112)
) AS games(game, label, position)
ON CONFLICT (id) DO NOTHING;
