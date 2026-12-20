-- Minecraft Legends (Switch v1.18.19068.0, 01007C6012CC8000) OpenPak Rewards
-- metrics, missions, profile badge, and profile titles (openpak/prds#648).
-- Follows 0045_minecraft_dungeons_rewards.sql (sort 3260..3270), using sort 3280..3282.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('game_sessions.minecraft-legends', 'game_sessions', 'Minecraft Legends online sessions', 'distinct', 40, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state) VALUES
 ('badge-minecraft-legends-champion', 'badge', 'Overworld Banner Bearer', 'Played 25 online sessions in Minecraft Legends.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-minecraft-legends-hero', 'title', 'Banner Hero', 'Minecraft Legends profile title for OpenPak.', 80, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-minecraft-legends-strategist', 'title', 'Piglin Vanquisher', 'Minecraft Legends profile title for OpenPak.', 120, ARRAY['web', 'app'], 1, 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, reward_item, sort, active, auto_claim) VALUES
 ('first-session-minecraft-legends', 'First online session: Minecraft Legends', 'Sign in and play Minecraft Legends online on OpenPak.', 'once', 'game_sessions.minecraft-legends', 1, NULL, 5, NULL, 3280, true, true),
 ('minecraft-legends-sessions-5', 'Overworld Vanguard: 5', 'Play 5 online sessions in Minecraft Legends.', 'series', 'game_sessions.minecraft-legends', 5, 'first-session-minecraft-legends', 10, NULL, 3281, true, true),
 ('minecraft-legends-sessions-25', 'Overworld Banner Bearer: 25', 'Play 25 online sessions in Minecraft Legends.', 'series', 'game_sessions.minecraft-legends', 25, 'minecraft-legends-sessions-5', 25, 'badge-minecraft-legends-champion', 3282, true, true)
ON CONFLICT (id) DO NOTHING;
