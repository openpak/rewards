-- Super Mario Bros. 35 (Switch v1.0.2, 0100277011F1A000) OpenPak Rewards
-- metrics, missions, profile badges, and profile titles (openpak/prds#671).
-- Follows 0052_super_mario_maker_2_rewards.sql (sort 3310..3329), using sort 3330..3337.
-- Note: game_sessions.super-mario-bros-35, royale-first-smb35 (badge-first-royale-smb35),
-- and leaderboard_new_best.super-mario-bros-35 already exist from earlier migrations.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('smb35_matches_completed', 'smb35_matches_completed', 'Super Mario Bros. 35 online battles completed', 'distinct', 60, 1, false, 0),
 ('smb35_wins', 'smb35_wins', 'Super Mario Bros. 35 online battle wins', 'distinct', 40, 1, false, 0),
 ('smb35_top5_finishes', 'smb35_top5_finishes', 'Super Mario Bros. 35 top 5 finishes', 'distinct', 50, 1, false, 0),
 ('smb35_special_battles_played', 'smb35_special_battles_played', 'Super Mario Bros. 35 Special Battles joined', 'distinct', 20, 1, false, 0),
 ('smb35_coin_haul_1000', 'smb35_coin_haul_1000', 'Super Mario Bros. 35 matches with 1,000+ coins', 'distinct', 40, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state) VALUES
 ('badge-smb35-winner', 'badge', 'Flagpole Victor', 'Won an online battle in Super Mario Bros. 35.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-smb35-champion', 'badge', '35-Player Champion', 'Won 10 online battles in Super Mario Bros. 35.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-smb35-special-contender', 'badge', 'Special Battle Contender', 'Joined a Special Battle in Super Mario Bros. 35.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-smb35-coin-tycoon', 'badge', 'Coin Vault Master', 'Earned 1,000 or more coins in a single Super Mario Bros. 35 battle.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-smb35-survivor', 'title', 'Last of 35', 'Super Mario Bros. 35 profile title for OpenPak.', 80, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-smb35-speedrunner', 'title', 'Flagpole Runner', 'Super Mario Bros. 35 profile title for OpenPak.', 100, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-smb35-coin-hunter', 'title', 'Coin Vault Legend', 'Super Mario Bros. 35 profile title for OpenPak.', 140, ARRAY['web', 'app'], 1, 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, reward_item, sort, active, auto_claim) VALUES
 ('smb35-matches-5', '35-Player Contender: 5', 'Finish 5 online battles in Super Mario Bros. 35.', 'series', 'smb35_matches_completed', 5, 'royale-first-smb35', 10, NULL, 3330, true, true),
 ('smb35-matches-25', '35-Player Veteran: 25', 'Finish 25 online battles in Super Mario Bros. 35.', 'series', 'smb35_matches_completed', 25, 'smb35-matches-5', 25, NULL, 3331, true, true),
 ('smb35-top5-5', 'Final Five: 5', 'Finish in the top 5 in 5 online battles in Super Mario Bros. 35.', 'series', 'smb35_top5_finishes', 5, NULL, 15, NULL, 3332, true, true),
 ('smb35-first-win', 'Flagpole Victor', 'Win an online battle in Super Mario Bros. 35.', 'once', 'smb35_wins', 1, NULL, 15, 'badge-smb35-winner', 3333, true, true),
 ('smb35-wins-10', '35-Player Champion: 10', 'Win 10 online battles in Super Mario Bros. 35.', 'series', 'smb35_wins', 10, 'smb35-first-win', 40, 'badge-smb35-champion', 3334, true, true),
 ('smb35-special-first', 'Special Battle Debut', 'Join a Special Battle in Super Mario Bros. 35.', 'once', 'smb35_special_battles_played', 1, NULL, 10, 'badge-smb35-special-contender', 3335, true, true),
 ('smb35-special-5', 'Special Battle Regular: 5', 'Join 5 different Special Battles in Super Mario Bros. 35.', 'series', 'smb35_special_battles_played', 5, 'smb35-special-first', 25, NULL, 3336, true, true),
 ('smb35-coin-haul-1000', 'Coin Vault Master', 'Earn 1,000 or more coins in a single Super Mario Bros. 35 battle.', 'once', 'smb35_coin_haul_1000', 1, NULL, 20, 'badge-smb35-coin-tycoon', 3337, true, true)
ON CONFLICT (id) DO NOTHING;
