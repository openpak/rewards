-- Wave 1 per-game first-session badges and auto-claim parity (openpak/prds#583).
-- Add session metrics for Switch titles missing from earlier seed migrations.
INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend) VALUES
 ('game_sessions.minecraft-dungeons', 'game_sessions', 'Minecraft Dungeons online sessions', 'distinct', 40, 1, false),
 ('game_sessions.super-mario-odyssey', 'game_sessions', 'Super Mario Odyssey online sessions', 'distinct', 40, 1, false)
ON CONFLICT (id) DO NOTHING;

-- Ensure flagship Switch first-session missions auto-claim their points and badge.
UPDATE missions SET active = true, auto_claim = true
 WHERE id IN ('kart-first-mk8dx', 'splatoon-first-s2', 'smash-first-ult');

-- Wave 1 flagship & live/beta Switch first-session missions (reward_item linked via admin API).
INSERT INTO missions (id, title, description, kind, metric, target, reward_points, sort, active, auto_claim)
SELECT 'first-session-' || game, 'First online session: ' || label,
       'Play ' || label || ' online with another player for at least three minutes.',
       'once', 'game_sessions.' || game, 1, 5, position, true, true
FROM (VALUES
 ('streets-of-rage-4', 'Streets of Rage 4', 3013),
 ('animal-crossing-new-horizons', 'Animal Crossing: New Horizons', 3014),
 ('minecraft', 'Minecraft', 3015),
 ('minecraft-dungeons', 'Minecraft Dungeons', 3016),
 ('stardew-valley', 'Stardew Valley', 3017),
 ('luigis-mansion-3', 'Luigi''s Mansion 3', 3018),
 ('among-us', 'Among Us', 3019),
 ('crash-team-racing-nitro-fueled', 'Crash Team Racing Nitro-Fueled', 3020),
 ('plants-vs-zombies-battle-for-neighborville', 'Plants vs. Zombies: Battle for Neighborville', 3021),
 ('outbound', 'Outbound', 3022),
 ('super-mario-odyssey', 'Super Mario Odyssey', 3023),
 ('dont-starve-together', 'Don''t Starve Together', 3024),
 ('super-animal-royale', 'Super Animal Royale', 3025),
 ('super-mario-party-jamboree', 'Super Mario Party Jamboree', 3026),
 ('tetris-99', 'Tetris 99', 3027),
 ('kirbys-dream-buffet', 'Kirby''s Dream Buffet', 3028)
) AS games(game, label, position)
ON CONFLICT (id) DO NOTHING;
