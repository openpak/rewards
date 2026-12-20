-- Minecraft Dungeons II (Switch v1.2.2.0) Rewards metrics, missions, and in-game cosmetic items (openpak/prds#632).
-- Follows 0042_hello_kitty_island_adventure_rewards.sql (sort 3230..3235), using sort 3240..3250.
--
-- Game items use kind='game_cosmetic', license='game-native', game_id='minecraft-dungeons-2',
-- and game_ref equal to the exact verified GameplayTag from Switch v1.2.2.0 data tables
-- (DT_ItemDefinitionCape.json, DT_R3ItemDefinitionCape.json, DT_ItemDefinitionPet.json,
-- DT_R3ItemDefinitionPet.json, DT_SkinDefinition.json, DT_R3SkinDefinition.json).
-- Owned items are delivered automatically to the player's in-game wardrobe via dungeonsd.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('game_sessions.minecraft-dungeons-2', 'game_sessions', 'Minecraft Dungeons II online sessions', 'distinct', 40, 1, false, 0),
 ('mcd2_characters_created', 'mcd2_characters_created', 'Minecraft Dungeons II online heroes created', 'distinct', 10, 1, false, 0),
 ('mcd2_characters_synced', 'mcd2_characters_synced', 'Minecraft Dungeons II hero saves synced to the cloud', 'distinct', 10, 1, false, 0),
 ('mcd2_parties_formed', 'mcd2_parties_formed', 'Minecraft Dungeons II online parties formed', 'distinct', 10, 1, false, 0),
 ('mcd2_coop_sessions', 'mcd2_coop_sessions', 'Minecraft Dungeons II online co-op parties joined', 'distinct', 10, 1, false, 0),
 ('mcd2_codes_claimed', 'mcd2_codes_claimed', 'Minecraft Dungeons II reward codes claimed in-game', 'distinct', 10, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('first-session-minecraft-dungeons-2', 'First online session: Minecraft Dungeons II', 'Sign in and play Minecraft Dungeons II online on OpenPak.', 'once', 'game_sessions.minecraft-dungeons-2', 1, NULL, 5, 3240, true, true),
 ('mcd2-sessions-5', 'Dungeon Adventurer: 5', 'Play 5 online sessions in Minecraft Dungeons II.', 'series', 'game_sessions.minecraft-dungeons-2', 5, 'first-session-minecraft-dungeons-2', 10, 3241, true, true),
 ('mcd2-sessions-25', 'Dungeon Legend: 25', 'Play 25 online sessions in Minecraft Dungeons II.', 'series', 'game_sessions.minecraft-dungeons-2', 25, 'mcd2-sessions-5', 25, 3242, true, true),
 ('mcd2-hero-first', 'New Hero', 'Create an online hero in Minecraft Dungeons II.', 'once', 'mcd2_characters_created', 1, NULL, 10, 3243, true, true),
 ('mcd2-hero-3', 'Hero Roster: 3', 'Create 3 online heroes in Minecraft Dungeons II.', 'series', 'mcd2_characters_created', 3, 'mcd2-hero-first', 20, 3244, true, true),
 ('mcd2-cloud-sync', 'Cloud Keeper', 'Sync a hero save to the cloud in Minecraft Dungeons II.', 'once', 'mcd2_characters_synced', 1, NULL, 10, 3245, true, true),
 ('mcd2-party-first', 'Party Starter', 'Create an online party in Minecraft Dungeons II.', 'once', 'mcd2_parties_formed', 1, NULL, 10, 3246, true, true),
 ('mcd2-party-5', 'Seasoned Party Leader: 5', 'Form 5 online parties in Minecraft Dungeons II.', 'series', 'mcd2_parties_formed', 5, 'mcd2-party-first', 20, 3247, true, true),
 ('mcd2-code-claim', 'Treasure Code', 'Claim a reward code in Minecraft Dungeons II.', 'once', 'mcd2_codes_claimed', 1, NULL, 10, 3248, true, true),
 ('mcd2-coop-first', 'Co-op Companion', 'Join another player''s online party in Minecraft Dungeons II.', 'once', 'mcd2_coop_sessions', 1, NULL, 10, 3249, true, true),
 ('mcd2-coop-5', 'Dungeon Fellowship: 5', 'Join 5 online co-op parties in Minecraft Dungeons II.', 'series', 'mcd2_coop_sessions', 5, 'mcd2-coop-first', 20, 3250, true, true)
ON CONFLICT (id) DO NOTHING;

-- 21 verified deliverable in-game cosmetics (9 Capes, 4 Pets, 8 Unlockable Hero Skins).
INSERT INTO items (id, kind, name, description, price, platforms, license, state) VALUES
 ('mcd2-cape-hero', 'game_cosmetic', 'Hero Cape', 'A trusty cape that shines brighter than ever in Minecraft Dungeons II. Appears in your wardrobe automatically.', 60, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-cape-soul', 'game_cosmetic', 'Soul Cape', 'A cape fit for heroes brave enough to face the Illager High Council in Minecraft Dungeons II. Appears in your wardrobe automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-cape-twisted', 'game_cosmetic', 'Twisted Cape', 'An intimidating cape woven with twisted energy in Minecraft Dungeons II. Appears in your wardrobe automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-cape-special', 'game_cosmetic', 'Special Cape', 'A rare ceremonial garment reserved for standout heroes in Minecraft Dungeons II. Appears in your wardrobe automatically.', 150, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-cape-corrupted-creeper', 'game_cosmetic', 'Corrupted Creeper Cape', 'Fearsome and fashionable creeper-crest cape in Minecraft Dungeons II. Appears in your wardrobe automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-cape-mojang', 'game_cosmetic', 'Mojang Cape', 'Crafted with passion and perseverance for Minecraft Dungeons II heroes. Appears in your wardrobe automatically.', 200, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-cape-slice-slayer', 'game_cosmetic', 'Slice Slayer Cape', 'A playful pizza-patterned cape evoking tastier times with friends in Minecraft Dungeons II. Appears in your wardrobe automatically.', 80, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-cape-nacreous', 'game_cosmetic', 'Nacreous Cape', 'A shimmering cape that flows like pearl over your shoulders in Minecraft Dungeons II. Appears in your wardrobe automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-cape-snow-golem', 'game_cosmetic', 'Snow Golem Cape', 'A frosty cape representing the classic snow construct in Minecraft Dungeons II. Appears in your wardrobe automatically.', 80, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-pet-blub', 'game_cosmetic', 'Blub Pet', 'A cheerful little blub companion eager to follow you everywhere in Minecraft Dungeons II. Appears in your wardrobe automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-pet-twisted-chicken', 'game_cosmetic', 'Twisted Chicken Pet', 'A soul-infused feathered anomaly that trots faithfully beside you in Minecraft Dungeons II. Appears in your wardrobe automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-pet-cheesy-cube', 'game_cosmetic', 'Cheesy Cube Pet', 'A savory slime sidekick for long days adventuring in Minecraft Dungeons II. Appears in your wardrobe automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-pet-baby-nuzzle', 'game_cosmetic', 'Baby Nuzzle Pet', 'An adorable companion that follows you across dimensions in Minecraft Dungeons II. Appears in your wardrobe automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-skin-fancy-valorie', 'game_cosmetic', 'Fancy Valorie Skin', 'Deluxe outfit for Valorie in Minecraft Dungeons II. Appears in your hero wardrobe automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-skin-fancy-kellen', 'game_cosmetic', 'Fancy Kellen Skin', 'Deluxe outfit for Kellen in Minecraft Dungeons II. Appears in your hero wardrobe automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-skin-fancy-flores', 'game_cosmetic', 'Fancy Flores Skin', 'Deluxe outfit for Flores in Minecraft Dungeons II. Appears in your hero wardrobe automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-skin-fancy-ren', 'game_cosmetic', 'Fancy Ren Skin', 'Deluxe outfit for Ren in Minecraft Dungeons II. Appears in your hero wardrobe automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-skin-adventure-steve', 'game_cosmetic', 'Adventure Steve Skin', 'Classic adventurer look for Steve in Minecraft Dungeons II. Appears in your hero wardrobe automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-skin-adventure-alex', 'game_cosmetic', 'Adventure Alex Skin', 'Classic adventurer look for Alex in Minecraft Dungeons II. Appears in your hero wardrobe automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-skin-pizza-cook', 'game_cosmetic', 'Pizza Cook Skin', 'A fun chef outfit for battling monsters on a full stomach in Minecraft Dungeons II. Appears in your hero wardrobe automatically.', 80, ARRAY['switch'], 'game-native', 'active'),
 ('mcd2-skin-pearl', 'game_cosmetic', 'Pearl Skin', 'Shimmering hero skin for Minecraft Dungeons II. Appears in your hero wardrobe automatically.', 120, ARRAY['switch'], 'game-native', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO game_items (item_id, game_id, game_ref, game_slot, rarity, origin, deliverable, verified_at, catalog_rev) VALUES
 ('mcd2-cape-hero', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Cape.Hero', 'cape', 'rare', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-cape-soul', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Cape.Soul', 'cape', 'epic', 'store', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-cape-twisted', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Cape.Twisted', 'cape', 'rare', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-cape-special', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Cape.Special', 'cape', 'epic', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-cape-corrupted-creeper', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Cape.CorruptedCreeper', 'cape', 'rare', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-cape-mojang', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Cape.Mojang', 'cape', 'legendary', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-cape-slice-slayer', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Cape.SliceSlayer', 'cape', 'rare', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-cape-nacreous', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Cape.Nacreous', 'cape', 'epic', 'store', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-cape-snow-golem', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Cape.SnowGolem', 'cape', 'rare', 'event', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-pet-blub', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Pet.Blub', 'pet', 'epic', 'store', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-pet-twisted-chicken', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Pet.TwistedChicken', 'pet', 'rare', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-pet-cheesy-cube', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Pet.SlimeSupreme', 'pet', 'rare', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-pet-baby-nuzzle', 'minecraft-dungeons-2', 'SW.Item.Cosmetic.Pet.BabyNuzzle', 'pet', 'epic', 'store', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-skin-fancy-valorie', 'minecraft-dungeons-2', 'SW.Skin.ValorieDeluxe', 'skin', 'epic', 'store', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-skin-fancy-kellen', 'minecraft-dungeons-2', 'SW.Skin.TankDeluxe', 'skin', 'epic', 'store', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-skin-fancy-flores', 'minecraft-dungeons-2', 'SW.Skin.HealerDeluxe', 'skin', 'epic', 'store', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-skin-fancy-ren', 'minecraft-dungeons-2', 'SW.Skin.RangerDeluxe', 'skin', 'epic', 'store', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-skin-adventure-steve', 'minecraft-dungeons-2', 'SW.Skin.StevePreorder', 'skin', 'rare', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-skin-adventure-alex', 'minecraft-dungeons-2', 'SW.Skin.AlexPreorder', 'skin', 'rare', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-skin-pizza-cook', 'minecraft-dungeons-2', 'SW.Skin.PizzaChef', 'skin', 'rare', 'promo', true, now(), 'mcd2-switch-v1.2.2.0'),
 ('mcd2-skin-pearl', 'minecraft-dungeons-2', 'SW.Skin.Pearl', 'skin', 'epic', 'store', true, now(), 'mcd2-switch-v1.2.2.0')
ON CONFLICT (item_id) DO NOTHING;

-- Winter seasonal window for Snow Golem Cape (matches 0043_seasonal_windows.sql).
UPDATE items SET season_start = '12-01', season_end = '01-05'
 WHERE id = 'mcd2-cape-snow-golem';
