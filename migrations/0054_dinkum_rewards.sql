-- Dinkum (Switch v1.0.7.13, 0100A5A020D5E000) OpenPak Rewards metrics,
-- missions, profile badge, and profile titles (openpak/prds#673).
-- Follows 0053_smb35_rewards.sql (sort 3330..3337), using sort 3340..3346.
-- Note: game_sessions.dinkum, first-session-dinkum (badge-first-dinkum,
-- "Outback Settler"), and cozy_collector membership already exist from
-- migrations 0008_npln_game_sessions.sql, 0027_wave2a_first_session_badges.sql,
-- and 0031_wave4a_specialty_collectors_ps3_badges.sql.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('dinkum_islands_hosted', 'dinkum_islands_hosted', 'Dinkum online island sessions hosted', 'distinct', 40, 1, false, 0),
 ('dinkum_full_island_party', 'dinkum_full_island_party', 'Dinkum full 4-player online island sessions', 'distinct', 40, 1, false, 0),
 ('dinkum_islands_visited', 'dinkum_islands_visited', 'Distinct players'' islands visited online in Dinkum', 'distinct', 40, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state) VALUES
 ('badge-dinkum-outback-pioneer', 'badge', 'Outback Pioneer', 'Played 25 online co-op sessions in Dinkum.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-dinkum-bush-ranger', 'title', 'Bush Ranger', 'Dinkum profile title for OpenPak.', 80, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-dinkum-island-mayor', 'title', 'Island Mayor', 'Dinkum profile title for OpenPak.', 120, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-dinkum-outback-legend', 'title', 'Outback Legend', 'Dinkum profile title for OpenPak.', 150, ARRAY['web', 'app'], 1, 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, reward_item, sort, active, auto_claim) VALUES
 ('dinkum-coop-5', 'Outback Neighbour: 5', 'Play 5 online co-op sessions in Dinkum.', 'series', 'game_sessions.dinkum', 5, 'first-session-dinkum', 10, NULL, 3340, true, true),
 ('dinkum-coop-25', 'Outback Pioneer: 25', 'Play 25 online co-op sessions in Dinkum.', 'series', 'game_sessions.dinkum', 25, 'dinkum-coop-5', 25, 'badge-dinkum-outback-pioneer', 3341, true, true),
 ('dinkum-host-first', 'Open Gate', 'Host an online co-op island session in Dinkum.', 'once', 'dinkum_islands_hosted', 1, NULL, 10, NULL, 3342, true, true),
 ('dinkum-host-10', 'Island Host: 10', 'Host 10 online co-op island sessions in Dinkum.', 'series', 'dinkum_islands_hosted', 10, 'dinkum-host-first', 25, NULL, 3343, true, true),
 ('dinkum-full-party', 'Full Island Crew', 'Play an online session with 4 players on the same island in Dinkum.', 'once', 'dinkum_full_island_party', 1, NULL, 20, NULL, 3344, true, true),
 ('dinkum-visit-3', 'Island Hopper: 3', 'Visit 3 different players'' islands online in Dinkum.', 'series', 'dinkum_islands_visited', 3, NULL, 15, NULL, 3345, true, true),
 ('dinkum-visit-10', 'Outback Traveller: 10', 'Visit 10 different players'' islands online in Dinkum.', 'series', 'dinkum_islands_visited', 10, 'dinkum-visit-3', 30, NULL, 3346, true, true)
ON CONFLICT (id) DO NOTHING;
