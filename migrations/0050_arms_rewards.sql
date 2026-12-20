-- ARMS (Switch v5.5.1, 01009B500007C000) OpenPak Rewards metrics, missions, and profile titles (openpak/prds#667).
-- Follows 0049_minecraft_legends_rewards.sql (sort 3280..3282), using sort 3290..3298.
-- Note: game_sessions.arms, sports-first-arms (badge-first-sports-arms), arms_party_crash_joined,
-- arms_party_crash_points, and arms-party-crash-first (badge-arms-party-crash-contender) already exist
-- from migrations 0005_game_sessions.sql, 0010_game_families.sql, 0022_live_events.sql,
-- 0023_game_earnings.sql, and 0031_wave4a_specialty_collectors_ps3_badges.sql.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('arms_party_sessions', 'arms_party_sessions', 'ARMS Party Match online sessions', 'distinct', 40, 1, false, 0),
 ('arms_ranked_sessions', 'arms_ranked_sessions', 'ARMS Ranked Match online sessions', 'distinct', 40, 1, false, 0),
 ('arms_friend_sessions', 'arms_friend_sessions', 'ARMS Friends lobby online sessions', 'distinct', 40, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state) VALUES
 ('title-arms-spring-brawler', 'title', 'Spring Brawler', 'ARMS profile title for OpenPak.', 80, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-arms-grand-prix-champ', 'title', 'Grand Prix Champion', 'ARMS profile title for OpenPak.', 120, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-arms-party-crash-star', 'title', 'Party Crash Star', 'ARMS profile title for OpenPak.', 150, ARRAY['web', 'app'], 1, 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, reward_item, sort, active, auto_claim) VALUES
 ('arms-sessions-5', 'ARMS Contender: 5', 'Play 5 online sessions in ARMS.', 'series', 'game_sessions.arms', 5, 'sports-first-arms', 10, NULL, 3290, true, true),
 ('arms-sessions-25', 'ARMS Grand Prix Veteran: 25', 'Play 25 online sessions in ARMS.', 'series', 'game_sessions.arms', 25, 'arms-sessions-5', 25, NULL, 3291, true, true),
 ('arms-party-first', 'Party Lobby Regular', 'Play an online Party Match session in ARMS.', 'once', 'arms_party_sessions', 1, NULL, 5, NULL, 3292, true, true),
 ('arms-party-10', 'Party Lobby Veteran: 10', 'Play 10 online Party Match sessions in ARMS.', 'series', 'arms_party_sessions', 10, 'arms-party-first', 15, NULL, 3293, true, true),
 ('arms-ranked-first', 'Ranked Debut', 'Play an online Ranked Match session in ARMS.', 'once', 'arms_ranked_sessions', 1, NULL, 10, NULL, 3294, true, true),
 ('arms-ranked-10', 'Ranked Contender: 10', 'Play 10 online Ranked Match sessions in ARMS.', 'series', 'arms_ranked_sessions', 10, 'arms-ranked-first', 25, NULL, 3295, true, true),
 ('arms-friends-first', 'Sparring Partners', 'Play an online Friends lobby session in ARMS.', 'once', 'arms_friend_sessions', 1, NULL, 10, NULL, 3296, true, true),
 ('arms-party-crash-points-500', 'Party Crash Scorer: 500', 'Earn 500 Party Crash bonus points in ARMS.', 'series', 'arms_party_crash_points', 500, 'arms-party-crash-first', 15, NULL, 3297, true, true),
 ('arms-party-crash-points-2500', 'Party Crash Superstar: 2,500', 'Earn 2,500 Party Crash bonus points in ARMS.', 'series', 'arms_party_crash_points', 2500, 'arms-party-crash-points-500', 30, NULL, 3298, true, true)
ON CONFLICT (id) DO NOTHING;
