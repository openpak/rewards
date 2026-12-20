-- Risk of Rain Returns (Switch v1.0.3, 0100D1801A0F4000) OpenPak Rewards
-- metrics, missions, profile badge, and profile titles (openpak/prds#672).
-- Follows 0050_arms_rewards.sql (sort 3290..3298), using sort 3300..3307.
-- Note: game_sessions.risk-of-rain-returns, first-session-risk-of-rain-returns
-- (badge-first-risk-of-rain-returns), and indie_coop_collector membership already exist
-- from migrations 0005_game_sessions.sql, 0029_wave2b_first_session_badges.sql, and
-- 0031_wave4a_specialty_collectors_ps3_badges.sql.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('rorr_quickplay_sessions', 'rorr_quickplay_sessions', 'Risk of Rain Returns Quickplay online sessions', 'distinct', 40, 1, false, 0),
 ('rorr_friends_sessions', 'rorr_friends_sessions', 'Risk of Rain Returns Friends lobby online sessions', 'distinct', 40, 1, false, 0),
 ('rorr_squad_sessions', 'rorr_squad_sessions', 'Risk of Rain Returns 4-player online squad sessions', 'distinct', 40, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state) VALUES
 ('badge-rorr-monsoon-veteran', 'badge', 'Monsoon Veteran', 'Played 25 online co-op sessions in Risk of Rain Returns.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-rorr-contact-light', 'title', 'Contact Light Survivor', 'Risk of Rain Returns profile title for OpenPak.', 80, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-rorr-petrichor-wanderer', 'title', 'Petrichor V Wanderer', 'Risk of Rain Returns profile title for OpenPak.', 120, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-rorr-providence-challenger', 'title', 'Providence Challenger', 'Risk of Rain Returns profile title for OpenPak.', 150, ARRAY['web', 'app'], 1, 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, reward_item, sort, active, auto_claim) VALUES
 ('rorr-sessions-5', 'Drop Pod Crew: 5', 'Play 5 online co-op sessions in Risk of Rain Returns.', 'series', 'game_sessions.risk-of-rain-returns', 5, 'first-session-risk-of-rain-returns', 10, NULL, 3300, true, true),
 ('rorr-sessions-25', 'Monsoon Veteran: 25', 'Play 25 online co-op sessions in Risk of Rain Returns.', 'series', 'game_sessions.risk-of-rain-returns', 25, 'rorr-sessions-5', 25, 'badge-rorr-monsoon-veteran', 3301, true, true),
 ('rorr-quickplay-first', 'Quickplay Drop', 'Play an online Quickplay session in Risk of Rain Returns.', 'once', 'rorr_quickplay_sessions', 1, NULL, 5, NULL, 3302, true, true),
 ('rorr-quickplay-10', 'Quickplay Regular: 10', 'Play 10 online Quickplay sessions in Risk of Rain Returns.', 'series', 'rorr_quickplay_sessions', 10, 'rorr-quickplay-first', 15, NULL, 3303, true, true),
 ('rorr-friends-first', 'Friends on Petrichor V', 'Play an online Friends lobby session in Risk of Rain Returns.', 'once', 'rorr_friends_sessions', 1, NULL, 10, NULL, 3304, true, true),
 ('rorr-friends-10', 'Co-op Squadmates: 10', 'Play 10 online Friends lobby sessions in Risk of Rain Returns.', 'series', 'rorr_friends_sessions', 10, 'rorr-friends-first', 20, NULL, 3305, true, true),
 ('rorr-squad-first', 'Full Four-Survivor Squad', 'Play an online session with 4 players in Risk of Rain Returns.', 'once', 'rorr_squad_sessions', 1, NULL, 15, NULL, 3306, true, true),
 ('rorr-squad-5', 'Full Squad Veterans: 5', 'Play 5 online sessions with 4 players in Risk of Rain Returns.', 'series', 'rorr_squad_sessions', 5, 'rorr-squad-first', 25, NULL, 3307, true, true)
ON CONFLICT (id) DO NOTHING;
