-- Hello Kitty Island Adventure (Switch v3.1.8) Rewards metrics, missions, and in-game cosmetic items.
-- Follows 0041_minecraft_bedrock_rewards.sql (sort 3220..3227), using sort 3230..3235.
-- Note: game_sessions.hello-kitty-island-adventure and first-session-hello-kitty-island-adventure
-- already exist from migrations 0009_vendor_sessions.sql and 0027_wave2a_first_session_badges.sql
-- (and cozy_collector includes game_sessions.hello-kitty-island-adventure from 0031).
--
-- Game items use kind='game_cosmetic', license='game-native', game_id='hello-kitty-island-adventure',
-- and game_ref equal to the exact verified integer ItemId from Switch v3.1.8 InventoryItemDefinitionAsset
-- (all base-game, DevInboxGiftable, RequiresUniqueData=0). Players claim them in-game using a one-time
-- S1 Support Code generated from their OpenPak Rewards collection.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('hkia_sessions_hosted', 'hkia_sessions_hosted', 'Hello Kitty Island Adventure online island visits hosted', 'distinct', 10, 1, false, 0),
 ('hkia_sessions_visited', 'hkia_sessions_visited', 'Hello Kitty Island Adventure friend islands visited online', 'distinct', 10, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('hkia-coop-5', 'Island Friends: 5', 'Play 5 online multiplayer sessions in Hello Kitty Island Adventure.', 'series', 'game_sessions.hello-kitty-island-adventure', 5, 'first-session-hello-kitty-island-adventure', 10, 3230, true, true),
 ('hkia-coop-25', 'Island Besties: 25', 'Play 25 online multiplayer sessions in Hello Kitty Island Adventure.', 'series', 'game_sessions.hello-kitty-island-adventure', 25, 'hkia-coop-5', 25, 3231, true, true),
 ('hkia-host-first', 'Island Host', 'Host an online island visit with another player in Hello Kitty Island Adventure.', 'once', 'hkia_sessions_hosted', 1, NULL, 10, 3232, true, true),
 ('hkia-host-10', 'Island Ambassador: 10', 'Host 10 online island visits with other players in Hello Kitty Island Adventure.', 'series', 'hkia_sessions_hosted', 10, 'hkia-host-first', 25, 3233, true, true),
 ('hkia-visit-first', 'Island Visitor', 'Visit another player''s island online in Hello Kitty Island Adventure.', 'once', 'hkia_sessions_visited', 1, NULL, 10, 3234, true, true),
 ('hkia-visit-10', 'Frequent Traveler: 10', 'Visit other players'' islands 10 times online in Hello Kitty Island Adventure.', 'series', 'hkia_sessions_visited', 10, 'hkia-visit-first', 25, 3235, true, true)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, license, state) VALUES
 ('hkia-furn-hellokitty-bed', 'game_cosmetic', 'Hello Kitty Bed', 'A cozy Hello Kitty cabin bed. Get a code from My items and enter it in Settings -> Support in-game.', 60, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-furn-hellokitty-sofa', 'game_cosmetic', 'Hello Kitty Sofa', 'A classic Hello Kitty cabin sofa. Get a code from My items and enter it in Settings -> Support in-game.', 60, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-furn-kuromi-couch', 'game_cosmetic', 'Kuromi Couch', 'A mischievous Kuromi cabin couch. Get a code from My items and enter it in Settings -> Support in-game.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-furn-cinnamoroll-sofa', 'game_cosmetic', 'Cinnamoroll Sofa', 'A cloud-soft Cinnamoroll cabin sofa. Get a code from My items and enter it in Settings -> Support in-game.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-furn-dreamy-bed', 'game_cosmetic', 'Dreamy Bed', 'A pastel starry Dreamy cabin bed. Get a code from My items and enter it in Settings -> Support in-game.', 75, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-furn-friendship-bed', 'game_cosmetic', 'Friendship Festival Bed', 'A celebratory Friendship Festival cabin bed. Get a code from My items and enter it in Settings -> Support in-game.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-decor-kuromi-stuffie', 'game_cosmetic', 'Kuromi Plush', 'A cuddly Kuromi plushie for your cabin. Get a code from My items and enter it in Settings -> Support in-game.', 50, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-decor-mymelody-stuffie', 'game_cosmetic', 'My Melody Plush', 'A sweet My Melody plushie for your cabin. Get a code from My items and enter it in Settings -> Support in-game.', 50, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-decor-cinnamoroll-stuffie', 'game_cosmetic', 'Cinnamoroll Plush', 'A fluffy Cinnamoroll plushie for your cabin. Get a code from My items and enter it in Settings -> Support in-game.', 50, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-decor-friendship-wallpaper', 'game_cosmetic', 'Friendship Festival Wallpaper', 'Festive cabin wallpaper celebrating Friendship Festival. Get a code from My items and enter it in Settings -> Support in-game.', 40, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-outfit-kawaii-wings-pink', 'game_cosmetic', 'Kawaii Wings (Cool Pink)', 'Pastel pink wearable wings for your island avatar. Get a code from My items and enter it in Settings -> Support in-game.', 80, ARRAY['switch'], 'game-native', 'active'),
 ('hkia-outfit-kuromi-hoodie', 'game_cosmetic', 'Kuromi Zip Hoodie', 'A stylish Kuromi zip-up hoodie for your island avatar. Get a code from My items and enter it in Settings -> Support in-game.', 120, ARRAY['switch'], 'game-native', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO game_items (item_id, game_id, game_ref, game_slot, rarity, origin, deliverable, verified_at, catalog_rev) VALUES
 ('hkia-furn-hellokitty-bed', 'hello-kitty-island-adventure', '770131189', 'furniture', 'rare', 'earned', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-furn-hellokitty-sofa', 'hello-kitty-island-adventure', '1240696914', 'furniture', 'rare', 'earned', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-furn-kuromi-couch', 'hello-kitty-island-adventure', '388108901', 'furniture', 'epic', 'earned', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-furn-cinnamoroll-sofa', 'hello-kitty-island-adventure', '1537234087', 'furniture', 'epic', 'earned', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-furn-dreamy-bed', 'hello-kitty-island-adventure', '242746608', 'furniture', 'rare', 'earned', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-furn-friendship-bed', 'hello-kitty-island-adventure', '422426410', 'furniture', 'epic', 'event', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-decor-kuromi-stuffie', 'hello-kitty-island-adventure', '1331459949', 'decor', 'rare', 'earned', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-decor-mymelody-stuffie', 'hello-kitty-island-adventure', '1497343570', 'decor', 'rare', 'earned', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-decor-cinnamoroll-stuffie', 'hello-kitty-island-adventure', '1604611976', 'decor', 'rare', 'earned', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-decor-friendship-wallpaper', 'hello-kitty-island-adventure', '1987453440', 'decor', 'rare', 'event', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-outfit-kawaii-wings-pink', 'hello-kitty-island-adventure', '1136544279', 'outfit', 'rare', 'earned', true, now(), 'hkia-switch-v3.1.8'),
 ('hkia-outfit-kuromi-hoodie', 'hello-kitty-island-adventure', '1777562638', 'outfit', 'epic', 'earned', true, now(), 'hkia-switch-v3.1.8')
ON CONFLICT (item_id) DO NOTHING;
