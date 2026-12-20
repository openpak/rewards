-- Moving Out 2 (Switch v1.3.315, 010065D018172000) OpenPak Rewards metrics, missions, and profile titles (openpak/prds#675).
-- Follows 0054_dinkum_rewards.sql (sort 3340..3346), using sort 3350..3355.
-- Note: game_sessions.moving-out-2, first-session-moving-out-2 (badge-first-moving-out-2 "Portal Mover"),
-- and indie_coop_collector already exist from migrations 0009_vendor_sessions.sql,
-- 0029_wave2b_first_session_badges.sql, and 0031_wave4a_specialty_collectors_ps3_badges.sql.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('moving_out_2_sessions_hosted', 'moving_out_2_sessions_hosted', 'Moving Out 2 online co-op sessions hosted', 'distinct', 10, 1, false, 0),
 ('moving_out_2_full_crew', 'moving_out_2_full_crew', 'Moving Out 2 full 4-player online co-op sessions', 'distinct', 10, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state) VALUES
 ('title-moving-out-2-mover', 'title', 'Smooth Mover', 'Moving Out 2 profile title for OpenPak.', 80, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-moving-out-2-captain', 'title', 'Crew Captain', 'Moving Out 2 profile title for OpenPak.', 120, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-moving-out-2-dimension-hauler', 'title', 'Dimension Hauler', 'Moving Out 2 profile title for OpenPak.', 150, ARRAY['web', 'app'], 1, 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, reward_item, sort, active, auto_claim) VALUES
 ('moving-out-2-sessions-5', 'Smooth Moves: 5', 'Play 5 online co-op sessions in Moving Out 2.', 'series', 'game_sessions.moving-out-2', 5, 'first-session-moving-out-2', 10, NULL, 3350, true, true),
 ('moving-out-2-sessions-25', 'Packmore Veteran: 25', 'Play 25 online co-op sessions in Moving Out 2.', 'series', 'game_sessions.moving-out-2', 25, 'moving-out-2-sessions-5', 25, NULL, 3351, true, true),
 ('moving-out-2-host-first', 'Moving Crew Captain', 'Host an online co-op session in Moving Out 2.', 'once', 'moving_out_2_sessions_hosted', 1, NULL, 10, NULL, 3352, true, true),
 ('moving-out-2-host-10', 'Dispatch Chief: 10', 'Host 10 online co-op sessions in Moving Out 2.', 'series', 'moving_out_2_sessions_hosted', 10, 'moving-out-2-host-first', 25, NULL, 3353, true, true),
 ('moving-out-2-full-crew-first', 'Full Moving Crew', 'Play an online co-op session in a full 4-player crew in Moving Out 2.', 'once', 'moving_out_2_full_crew', 1, NULL, 15, NULL, 3354, true, true),
 ('moving-out-2-full-crew-5', 'Four-Mover Force: 5', 'Play 5 online co-op sessions in a full 4-player crew in Moving Out 2.', 'series', 'moving_out_2_full_crew', 5, 'moving-out-2-full-crew-first', 25, NULL, 3355, true, true)
ON CONFLICT (id) DO NOTHING;
