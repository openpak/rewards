-- Human: Fall Flat (Switch) Rewards metrics and missions.
-- Follows 0038_plateup_rewards.sql (sort 3190..3194), using sort 3200..3207.
-- Note: game_sessions.human-fall-flat and first-session-human-fall-flat already exist from
-- migrations 0008_npln_game_sessions.sql and 0023_game_earnings.sql (linked to badge-first-human-fall-flat).

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('human_fall_flat_sessions_hosted', 'human_fall_flat_sessions_hosted', 'Human: Fall Flat online co-op sessions hosted', 'distinct', 10, 1, false, 0),
 ('human_fall_flat_party_sessions', 'human_fall_flat_party_sessions', 'Human: Fall Flat 4+ player online sessions completed', 'distinct', 10, 1, false, 0),
 ('human_fall_flat_full_house', 'human_fall_flat_full_house', 'Human: Fall Flat full 8-player online sessions completed', 'distinct', 10, 1, false, 0),
 ('human_fall_flat_levels_played', 'human_fall_flat_levels_played', 'Distinct Human: Fall Flat levels played online', 'distinct', 20, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('human-fall-flat-coop-5', 'Dream Squad: 5', 'Play 5 online co-op sessions in Human: Fall Flat.', 'series', 'game_sessions.human-fall-flat', 5, 'first-session-human-fall-flat', 10, 3200, true, true),
 ('human-fall-flat-coop-25', 'Dream Veterans: 25', 'Play 25 online co-op sessions in Human: Fall Flat.', 'series', 'game_sessions.human-fall-flat', 25, 'human-fall-flat-coop-5', 25, 3201, true, true),
 ('human-fall-flat-host-first', 'Dream Host', 'Host an online co-op session in Human: Fall Flat.', 'once', 'human_fall_flat_sessions_hosted', 1, NULL, 10, 3202, true, true),
 ('human-fall-flat-host-10', 'Master Dream Weaver', 'Host 10 online co-op sessions in Human: Fall Flat.', 'series', 'human_fall_flat_sessions_hosted', 10, 'human-fall-flat-host-first', 25, 3203, true, true),
 ('human-fall-flat-squad-4', 'Wobbly Squad', 'Play an online session with 4 or more players in Human: Fall Flat.', 'once', 'human_fall_flat_party_sessions', 1, NULL, 15, 3204, true, true),
 ('human-fall-flat-full-house', 'Full House', 'Play an online session in a full 8-player lobby in Human: Fall Flat.', 'once', 'human_fall_flat_full_house', 1, NULL, 25, 3205, true, true),
 ('human-fall-flat-levels-3', 'Dream Explorer: 3', 'Play 3 different levels online with other players in Human: Fall Flat.', 'series', 'human_fall_flat_levels_played', 3, NULL, 10, 3206, true, true),
 ('human-fall-flat-levels-10', 'Dream Globetrotter: 10', 'Play 10 different levels online with other players in Human: Fall Flat.', 'series', 'human_fall_flat_levels_played', 10, 'human-fall-flat-levels-3', 25, 3207, true, true)
ON CONFLICT (id) DO NOTHING;
