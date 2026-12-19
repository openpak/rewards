-- Outbound (Switch) Rewards metrics and missions.
-- Follows 0035_grounded_rewards.sql (sort 3170..3177), using sort 3180..3186.
-- Note: game_sessions.outbound and first-session-outbound already exist from
-- migrations 0009_vendor_sessions.sql and 0026_wave1_first_session_badges.sql.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('outbound_sessions_hosted', 'outbound_sessions_hosted', 'Outbound online co-op sessions hosted', 'distinct', 10, 1, false, 0),
 ('outbound_full_convoy', 'outbound_full_convoy', 'Outbound 4-player online co-op sessions completed', 'distinct', 10, 1, false, 0),
 ('outbound_biomes_visited', 'outbound_biomes_visited', 'Distinct Outbound regions played online', 'distinct', 10, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('outbound-coop-5', 'Road Trip Crew: 5', 'Play 5 online co-op sessions in Outbound.', 'series', 'game_sessions.outbound', 5, 'first-session-outbound', 10, 3180, true, true),
 ('outbound-coop-25', 'Nomad Veterans: 25', 'Play 25 online co-op sessions in Outbound.', 'series', 'game_sessions.outbound', 25, 'outbound-coop-5', 25, 3181, true, true),
 ('outbound-host-first', 'Camp Host', 'Host an online co-op session in Outbound.', 'once', 'outbound_sessions_hosted', 1, NULL, 10, 3182, true, true),
 ('outbound-host-10', 'Seasoned Guide', 'Host 10 online co-op sessions in Outbound.', 'series', 'outbound_sessions_hosted', 10, 'outbound-host-first', 25, 3183, true, true),
 ('outbound-full-convoy', 'Full Convoy', 'Complete an online co-op session with a full 4-player crew in Outbound.', 'once', 'outbound_full_convoy', 1, NULL, 15, 3184, true, true),
 ('outbound-biomes-2', 'Open Road Explorer', 'Play online across 2 different regions in Outbound.', 'series', 'outbound_biomes_visited', 2, NULL, 10, 3185, true, true),
 ('outbound-biomes-4', 'Cross-Country Nomad', 'Play online across all 4 regions in Outbound.', 'series', 'outbound_biomes_visited', 4, 'outbound-biomes-2', 25, 3186, true, true)
ON CONFLICT (id) DO NOTHING;
