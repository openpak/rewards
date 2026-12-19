-- PlateUp! (Switch) Rewards metrics and missions.
-- Follows 0037_outbound_rewards.sql (sort 3180..3186), using sort 3190..3194.
-- Note: game_sessions.plateup and first-session-plateup already exist from
-- migrations 0008_npln_game_sessions.sql and 0029_wave2b_first_session_badges.sql.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('leaderboard_new_best.plateup', 'leaderboard_new_best', 'PlateUp! new speedrun personal bests', 'sum', 100, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('plateup-coop-5', 'Kitchen Crew: 5', 'Play 5 online co-op sessions in PlateUp!.', 'series', 'game_sessions.plateup', 5, 'first-session-plateup', 10, 3190, true, true),
 ('plateup-coop-25', 'Master Chefs: 25', 'Play 25 online co-op sessions in PlateUp!.', 'series', 'game_sessions.plateup', 25, 'plateup-coop-5', 25, 3191, true, true),
 ('plateup-speedrun-first', 'First Speedrun Record', 'Post your first weekly speedrun time on the PlateUp! leaderboards.', 'once', 'leaderboard_new_best.plateup', 1, NULL, 10, 3192, true, true),
 ('plateup-speedrun-5', 'Speedrun Challenger: 5', 'Set 5 new personal bests on the PlateUp! weekly speedrun leaderboards.', 'series', 'leaderboard_new_best.plateup', 5, 'plateup-speedrun-first', 15, 3193, true, true),
 ('plateup-speedrun-20', 'Kitchen Speedster: 20', 'Set 20 new personal bests on the PlateUp! weekly speedrun leaderboards.', 'series', 'leaderboard_new_best.plateup', 20, 'plateup-speedrun-5', 30, 3194, true, true)
ON CONFLICT (id) DO NOTHING;
