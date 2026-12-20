-- Minecraft Dungeons (Switch v1.17.0.0) Rewards metrics, missions, and in-game cosmetic items (openpak/prds#638).
-- Chains session milestones from existing first-session-minecraft-dungeons (0026_wave1_first_session_badges.sql, sort 3016).
-- Follows 0044_minecraft_dungeons_2_rewards.sql (sort 3240..3250), using sort 3260..3270.
--
-- Game items use kind='game_cosmetic', license='game-native', game_id='minecraft-dungeons',
-- and game_ref equal to the exact verified game_dungeons_* cosmetic IDs from Switch v1.17.0.0.
-- Owned items are delivered automatically via dungeonsd GET /dungeons/rewards and claimable in-game.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('mcd1_trials_completed', 'mcd1_trials_completed', 'Minecraft Dungeons Daily Trials completed', 'distinct', 10, 1, false, 0),
 ('mcd1_coop_sessions', 'mcd1_coop_sessions', 'Minecraft Dungeons online co-op sessions connected', 'distinct', 20, 1, false, 0),
 ('mcd1_rewards_claimed', 'mcd1_rewards_claimed', 'Minecraft Dungeons Adventure Hub rewards claimed', 'distinct', 20, 1, false, 0),
 ('mcd1_adventure_points', 'mcd1_adventure_points', 'Minecraft Dungeons Adventure Points earned', 'sum', 20000, 5000, false, 0),
 ('mcd1_cloud_uploads', 'mcd1_cloud_uploads', 'Minecraft Dungeons hero saves uploaded to the cloud', 'distinct', 10, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('mcd1-sessions-5', 'Dungeon Explorer: 5', 'Play 5 online sessions in Minecraft Dungeons.', 'series', 'game_sessions.minecraft-dungeons', 5, 'first-session-minecraft-dungeons', 10, 3260, true, true),
 ('mcd1-sessions-25', 'Arch-Illager''s Rival: 25', 'Play 25 online sessions in Minecraft Dungeons.', 'series', 'game_sessions.minecraft-dungeons', 25, 'mcd1-sessions-5', 25, 3261, true, true),
 ('mcd1-trial-first', 'Daily Trial Challenger', 'Complete a Daily Trial in Minecraft Dungeons.', 'once', 'mcd1_trials_completed', 1, NULL, 10, 3262, true, true),
 ('mcd1-trial-5', 'Daily Trial Veteran: 5', 'Complete 5 Daily Trials in Minecraft Dungeons.', 'series', 'mcd1_trials_completed', 5, 'mcd1-trial-first', 20, 3263, true, true),
 ('mcd1-trial-15', 'Daily Trial Champion: 15', 'Complete 15 Daily Trials in Minecraft Dungeons.', 'series', 'mcd1_trials_completed', 15, 'mcd1-trial-5', 30, 3264, true, true),
 ('mcd1-coop-first', 'Campfire Ally', 'Connect to an online co-op session with another hero in Minecraft Dungeons.', 'once', 'mcd1_coop_sessions', 1, NULL, 10, 3265, true, true),
 ('mcd1-coop-5', 'Co-op Vanguard: 5', 'Connect to 5 online co-op sessions in Minecraft Dungeons.', 'series', 'mcd1_coop_sessions', 5, 'mcd1-coop-first', 20, 3266, true, true),
 ('mcd1-cloud-hero', 'Hero in the Cloud', 'Upload a hero save to the cloud in Minecraft Dungeons.', 'once', 'mcd1_cloud_uploads', 1, NULL, 10, 3267, true, true),
 ('mcd1-reward-claim', 'Adventure Hub Claim', 'Claim a cosmetic reward in Minecraft Dungeons.', 'once', 'mcd1_rewards_claimed', 1, NULL, 10, 3268, true, true),
 ('mcd1-ap-1000', 'Seasonal Adventurer: 1,000 AP', 'Earn 1,000 Adventure Points across Seasonal Adventures in Minecraft Dungeons.', 'once', 'mcd1_adventure_points', 1000, NULL, 10, 3269, true, true),
 ('mcd1-ap-5000', 'Seasonal Hero: 5,000 AP', 'Earn 5,000 Adventure Points across Seasonal Adventures in Minecraft Dungeons.', 'series', 'mcd1_adventure_points', 5000, 'mcd1-ap-1000', 25, 3270, true, true)
ON CONFLICT (id) DO NOTHING;

-- 61 verified deliverable in-game cosmetics (all 13 Capes, 18 Pets, 12 Hero Skins, 9 Emotes, 9 Flairs).
INSERT INTO items (id, kind, name, description, price, platforms, license, state) VALUES
 -- Special Anniversary & Spooky Fall Event Capes (4)
 ('mcd1-cape-anniversary-1', 'game_cosmetic', '1st Anniversary Cape', 'Commemorative first-anniversary cape for Minecraft Dungeons. Appears in your in-game rewards automatically.', 180, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-anniversary-2', 'game_cosmetic', '2nd Anniversary Cape', 'Commemorative second-anniversary cape for Minecraft Dungeons. Appears in your in-game rewards automatically.', 180, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-spooky-2', 'game_cosmetic', 'Spooky Fall Phantom Cape', 'Limited Halloween event cape from Spooky Fall in Minecraft Dungeons. Appears in your in-game rewards automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-spooky-3', 'game_cosmetic', 'Spooky Fall III Cape', 'Limited Halloween event cape from Spooky Fall III in Minecraft Dungeons. Appears in your in-game rewards automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 -- Seasonal Capes — Cloudy Climb, Luminous Night, Fauna Faire (9)
 ('mcd1-cape-s01-free-1', 'game_cosmetic', 'Cloudy Climb Cape', 'Seasonal cape from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 60, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-s01-prem-1', 'game_cosmetic', 'Cloudy Climb Prism Cape', 'Adventure Pass cape from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-s01-prem-2', 'game_cosmetic', 'Cloudy Climb Summit Cape', 'Adventure Pass cape from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-s02-free-1', 'game_cosmetic', 'Luminous Night Cape', 'Seasonal cape from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 60, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-s02-prem-1', 'game_cosmetic', 'Luminous Night Glow Cape', 'Adventure Pass cape from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-s02-prem-2', 'game_cosmetic', 'Luminous Night Starlight Cape', 'Adventure Pass cape from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-s03-free-1', 'game_cosmetic', 'Fauna Faire Cape', 'Seasonal cape from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 60, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-s03-prem-1', 'game_cosmetic', 'Fauna Faire Woodland Cape', 'Adventure Pass cape from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-cape-s03-prem-2', 'game_cosmetic', 'Fauna Faire Banner Cape', 'Adventure Pass cape from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 -- Special Event Pets (3)
 ('mcd1-pet-anniversary-2', 'game_cosmetic', '2nd Anniversary Moobloom Pet', 'Festive anniversary companion pet for Minecraft Dungeons. Appears in your in-game rewards automatically.', 180, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-spooky-2', 'game_cosmetic', 'Spooky Fall Companion Pet', 'Limited Halloween event pet from Spooky Fall in Minecraft Dungeons. Appears in your in-game rewards automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-spooky-3', 'game_cosmetic', 'Spooky Fall III Companion Pet', 'Limited Halloween event pet from Spooky Fall III in Minecraft Dungeons. Appears in your in-game rewards automatically.', 120, ARRAY['switch'], 'game-native', 'active'),
 -- Seasonal Pets (15)
 ('mcd1-pet-s01-prem-1', 'game_cosmetic', 'Cloudy Climb Companion I', 'Adventure Pass pet from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 90, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s01-prem-2', 'game_cosmetic', 'Cloudy Climb Companion II', 'Adventure Pass pet from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 90, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s01-prem-3', 'game_cosmetic', 'Cloudy Climb Companion III', 'Adventure Pass pet from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s01-prem-4', 'game_cosmetic', 'Cloudy Climb Companion IV', 'Adventure Pass pet from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s01-prem-5', 'game_cosmetic', 'Cloudy Climb Companion V', 'Adventure Pass pet from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 110, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s02-prem-1', 'game_cosmetic', 'Luminous Night Companion I', 'Adventure Pass pet from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 90, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s02-prem-2', 'game_cosmetic', 'Luminous Night Companion II', 'Adventure Pass pet from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 90, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s02-prem-3', 'game_cosmetic', 'Luminous Night Companion III', 'Adventure Pass pet from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s02-prem-4', 'game_cosmetic', 'Luminous Night Companion IV', 'Adventure Pass pet from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s02-prem-5', 'game_cosmetic', 'Luminous Night Companion V', 'Adventure Pass pet from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 110, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s03-prem-1', 'game_cosmetic', 'Fauna Faire Companion I', 'Adventure Pass pet from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 90, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s03-prem-2', 'game_cosmetic', 'Fauna Faire Companion II', 'Adventure Pass pet from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 90, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s03-prem-3', 'game_cosmetic', 'Fauna Faire Companion III', 'Adventure Pass pet from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s03-prem-4', 'game_cosmetic', 'Fauna Faire Companion IV', 'Adventure Pass pet from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-pet-s03-prem-5', 'game_cosmetic', 'Fauna Faire Companion V', 'Adventure Pass pet from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 110, ARRAY['switch'], 'game-native', 'active'),
 -- Seasonal Hero Skins (12)
 ('mcd1-skin-s01-prem-1', 'game_cosmetic', 'Cloudy Climb Hero I', 'Adventure Pass hero skin from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s01-prem-2', 'game_cosmetic', 'Cloudy Climb Hero II', 'Adventure Pass hero skin from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s01-prem-3', 'game_cosmetic', 'Cloudy Climb Hero III', 'Adventure Pass hero skin from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 110, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s01-prem-4', 'game_cosmetic', 'Cloudy Climb Hero IV', 'Adventure Pass hero skin from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 110, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s02-prem-1', 'game_cosmetic', 'Luminous Night Hero I', 'Adventure Pass hero skin from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s02-prem-2', 'game_cosmetic', 'Luminous Night Hero II', 'Adventure Pass hero skin from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s02-prem-3', 'game_cosmetic', 'Luminous Night Hero III', 'Adventure Pass hero skin from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 110, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s02-prem-4', 'game_cosmetic', 'Luminous Night Hero IV', 'Adventure Pass hero skin from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 110, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s03-prem-1', 'game_cosmetic', 'Fauna Faire Hero I', 'Adventure Pass hero skin from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s03-prem-2', 'game_cosmetic', 'Fauna Faire Hero II', 'Adventure Pass hero skin from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 100, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s03-prem-3', 'game_cosmetic', 'Fauna Faire Hero III', 'Adventure Pass hero skin from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 110, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-skin-s03-prem-4', 'game_cosmetic', 'Fauna Faire Hero IV', 'Adventure Pass hero skin from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 110, ARRAY['switch'], 'game-native', 'active'),
 -- Seasonal Emotes (9)
 ('mcd1-emote-s01-prem-1', 'game_cosmetic', 'Cloudy Climb Emote I', 'Adventure Pass emote from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-emote-s01-prem-2', 'game_cosmetic', 'Cloudy Climb Emote II', 'Adventure Pass emote from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-emote-s01-prem-3', 'game_cosmetic', 'Cloudy Climb Emote III', 'Adventure Pass emote from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 80, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-emote-s02-prem-1', 'game_cosmetic', 'Luminous Night Emote I', 'Adventure Pass emote from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-emote-s02-prem-2', 'game_cosmetic', 'Luminous Night Emote II', 'Adventure Pass emote from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-emote-s02-prem-3', 'game_cosmetic', 'Luminous Night Emote III', 'Adventure Pass emote from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 80, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-emote-s03-prem-1', 'game_cosmetic', 'Fauna Faire Emote I', 'Adventure Pass emote from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-emote-s03-prem-2', 'game_cosmetic', 'Fauna Faire Emote II', 'Adventure Pass emote from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-emote-s03-prem-3', 'game_cosmetic', 'Fauna Faire Emote III', 'Adventure Pass emote from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 80, ARRAY['switch'], 'game-native', 'active'),
 -- Seasonal Flairs (9)
 ('mcd1-flair-s01-heal-1', 'game_cosmetic', 'Cloudy Climb Healing Flair', 'Adventure Pass healing flair from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-flair-s01-lvl-1', 'game_cosmetic', 'Cloudy Climb Level-Up Flair', 'Adventure Pass level-up flair from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-flair-s01-respawn-1', 'game_cosmetic', 'Cloudy Climb Respawn Flair', 'Adventure Pass respawn flair from Cloudy Climb in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-flair-s02-heal-1', 'game_cosmetic', 'Luminous Night Healing Flair', 'Adventure Pass healing flair from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-flair-s02-lvl-1', 'game_cosmetic', 'Luminous Night Level-Up Flair', 'Adventure Pass level-up flair from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-flair-s02-respawn-1', 'game_cosmetic', 'Luminous Night Respawn Flair', 'Adventure Pass respawn flair from Luminous Night in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-flair-s03-heal-1', 'game_cosmetic', 'Fauna Faire Healing Flair', 'Adventure Pass healing flair from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-flair-s03-lvl-1', 'game_cosmetic', 'Fauna Faire Level-Up Flair', 'Adventure Pass level-up flair from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('mcd1-flair-s03-respawn-1', 'game_cosmetic', 'Fauna Faire Respawn Flair', 'Adventure Pass respawn flair from Fauna Faire in Minecraft Dungeons. Appears in your in-game rewards automatically.', 70, ARRAY['switch'], 'game-native', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO game_items (item_id, game_id, game_ref, game_slot, rarity, origin, deliverable, verified_at, catalog_rev) VALUES
 ('mcd1-cape-anniversary-1', 'minecraft-dungeons', 'game_dungeons_one_year_anniversary_cape', 'cape', 'legendary', 'event', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-anniversary-2', 'minecraft-dungeons', 'game_dungeons_anniversary2022_cape', 'cape', 'legendary', 'event', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-spooky-2', 'minecraft-dungeons', 'game_dungeons_spooky2_cape', 'cape', 'epic', 'event', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-spooky-3', 'minecraft-dungeons', 'game_dungeons_spooky3_cape', 'cape', 'epic', 'event', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-s01-free-1', 'minecraft-dungeons', 'game_dungeons_s01_free_cape_01', 'cape', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-s01-prem-1', 'minecraft-dungeons', 'game_dungeons_s01_premium_cape_01', 'cape', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-s01-prem-2', 'minecraft-dungeons', 'game_dungeons_s01_premium_cape_02', 'cape', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-s02-free-1', 'minecraft-dungeons', 'game_dungeons_s02_free_cape_01', 'cape', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-s02-prem-1', 'minecraft-dungeons', 'game_dungeons_s02_premium_cape_01', 'cape', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-s02-prem-2', 'minecraft-dungeons', 'game_dungeons_s02_premium_cape_02', 'cape', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-s03-free-1', 'minecraft-dungeons', 'game_dungeons_s03_free_cape_01', 'cape', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-s03-prem-1', 'minecraft-dungeons', 'game_dungeons_s03_premium_cape_01', 'cape', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-cape-s03-prem-2', 'minecraft-dungeons', 'game_dungeons_s03_premium_cape_02', 'cape', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-anniversary-2', 'minecraft-dungeons', 'game_dungeons_anniversary2022_pet', 'pet', 'legendary', 'event', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-spooky-2', 'minecraft-dungeons', 'game_dungeons_spooky2_pet1', 'pet', 'epic', 'event', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-spooky-3', 'minecraft-dungeons', 'game_dungeons_spooky3_pet', 'pet', 'epic', 'event', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s01-prem-1', 'minecraft-dungeons', 'game_dungeons_s01_premium_pet_01', 'pet', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s01-prem-2', 'minecraft-dungeons', 'game_dungeons_s01_premium_pet_02', 'pet', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s01-prem-3', 'minecraft-dungeons', 'game_dungeons_s01_premium_pet_03', 'pet', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s01-prem-4', 'minecraft-dungeons', 'game_dungeons_s01_premium_pet_04', 'pet', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s01-prem-5', 'minecraft-dungeons', 'game_dungeons_s01_premium_pet_05', 'pet', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s02-prem-1', 'minecraft-dungeons', 'game_dungeons_s02_premium_pet_01', 'pet', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s02-prem-2', 'minecraft-dungeons', 'game_dungeons_s02_premium_pet_02', 'pet', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s02-prem-3', 'minecraft-dungeons', 'game_dungeons_s02_premium_pet_03', 'pet', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s02-prem-4', 'minecraft-dungeons', 'game_dungeons_s02_premium_pet_04', 'pet', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s02-prem-5', 'minecraft-dungeons', 'game_dungeons_s02_premium_pet_05', 'pet', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s03-prem-1', 'minecraft-dungeons', 'game_dungeons_s03_premium_pet_01', 'pet', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s03-prem-2', 'minecraft-dungeons', 'game_dungeons_s03_premium_pet_02', 'pet', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s03-prem-3', 'minecraft-dungeons', 'game_dungeons_s03_premium_pet_03', 'pet', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s03-prem-4', 'minecraft-dungeons', 'game_dungeons_s03_premium_pet_04', 'pet', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-pet-s03-prem-5', 'minecraft-dungeons', 'game_dungeons_s03_premium_pet_05', 'pet', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s01-prem-1', 'minecraft-dungeons', 'game_dungeons_s01_premium_skin_01', 'skin', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s01-prem-2', 'minecraft-dungeons', 'game_dungeons_s01_premium_skin_02', 'skin', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s01-prem-3', 'minecraft-dungeons', 'game_dungeons_s01_premium_skin_03', 'skin', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s01-prem-4', 'minecraft-dungeons', 'game_dungeons_s01_premium_skin_04', 'skin', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s02-prem-1', 'minecraft-dungeons', 'game_dungeons_s02_premium_skin_01', 'skin', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s02-prem-2', 'minecraft-dungeons', 'game_dungeons_s02_premium_skin_02', 'skin', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s02-prem-3', 'minecraft-dungeons', 'game_dungeons_s02_premium_skin_03', 'skin', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s02-prem-4', 'minecraft-dungeons', 'game_dungeons_s02_premium_skin_04', 'skin', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s03-prem-1', 'minecraft-dungeons', 'game_dungeons_s03_premium_skin_01', 'skin', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s03-prem-2', 'minecraft-dungeons', 'game_dungeons_s03_premium_skin_02', 'skin', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s03-prem-3', 'minecraft-dungeons', 'game_dungeons_s03_premium_skin_03', 'skin', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-skin-s03-prem-4', 'minecraft-dungeons', 'game_dungeons_s03_premium_skin_04', 'skin', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-emote-s01-prem-1', 'minecraft-dungeons', 'game_dungeons_s01_premium_emote_01', 'emote', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-emote-s01-prem-2', 'minecraft-dungeons', 'game_dungeons_s01_premium_emote_02', 'emote', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-emote-s01-prem-3', 'minecraft-dungeons', 'game_dungeons_s01_premium_emote_03', 'emote', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-emote-s02-prem-1', 'minecraft-dungeons', 'game_dungeons_s02_premium_emote_01', 'emote', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-emote-s02-prem-2', 'minecraft-dungeons', 'game_dungeons_s02_premium_emote_02', 'emote', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-emote-s02-prem-3', 'minecraft-dungeons', 'game_dungeons_s02_premium_emote_03', 'emote', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-emote-s03-prem-1', 'minecraft-dungeons', 'game_dungeons_s03_premium_emote_01', 'emote', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-emote-s03-prem-2', 'minecraft-dungeons', 'game_dungeons_s03_premium_emote_02', 'emote', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-emote-s03-prem-3', 'minecraft-dungeons', 'game_dungeons_s03_premium_emote_03', 'emote', 'epic', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-flair-s01-heal-1', 'minecraft-dungeons', 'game_dungeons_s01_premium_healing_01', 'flair', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-flair-s01-lvl-1', 'minecraft-dungeons', 'game_dungeons_s01_premium_level_up_01', 'flair', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-flair-s01-respawn-1', 'minecraft-dungeons', 'game_dungeons_s01_premium_respawn_01', 'flair', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-flair-s02-heal-1', 'minecraft-dungeons', 'game_dungeons_s02_premium_healing_01', 'flair', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-flair-s02-lvl-1', 'minecraft-dungeons', 'game_dungeons_s02_premium_level_up_01', 'flair', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-flair-s02-respawn-1', 'minecraft-dungeons', 'game_dungeons_s02_premium_respawn_01', 'flair', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-flair-s03-heal-1', 'minecraft-dungeons', 'game_dungeons_s03_premium_healing_01', 'flair', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-flair-s03-lvl-1', 'minecraft-dungeons', 'game_dungeons_s03_premium_level_up_01', 'flair', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0'),
 ('mcd1-flair-s03-respawn-1', 'minecraft-dungeons', 'game_dungeons_s03_premium_respawn_01', 'flair', 'rare', 'season', true, now(), 'mcd1-switch-v1.17.0.0')
ON CONFLICT (item_id) DO NOTHING;

-- Halloween / Spooky Fall seasonal window (matches 0043_seasonal_windows.sql: 10-01 to 11-05 UTC).
UPDATE items SET season_start = '10-01', season_end = '11-05'
 WHERE id IN (
    'mcd1-cape-spooky-2',
    'mcd1-cape-spooky-3',
    'mcd1-pet-spooky-2',
    'mcd1-pet-spooky-3'
 );
