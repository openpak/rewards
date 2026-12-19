-- Wave 4B (final wave): remaining 17 PS3 leaderboard starter badges
-- and 7 Xbox 360 starter badges (openpak/prds#583).
-- Follows 0032_splatoon2_gear_and_metrics.sql (sort 3120..3123) and
-- 0033_splatoon3_rewards.sql (sort 3130..3139), using sort 3140..3163.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend) VALUES
 ('game_sessions.x360-call-of-duty-black-ops-ii', 'game_sessions', 'Call of Duty: Black Ops II (Xbox 360) online sessions', 'distinct', 40, 1, false)
ON CONFLICT (id) DO NOTHING;

-- 1. Remaining PS3 leaderboard starter badges (17, sort 3140..3156)
INSERT INTO missions (id, title, description, kind, metric, target, reward_points, sort, active, auto_claim)
SELECT 'first-session-' || game, 'First online record: ' || label,
       'Post an online record in ' || label || '.',
       'once', 'leaderboard_new_best.' || game, 1, 5, position, true, true
FROM (VALUES
 ('motorstorm', 'MotorStorm', 3140),
 ('warhawk', 'Warhawk', 3141),
 ('starhawk', 'Starhawk', 3142),
 ('journey', 'Journey', 3143),
 ('battlefield-3', 'Battlefield 3', 3144),
 ('call-of-duty-black-ops-ii', 'Call of Duty: Black Ops II', 3145),
 ('red-dead-redemption', 'Red Dead Redemption', 3146),
 ('tekken-6', 'Tekken 6', 3147),
 ('tekken-tag-tournament-2', 'Tekken Tag Tournament 2', 3148),
 ('soulcalibur-v', 'Soulcalibur V', 3149),
 ('minecraft-playstation-3-edition', 'Minecraft: PlayStation 3 Edition', 3150),
 ('playstation-all-stars-battle-royale', 'PlayStation All-Stars Battle Royale', 3151),
 ('armored-core-v', 'Armored Core V', 3152),
 ('blur', 'Blur', 3153),
 ('guilty-gear-xrd-sign', 'Guilty Gear Xrd -SIGN-', 3154),
 ('persona-4-arena-ultimax', 'Persona 4 Arena Ultimax', 3155),
 ('ultimate-marvel-vs-capcom-3', 'Ultimate Marvel vs. Capcom 3', 3156)
) AS games(game, label, position)
ON CONFLICT (id) DO NOTHING;

-- 2. Xbox 360 starter badges (7, sort 3157..3163)
INSERT INTO missions (id, title, description, kind, metric, target, reward_points, sort, active, auto_claim) VALUES
 ('first-session-x360-call-of-duty-black-ops-ii', 'First online session: Call of Duty: Black Ops II (Xbox 360)', 'Play an online session of Call of Duty: Black Ops II on Xbox 360.', 'once', 'game_sessions.x360-call-of-duty-black-ops-ii', 1, 5, 3157, true, true),
 ('first-session-x360-halo-3', 'First online record: Halo 3', 'Post an online record in Halo 3.', 'once', 'leaderboard_new_best.x360:4D5307E6', 1, 5, 3158, true, true),
 ('first-session-x360-halo-reach', 'First online record: Halo: Reach', 'Post an online record in Halo: Reach.', 'once', 'leaderboard_new_best.x360:4D53085B', 1, 5, 3159, true, true),
 ('first-session-x360-halo-4', 'First online record: Halo 4', 'Post an online record in Halo 4.', 'once', 'leaderboard_new_best.x360:4D530919', 1, 5, 3160, true, true),
 ('first-session-x360-gears-of-war-2', 'First online record: Gears of War 2', 'Post an online record in Gears of War 2.', 'once', 'leaderboard_new_best.x360:4D53082D', 1, 5, 3161, true, true),
 ('first-session-x360-gears-of-war-3', 'First online record: Gears of War 3', 'Post an online record in Gears of War 3.', 'once', 'leaderboard_new_best.x360:4D5308AB', 1, 5, 3162, true, true),
 ('first-session-x360-forza-motorsport-4', 'First online record: Forza Motorsport 4', 'Post an online record in Forza Motorsport 4.', 'once', 'leaderboard_new_best.x360:4D530910', 1, 5, 3163, true, true)
ON CONFLICT (id) DO NOTHING;
