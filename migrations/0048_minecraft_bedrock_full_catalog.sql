-- Expand Minecraft Bedrock (Switch v1.26.71+) Rewards catalog to all 7 deliverable
-- Bedrock content types (47 in-game cosmetics/packs total), add 4 mission-linked
-- Minecraft profile badges + 2 profile titles, and gate all seasonal items to
-- recurring annual UTC MM-DD windows (openpak/prds#625).

-- 41 new original OpenPak in-game Bedrock cosmetics & packs (6 starter items live in 0041 -> 47 total).
INSERT INTO items (id, kind, name, description, price, platforms, license, state) VALUES
 -- Capes (7 new -> 12 total)
 ('minecraft-openpak-cape-cherry', 'game_cosmetic', 'Cherry Blossom Cape', 'Soft sakura petal weave bordered with warm cherrywood trim.', 75, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-cape-deepdark', 'game_cosmetic', 'Deep Dark Echo Cape', 'Dark sculk slate cloak lit with glowing cyan echo veins.', 125, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-cape-netherite', 'game_cosmetic', 'Netherite Forge Cape', 'Forged dark basalt mantle inlaid with molten ember runes.', 150, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-cape-endstar', 'game_cosmetic', 'End Starlight Cape', 'Void indigo starfield mantle with a luminous chorus crest.', 175, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-cape-frost', 'game_cosmetic', 'Winter Frost Cape', 'Glacier ice-blue mantle crowned with a crisp crystal emblem.', 75, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-cape-solstice', 'game_cosmetic', 'Summer Solstice Cape', 'Sunlit coral-and-gold summer solstice mantle celebrating long Overworld days.', 75, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-cape-autumn', 'game_cosmetic', 'Harvest Maple Cape', 'Warm russet harvest cloak woven with a golden autumn maple crest.', 75, ARRAY['switch'], 'openpak-original', 'active'),
 -- Skin Packs (5 new -> 6 total, 24 skins)
 ('minecraft-openpak-skinpack-builders', 'game_cosmetic', 'OpenPak Master Builders Pack', 'Four original builder skins: Architect, Stone Mason, Timber Wright, and Blueprint Engineer.', 125, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-skinpack-nether', 'game_cosmetic', 'Nether Raiders Skin Pack', 'Four Nether-forged explorer skins: Ember Knight, Basalt Scout, Quartz Alchemist, and Crimson Strider.', 150, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-skinpack-deepdark', 'game_cosmetic', 'Deep Dark Divers Skin Pack', 'Four cavern explorer skins: Sculk Seeker, Lantern Delver, Amethyst Keeper, and Echo Ranger.', 175, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-skinpack-cozy', 'game_cosmetic', 'Cozy Crafters Skin Pack', 'Four peaceful village skins: Hearth Baker, Orchard Gardener, Meadow Beekeeper, and Pier Angler.', 100, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-skinpack-retro', 'game_cosmetic', 'Retro Pixel Heroes Pack', 'Four arcade-inspired skins: 8-Bit Paladin, Synth Mage, Neon Ranger, and Starlight Pilot.', 150, ARRAY['switch'], 'openpak-original', 'active'),
 -- Character Creator Persona Pieces (12 items across 8 slots)
 ('minecraft-openpak-head-crown', 'game_cosmetic', 'OpenPak Golden Crown', 'Gilded voxel crown set with teal and emerald gems for the Character Creator.', 125, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-head-explorer-hat', 'game_cosmetic', 'Explorer''s Sun Hat', 'Wide-brimmed canvas expedition hat with a woven compass band.', 60, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-hood-aurora', 'game_cosmetic', 'Aurora Voyager Hood', 'Deep-navy traveler''s hood trimmed with shimmering northern-lights threading.', 80, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-face-redstone-goggles', 'game_cosmetic', 'Redstone Engineer Goggles', 'Brass tinkerer''s goggles fitted with glowing redstone lenses.', 75, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-face-night-visor', 'game_cosmetic', 'Cyan Echo Visor', 'Sleek dark-slate optical visor with luminous cyan deep-cavern telemetry glow.', 90, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-back-adventure-pack', 'game_cosmetic', 'Expedition Backpack', 'Sturdy leather-and-canvas backpack packed with rolled maps and a lantern.', 100, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-back-crystal-wings', 'game_cosmetic', 'Amethyst Crystal Wings', 'Crystalline amethyst back wings that shimmer in faceted purple-cyan light.', 175, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-top-harbor-jacket', 'game_cosmetic', 'OpenPak Harbor Jacket', 'Teal maritime windbreaker featuring the OpenPak golden compass crest.', 65, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-outerwear-nether-cloak', 'game_cosmetic', 'Ember Forge Coat', 'Heavy charcoal forge coat stitched with glowing golden-orange hearth trim.', 110, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-bottom-crafter-pants', 'game_cosmetic', 'Utility Crafter Cargo', 'Reinforced olive work trousers complete with tool belt and knee guards.', 50, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-feet-frost-boots', 'game_cosmetic', 'Glacier Strider Boots', 'Fur-lined winter expedition boots plated with frost-blue ice steel.', 60, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-hand-gauntlets', 'game_cosmetic', 'Gilded Builder Gauntlets', 'Armored slate crafting gauntlets accented with polished gold knuckles.', 75, ARRAY['switch'], 'openpak-original', 'active'),
 -- Custom Emotes (5 items)
 ('minecraft-openpak-emote-victory', 'game_cosmetic', 'Victory Jump Emote', 'Celebratory double-jump fist pump for finishing a tough build or boss fight.', 60, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-emote-salute', 'game_cosmetic', 'Pickaxe Salute Emote', 'Crisp explorer''s salute to greet fellow players entering your world.', 50, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-emote-campfire', 'game_cosmetic', 'Campfire Rest Emote', 'Take a seat and warm your hands by the fire with your co-op squad.', 75, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-emote-spin', 'game_cosmetic', 'Star Spin Emote', 'Full 360-degree twirl and wave to show off your cape in style.', 80, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-emote-applause', 'game_cosmetic', 'Standing Ovation Emote', 'Rhythmic applause emote to cheer on your friends'' builds.', 50, ARRAY['switch'], 'openpak-original', 'active'),
 -- Resource / Texture Packs (.mcpack, 5 items)
 ('minecraft-openpak-pack-clean-ui', 'game_cosmetic', 'OpenPak Clean Dark UI Pack', 'Original dark-slate HUD, hotbar, and clean crosshair resource pack.', 80, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-pack-lowfire', 'game_cosmetic', 'Low-Fire Arena Pack', 'Streamlined low-profile fire overlay and crisp sightlines for Nether and PvP runs.', 70, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-pack-cozy-autumn', 'game_cosmetic', 'Cozy Autumn Foliage Pack', 'Warm maple-red, amber, and golden-ochre biome foliage palette for your worlds.', 100, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-pack-winter-frost', 'game_cosmetic', 'Winter Frost Overworld Pack', 'Frosted conifer foliage, crisp glacier grass tones, and snowy sky highlights.', 100, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-pack-spring-bloom', 'game_cosmetic', 'Spring Blossom Foliage Pack', 'Fresh sakura pink and meadow-emerald spring foliage colormap for your worlds.', 100, ARRAY['switch'], 'openpak-original', 'active'),
 -- Playable World Templates (.mctemplate, 4 items)
 ('minecraft-openpak-world-skyblock', 'game_cosmetic', 'OpenPak Skyblock Island', 'Playable survival challenge world template pre-configured for solo or co-op Skyblock.', 125, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-world-parkour', 'game_cosmetic', 'Skyline Parkour Gauntlet', 'Multiplayer adventure-mode parkour world template tuned for friendly races.', 100, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-world-redstone', 'game_cosmetic', 'Redstone Engineer''s Lab', 'Always-day creative flatworld laboratory ready for contraptions and testing.', 90, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-world-harbor', 'game_cosmetic', 'OpenPak Harbor Village', 'Curated coastal archipelago survival seed ideal for building a shared friend town.', 150, ARRAY['switch'], 'openpak-original', 'active'),
 -- Behavior Packs / Add-Ons (.mcaddon, 3 items)
 ('minecraft-openpak-addon-recipes', 'game_cosmetic', 'Builder''s QoL Recipes Add-On', 'Adds balanced crafting recipes for saddles, name tags, glow ink, and reversible stone slabs.', 75, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-addon-campfire-heal', 'game_cosmetic', 'Cozy Campfire Rest Add-On', 'Adds hearth helper functions to grant gentle regeneration and clear rain around camp.', 90, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-addon-fireworks', 'game_cosmetic', 'Festival Fireworks Kit Add-On', 'Adds celebration firework launch functions and bulk paper-rocket recipes for events.', 80, ARRAY['switch'], 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO game_items (item_id, game_id, game_ref, game_slot, rarity, origin, deliverable, verified_at, catalog_rev) VALUES
 ('minecraft-openpak-cape-cherry', 'minecraft', 'openpak-cape-cherry', 'persona_capes', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-cape-deepdark', 'minecraft', 'openpak-cape-deepdark', 'persona_capes', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-cape-netherite', 'minecraft', 'openpak-cape-netherite', 'persona_capes', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-cape-endstar', 'minecraft', 'openpak-cape-endstar', 'persona_capes', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-cape-frost', 'minecraft', 'openpak-cape-frost', 'persona_capes', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-cape-solstice', 'minecraft', 'openpak-cape-solstice', 'persona_capes', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-cape-autumn', 'minecraft', 'openpak-cape-autumn', 'persona_capes', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-skinpack-builders', 'minecraft', 'openpak-skinpack-builders', 'skin_pack', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-skinpack-nether', 'minecraft', 'openpak-skinpack-nether', 'skin_pack', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-skinpack-deepdark', 'minecraft', 'openpak-skinpack-deepdark', 'skin_pack', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-skinpack-cozy', 'minecraft', 'openpak-skinpack-cozy', 'skin_pack', 'common', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-skinpack-retro', 'minecraft', 'openpak-skinpack-retro', 'skin_pack', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-head-crown', 'minecraft', 'openpak-head-crown', 'persona_head', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-head-explorer-hat', 'minecraft', 'openpak-head-explorer-hat', 'persona_head', 'common', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-hood-aurora', 'minecraft', 'openpak-hood-aurora', 'persona_hood', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-face-redstone-goggles', 'minecraft', 'openpak-face-redstone-goggles', 'persona_face_accessory', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-face-night-visor', 'minecraft', 'openpak-face-night-visor', 'persona_face_accessory', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-back-adventure-pack', 'minecraft', 'openpak-back-adventure-pack', 'persona_back', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-back-crystal-wings', 'minecraft', 'openpak-back-crystal-wings', 'persona_back', 'legendary', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-top-harbor-jacket', 'minecraft', 'openpak-top-harbor-jacket', 'persona_top', 'common', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-outerwear-nether-cloak', 'minecraft', 'openpak-outerwear-nether-cloak', 'persona_outerwear', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-bottom-crafter-pants', 'minecraft', 'openpak-bottom-crafter-pants', 'persona_bottom', 'common', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-feet-frost-boots', 'minecraft', 'openpak-feet-frost-boots', 'persona_feet', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-hand-gauntlets', 'minecraft', 'openpak-hand-gauntlets', 'persona_hand', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-emote-victory', 'minecraft', 'openpak-emote-victory', 'persona_emote', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-emote-salute', 'minecraft', 'openpak-emote-salute', 'persona_emote', 'common', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-emote-campfire', 'minecraft', 'openpak-emote-campfire', 'persona_emote', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-emote-spin', 'minecraft', 'openpak-emote-spin', 'persona_emote', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-emote-applause', 'minecraft', 'openpak-emote-applause', 'persona_emote', 'common', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-pack-clean-ui', 'minecraft', 'openpak-pack-clean-ui', 'resource_pack', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-pack-lowfire', 'minecraft', 'openpak-pack-lowfire', 'resource_pack', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-pack-cozy-autumn', 'minecraft', 'openpak-pack-cozy-autumn', 'resource_pack', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-pack-winter-frost', 'minecraft', 'openpak-pack-winter-frost', 'resource_pack', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-pack-spring-bloom', 'minecraft', 'openpak-pack-spring-bloom', 'resource_pack', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-world-skyblock', 'minecraft', 'openpak-world-skyblock', 'world_template', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-world-parkour', 'minecraft', 'openpak-world-parkour', 'world_template', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-world-redstone', 'minecraft', 'openpak-world-redstone', 'world_template', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-world-harbor', 'minecraft', 'openpak-world-harbor', 'world_template', 'legendary', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-addon-recipes', 'minecraft', 'openpak-addon-recipes', 'addon', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-addon-campfire-heal', 'minecraft', 'openpak-addon-campfire-heal', 'addon', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full'),
 ('minecraft-openpak-addon-fireworks', 'minecraft', 'openpak-addon-fireworks', 'addon', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71-full')
ON CONFLICT (item_id) DO NOTHING;

-- Recurring annual seasonal windows (UTC MM-DD): seasonal items only appear during their right season.
-- Winter (Dec 1 – Feb 28)
UPDATE items SET season_start = '12-01', season_end = '02-28'
 WHERE id IN (
    'minecraft-openpak-cape-frost',
    'minecraft-openpak-feet-frost-boots',
    'minecraft-openpak-pack-winter-frost'
 );

-- Spring (Mar 1 – May 31)
UPDATE items SET season_start = '03-01', season_end = '05-31'
 WHERE id IN (
    'minecraft-openpak-cape-cherry',
    'minecraft-openpak-pack-spring-bloom'
 );

-- Summer (Jun 1 – Aug 31)
UPDATE items SET season_start = '06-01', season_end = '08-31'
 WHERE id IN (
    'minecraft-openpak-cape-solstice',
    'minecraft-openpak-head-explorer-hat',
    'minecraft-openpak-addon-fireworks'
 );

-- Autumn (Sep 1 – Nov 30)
UPDATE items SET season_start = '09-01', season_end = '11-30'
 WHERE id IN (
    'minecraft-openpak-cape-autumn',
    'minecraft-openpak-pack-cozy-autumn'
 );

-- OpenPak Profile Badges (mission-earned) and Profile Titles (shop-redeemable) for Minecraft.
INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state) VALUES
 ('badge-minecraft-world-host', 'badge', 'Master World Host', 'Hosted 10 online worlds with other players in Minecraft.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-minecraft-crafting-party', 'badge', 'Full Crafting Party', 'Played an online Minecraft world with 4 or more players.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-minecraft-photographer', 'badge', 'Block Photographer', 'Saved 5 in-game screenshots to your Minecraft gallery.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('badge-minecraft-veteran', 'badge', 'Overworld Veteran', 'Played 25 online sessions in Minecraft.', NULL, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-minecraft-architect', 'title', 'Overworld Architect', 'Minecraft-themed profile title for OpenPak.', 80, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-minecraft-explorer', 'title', 'Deep Dark Explorer', 'Minecraft-themed profile title for OpenPak.', 120, ARRAY['web', 'app'], 1, 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

-- Link the 4 milestone badges to their Minecraft auto-claim missions.
UPDATE missions SET reward_item = 'badge-minecraft-world-host'     WHERE id = 'minecraft-host-10'    AND reward_item IS NULL;
UPDATE missions SET reward_item = 'badge-minecraft-crafting-party' WHERE id = 'minecraft-4p-world'   AND reward_item IS NULL;
UPDATE missions SET reward_item = 'badge-minecraft-photographer'   WHERE id = 'minecraft-gallery-5'  AND reward_item IS NULL;
UPDATE missions SET reward_item = 'badge-minecraft-veteran'        WHERE id = 'minecraft-coop-25'    AND reward_item IS NULL;
