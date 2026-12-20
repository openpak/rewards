-- Crash Team Racing Nitro-Fueled (Switch v1.0.15 / v983040, 0100F9F00C696000) OpenPak Rewards
-- metrics, missions, and profile titles (openpak/prds#674).
-- Follows 0055_moving_out_2_rewards.sql (sort 3350..3355), using sort 3360..3367.
-- Note: game_sessions.crash-team-racing-nitro-fueled and first-session-crash-team-racing-nitro-fueled
-- (rewarding badge-first-ctr-nf, "Nitro Drifter") already exist from migrations 0009_vendor_sessions.sql
-- and 0026_wave1_first_session_badges.sql. In-game Pit Stop cosmetics (game_id='crash-team-racing')
-- are imported via POST /internal/v1/admin/games/crash-team-racing/import using demonware's
-- tools/gen_ctr_rewards.py so third-party SKU tables stay out of public repositories.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('ctr_matchmaking_sessions', 'ctr_matchmaking_sessions', 'Crash Team Racing Nitro-Fueled online matchmaking sessions', 'distinct', 40, 1, false, 0),
 ('ctr_private_sessions', 'ctr_private_sessions', 'Crash Team Racing Nitro-Fueled private friend sessions', 'distinct', 40, 1, false, 0),
 ('ctr_time_trials_submitted', 'ctr_time_trials_submitted', 'Distinct Crash Team Racing Nitro-Fueled Time Trial tracks posted to leaderboards', 'distinct', 40, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state) VALUES
 ('title-ctr-turbo-booster', 'title', 'Turbo Booster', 'Crash Team Racing Nitro-Fueled profile title for OpenPak.', 80, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-ctr-blue-fire-ace', 'title', 'Blue Fire Ace', 'Crash Team Racing Nitro-Fueled profile title for OpenPak.', 120, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-ctr-time-trial-champ', 'title', 'Time Trial Champion', 'Crash Team Racing Nitro-Fueled profile title for OpenPak.', 150, ARRAY['web', 'app'], 1, 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, reward_item, sort, active, auto_claim) VALUES
 ('ctr-sessions-5', 'Nitro Racer: 5', 'Play 5 online sessions in Crash Team Racing Nitro-Fueled.', 'series', 'game_sessions.crash-team-racing-nitro-fueled', 5, 'first-session-crash-team-racing-nitro-fueled', 10, NULL, 3360, true, true),
 ('ctr-sessions-25', 'Grand Prix Legend: 25', 'Play 25 online sessions in Crash Team Racing Nitro-Fueled.', 'series', 'game_sessions.crash-team-racing-nitro-fueled', 25, 'ctr-sessions-5', 25, NULL, 3361, true, true),
 ('ctr-matchmaking-first', 'Online Grid Debut', 'Play an online matchmaking session in Crash Team Racing Nitro-Fueled.', 'once', 'ctr_matchmaking_sessions', 1, NULL, 5, NULL, 3362, true, true),
 ('ctr-matchmaking-10', 'Online Grid Regular: 10', 'Play 10 online matchmaking sessions in Crash Team Racing Nitro-Fueled.', 'series', 'ctr_matchmaking_sessions', 10, 'ctr-matchmaking-first', 15, NULL, 3363, true, true),
 ('ctr-private-first', 'Friendly Rivalry', 'Play a private online session with friends in Crash Team Racing Nitro-Fueled.', 'once', 'ctr_private_sessions', 1, NULL, 10, NULL, 3364, true, true),
 ('ctr-time-trial-first', 'Clock Chaser', 'Post a Time Trial leaderboard time in Crash Team Racing Nitro-Fueled.', 'once', 'ctr_time_trials_submitted', 1, NULL, 5, NULL, 3365, true, true),
 ('ctr-time-trial-10', 'Track Specialist: 10', 'Post Time Trial leaderboard times on 10 different tracks in Crash Team Racing Nitro-Fueled.', 'series', 'ctr_time_trials_submitted', 10, 'ctr-time-trial-first', 15, NULL, 3366, true, true),
 ('ctr-time-trial-25', 'Circuit Master: 25', 'Post Time Trial leaderboard times on 25 different tracks in Crash Team Racing Nitro-Fueled.', 'series', 'ctr_time_trials_submitted', 25, 'ctr-time-trial-10', 30, NULL, 3367, true, true)
ON CONFLICT (id) DO NOTHING;
