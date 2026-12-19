-- Don't Starve Together (Switch) Rewards metrics and missions.
-- Follows 0039_human_fall_flat_rewards.sql (sort 3200..3207), using sort 3210..3217.
-- Note: game_sessions.dont-starve-together and first-session-dont-starve-together already exist
-- from migrations 0005_game_sessions.sql, 0009_vendor_sessions.sql, and 0026_wave1_first_session_badges.sql.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('dst_sessions_hosted', 'dst_sessions_hosted', 'Don''t Starve Together online co-op worlds hosted', 'distinct', 10, 1, false, 0),
 ('dst_party_sessions', 'dst_party_sessions', 'Don''t Starve Together 4+ player online sessions completed', 'distinct', 10, 1, false, 0),
 ('dst_seasons_played', 'dst_seasons_played', 'Distinct Don''t Starve Together seasons played online', 'distinct', 10, 1, false, 0),
 ('dst_caves_sessions', 'dst_caves_sessions', 'Don''t Starve Together online co-op sessions with Caves active', 'distinct', 10, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('dst-coop-5', 'Campfire Crew: 5', 'Play 5 online co-op sessions in Don''t Starve Together.', 'series', 'game_sessions.dont-starve-together', 5, 'first-session-dont-starve-together', 10, 3210, true, true),
 ('dst-coop-25', 'Constant Veterans: 25', 'Play 25 online co-op sessions in Don''t Starve Together.', 'series', 'game_sessions.dont-starve-together', 25, 'dst-coop-5', 25, 3211, true, true),
 ('dst-host-first', 'Campfire Host', 'Host an online co-op world with another player in Don''t Starve Together.', 'once', 'dst_sessions_hosted', 1, NULL, 10, 3212, true, true),
 ('dst-host-10', 'Seasoned Host: 10', 'Host 10 online co-op worlds with other players in Don''t Starve Together.', 'series', 'dst_sessions_hosted', 10, 'dst-host-first', 25, 3213, true, true),
 ('dst-squad-4', 'Survivors Together', 'Play an online session with 4 or more players in Don''t Starve Together.', 'once', 'dst_party_sessions', 1, NULL, 15, 3214, true, true),
 ('dst-seasons-2', 'Through the Seasons: 2', 'Play online in 2 different seasons in Don''t Starve Together.', 'series', 'dst_seasons_played', 2, NULL, 10, 3215, true, true),
 ('dst-seasons-4', 'Four Seasons Survivor', 'Play online across all 4 seasons in Don''t Starve Together.', 'series', 'dst_seasons_played', 4, 'dst-seasons-2', 25, 3216, true, true),
 ('dst-caves-first', 'Into the Caves', 'Play an online co-op session in a world with Caves active in Don''t Starve Together.', 'once', 'dst_caves_sessions', 1, NULL, 15, 3217, true, true)
ON CONFLICT (id) DO NOTHING;
