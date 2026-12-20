-- Super Mario Maker 2 (Switch v3.0.3, 01009B90006DC000) OpenPak Rewards
-- metrics, missions, profile badges, and profile titles (openpak/prds#668).
-- Follows 0051_risk_of_rain_returns_rewards.sql (sort 3300..3307), using sort 3310..3329.
-- Note: maker_courses_played, maker_courses_uploaded, game_sessions.super-mario-maker-2,
-- and leaderboard_new_best.super-mario-maker-2 already exist from migrations 0002, 0005, and 0012.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('maker_courses_cleared', 'maker_courses_cleared', 'Super Mario Maker 2 courses cleared', 'distinct', 200, 1, false, 0),
 ('smm2_first_clears', 'smm2_first_clears', 'Super Mario Maker 2 First Clears earned', 'distinct', 50, 1, false, 0),
 ('smm2_world_records', 'smm2_world_records', 'Super Mario Maker 2 World Records set', 'sum', 50, 1, false, 0),
 ('smm2_likes_received', 'smm2_likes_received', 'Super Mario Maker 2 Likes received on uploaded courses', 'sum', 200, 1, false, 0),
 ('smm2_endless_clears', 'smm2_endless_clears', 'Super Mario Maker 2 Endless Challenge courses cleared', 'sum', 200, 1, false, 0),
 ('smm2_versus_wins', 'smm2_versus_wins', 'Super Mario Maker 2 Multiplayer Versus wins', 'sum', 100, 1, false, 0),
 ('smm2_coop_clears', 'smm2_coop_clears', 'Super Mario Maker 2 Multiplayer Co-op clears', 'sum', 100, 1, false, 0),
 ('smm2_super_worlds_published', 'smm2_super_worlds_published', 'Super Mario Maker 2 Super Worlds published', 'distinct', 10, 1, false, 0),
 ('smm2_super_worlds_cleared', 'smm2_super_worlds_cleared', 'Super Mario Maker 2 Super Worlds cleared', 'distinct', 20, 1, false, 0),
 ('smm2_comments_posted', 'smm2_comments_posted', 'Super Mario Maker 2 course comments posted', 'sum', 100, 1, false, 0),
 ('smm2_ninji_clears', 'smm2_ninji_clears', 'Super Mario Maker 2 Ninji Speedrun courses cleared', 'distinct', 20, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state) VALUES
 ('badge-smm2-first-clear', 'badge', 'First Clear Trailblazer', 'Earned 10 First Clears in Super Mario Maker 2.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-smm2-world-record', 'badge', 'Course World Speedrunner', 'Set 10 World Records in Super Mario Maker 2.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-smm2-endless-runner', 'badge', 'Endless Challenger', 'Cleared 50 courses in Endless Challenge in Super Mario Maker 2.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-smm2-versus-champ', 'badge', 'Versus Goalpost Champion', 'Won 25 Multiplayer Versus matches in Super Mario Maker 2.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-smm2-world-architect', 'badge', 'Super World Architect', 'Published a Super World in Super Mario Maker 2.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-smm2-world-conqueror', 'badge', 'Super World Conqueror', 'Cleared 5 Super Worlds in Super Mario Maker 2.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-smm2-course-architect', 'title', 'Course Architect', 'Super Mario Maker 2 profile title for OpenPak.', 80, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-smm2-speedrun-ace', 'title', 'World Record Hunter', 'Super Mario Maker 2 profile title for OpenPak.', 120, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-smm2-endless-legend', 'title', 'Endless Legend', 'Super Mario Maker 2 profile title for OpenPak.', 150, ARRAY['web', 'app'], 1, 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, reward_item, sort, active, auto_claim) VALUES
 ('smm2-clear-1', 'First Goalpost', 'Clear a course made by another player in Super Mario Maker 2.', 'once', 'maker_courses_cleared', 1, NULL, 5, NULL, 3310, true, true),
 ('smm2-clear-25', 'Course Clearer: 25', 'Clear 25 different courses in Super Mario Maker 2.', 'series', 'maker_courses_cleared', 25, 'smm2-clear-1', 15, NULL, 3311, true, true),
 ('smm2-clear-100', 'Course Master: 100', 'Clear 100 different courses in Super Mario Maker 2.', 'series', 'maker_courses_cleared', 100, 'smm2-clear-25', 30, NULL, 3312, true, true),
 ('smm2-first-clear-1', 'First Clear!', 'Be the first player to clear a course in Super Mario Maker 2.', 'once', 'smm2_first_clears', 1, NULL, 10, NULL, 3313, true, true),
 ('smm2-first-clear-10', 'First Clear Trailblazer: 10', 'Earn 10 First Clears in Super Mario Maker 2.', 'series', 'smm2_first_clears', 10, 'smm2-first-clear-1', 25, 'badge-smm2-first-clear', 3314, true, true),
 ('smm2-world-record-1', 'Record Breaker', 'Set a World Record on a course in Super Mario Maker 2.', 'once', 'smm2_world_records', 1, NULL, 10, NULL, 3315, true, true),
 ('smm2-world-record-10', 'World Record Hunter: 10', 'Set 10 World Records in Super Mario Maker 2.', 'series', 'smm2_world_records', 10, 'smm2-world-record-1', 25, 'badge-smm2-world-record', 3316, true, true),
 ('smm2-likes-1', 'Crowd Pleaser', 'Receive your first Like on an uploaded course in Super Mario Maker 2.', 'once', 'smm2_likes_received', 1, NULL, 5, NULL, 3317, true, true),
 ('smm2-likes-25', 'Fan Favorite Maker: 25', 'Receive 25 Likes on your uploaded courses in Super Mario Maker 2.', 'series', 'smm2_likes_received', 25, 'smm2-likes-1', 20, NULL, 3318, true, true),
 ('smm2-endless-10', 'Endless Starter: 10', 'Clear 10 courses in Endless Challenge in Super Mario Maker 2.', 'series', 'smm2_endless_clears', 10, NULL, 10, NULL, 3319, true, true),
 ('smm2-endless-50', 'Endless Challenger: 50', 'Clear 50 courses in Endless Challenge in Super Mario Maker 2.', 'series', 'smm2_endless_clears', 50, 'smm2-endless-10', 25, 'badge-smm2-endless-runner', 3320, true, true),
 ('smm2-versus-win-1', 'Versus Victory', 'Win a Multiplayer Versus match in Super Mario Maker 2.', 'once', 'smm2_versus_wins', 1, NULL, 10, NULL, 3321, true, true),
 ('smm2-versus-win-25', 'Versus Champion: 25', 'Win 25 Multiplayer Versus matches in Super Mario Maker 2.', 'series', 'smm2_versus_wins', 25, 'smm2-versus-win-1', 30, 'badge-smm2-versus-champ', 3322, true, true),
 ('smm2-coop-clear-1', 'Team Clear', 'Clear a course in Multiplayer Co-op in Super Mario Maker 2.', 'once', 'smm2_coop_clears', 1, NULL, 5, NULL, 3323, true, true),
 ('smm2-coop-clear-25', 'Co-op Partner: 25', 'Clear 25 courses in Multiplayer Co-op in Super Mario Maker 2.', 'series', 'smm2_coop_clears', 25, 'smm2-coop-clear-1', 20, NULL, 3324, true, true),
 ('smm2-world-publish-1', 'Super World Architect', 'Publish your own Super World in Super Mario Maker 2.', 'once', 'smm2_super_worlds_published', 1, NULL, 15, 'badge-smm2-world-architect', 3325, true, true),
 ('smm2-world-clear-1', 'World Traveler', 'Clear a Super World made by another player in Super Mario Maker 2.', 'once', 'smm2_super_worlds_cleared', 1, NULL, 15, NULL, 3326, true, true),
 ('smm2-world-clear-5', 'Super World Conqueror: 5', 'Clear 5 Super Worlds in Super Mario Maker 2.', 'series', 'smm2_super_worlds_cleared', 5, 'smm2-world-clear-1', 30, 'badge-smm2-world-conqueror', 3327, true, true),
 ('smm2-comments-5', 'Course Commenter: 5', 'Leave 5 comments on courses in Super Mario Maker 2.', 'series', 'smm2_comments_posted', 5, NULL, 10, NULL, 3328, true, true),
 ('smm2-ninji-clear-1', 'Ninji Runner', 'Clear a Ninji Speedrun course in Super Mario Maker 2.', 'once', 'smm2_ninji_clears', 1, NULL, 15, NULL, 3329, true, true)
ON CONFLICT (id) DO NOTHING;
