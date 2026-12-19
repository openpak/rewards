-- Splatoon 3 Rewards metrics, missions, and GesoTown (Murch/Spyke) Rewards catalog (openpak/prds#616).
-- Game items use kind='game_cosmetic', license='game-native', game_id='splatoon-3', and
-- game_ref='<gear_kind>:<gear_id>:<main_skill>:<in_game_price>' (0=Head, 1=Clothes, 2=Shoes;
-- Splatoon 3's order parser requires Price > 0 to treat an order as present, so Rewards-redeemed
-- gear uses 1 in-game cash at Murch/Spyke).

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('splatoon3_battles', 'splatoon3_battles', 'Splatoon 3 online battles completed', 'sum', 20, 1, false, 1),
 ('splatoon3_coop_shifts', 'splatoon3_coop_shifts', 'Splatoon 3 Salmon Run shifts completed', 'sum', 20, 1, false, 1),
 ('splatoon3_replays_shared', 'splatoon3_replays_shared', 'Splatoon 3 Battle Replays uploaded', 'sum', 10, 1, false, 0),
 ('splatoon3_plaza_posts', 'splatoon3_plaza_posts', 'Splatoon 3 plaza posts and lockers shared', 'sum', 10, 1, false, 0),
 ('splatoon3_ikasu_given', 'splatoon3_ikasu_given', 'Splatoon 3 Fresh! votes given', 'sum', 20, 1, false, 0),
 ('splatoon3_special_fest_wins', 'splatoon3_special_fest_wins', 'Splatoon 3 10x/100x/333x Splatfest battle wins', 'sum', 10, 1, false, 5),
 ('splatoon3_gesotown_pickups', 'splatoon3_gesotown_pickups', 'Splatoon 3 GesoTown gear orders picked up from Murch or Spyke', 'sum', 20, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('splatoon-first-s3', 'First online session: Splatoon 3', 'Play an online session of Splatoon 3.', 'once', 'turf_sessions.s3', 1, NULL, 10, 1086, true, true),
 ('splatoon3-gesotown-first', 'First GesoTown Gear Order', 'Order gear on OpenSplat and pick it up from Murch or Spyke in Splatoon 3.', 'once', 'splatoon3_gesotown_pickups', 1, NULL, 10, 3130, true, true),
 ('splatoon3-battles-10', 'Splatoon 3 Battles: 10', 'Complete 10 online battles in Splatoon 3.', 'series', 'splatoon3_battles', 10, NULL, 10, 3131, true, true),
 ('splatoon3-battles-50', 'Splatoon 3 Battles: 50', 'Complete 50 online battles in Splatoon 3.', 'series', 'splatoon3_battles', 50, 'splatoon3-battles-10', 25, 3132, true, true),
 ('splatoon3-battles-250', 'Splatoon 3 Battles: 250', 'Complete 250 online battles in Splatoon 3.', 'series', 'splatoon3_battles', 250, 'splatoon3-battles-50', 50, 3133, true, true),
 ('splatoon3-coop-10', 'Salmon Run Shifts: 10', 'Complete 10 Salmon Run shifts in Splatoon 3.', 'series', 'splatoon3_coop_shifts', 10, NULL, 10, 3134, true, true),
 ('splatoon3-coop-50', 'Salmon Run Shifts: 50', 'Complete 50 Salmon Run shifts in Splatoon 3.', 'series', 'splatoon3_coop_shifts', 50, 'splatoon3-coop-10', 25, 3135, true, true),
 ('splatoon3-replay-first', 'First Battle Replay Shared', 'Upload a Battle Replay in Splatoon 3.', 'once', 'splatoon3_replays_shared', 1, NULL, 10, 3136, true, true),
 ('splatoon3-plaza-first', 'Splatsville Creator', 'Share a plaza post or locker in Splatoon 3.', 'once', 'splatoon3_plaza_posts', 1, NULL, 10, 3137, true, true),
 ('splatoon3-ikasu-10', 'Fresh! Voter', 'Give 10 Fresh! votes to plaza posts or lockers in Splatoon 3.', 'once', 'splatoon3_ikasu_given', 10, NULL, 10, 3138, true, true),
 ('splatoon3-special-fest-win', '10x+ Splatfest Victor', 'Win a 10x, 100x, or 333x Splatfest battle in Splatoon 3.', 'once', 'splatoon3_special_fest_wins', 1, NULL, 25, 3139, true, true)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, license, state) VALUES
 ('splatoon-3-head-studio-headphones', 'game_cosmetic', 'Studio Headphones (Intensify Action)', 'Delivered via Murch or Spyke in Splatoon 3 for 1 in-game cash.', 40, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-3-head-takoroka-mesh', 'game_cosmetic', 'Takoroka Mesh (Comeback)', 'Delivered via Murch or Spyke in Splatoon 3 for 1 in-game cash.', 30, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-3-head-pilot-goggles', 'game_cosmetic', 'Pilot Goggles (Swim Speed Up)', 'Delivered via Murch or Spyke in Splatoon 3 for 1 in-game cash.', 60, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-3-clothes-forge-inkling-parka', 'game_cosmetic', 'Forge Inkling Parka (Ninja Squid)', 'Delivered via Murch or Spyke in Splatoon 3 for 1 in-game cash.', 80, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-3-clothes-varsity-jacket', 'game_cosmetic', 'Varsity Jacket (Ink Saver Main)', 'Delivered via Murch or Spyke in Splatoon 3 for 1 in-game cash.', 50, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-3-clothes-takoroka-nylon-vintage', 'game_cosmetic', 'Takoroka Nylon Vintage (Special Charge Up)', 'Delivered via Murch or Spyke in Splatoon 3 for 1 in-game cash.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-3-shoes-punk-whites', 'game_cosmetic', 'Punk Whites (Stealth Jump)', 'Delivered via Murch or Spyke in Splatoon 3 for 1 in-game cash.', 60, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-3-shoes-moto-boots', 'game_cosmetic', 'Moto Boots (Swim Speed Up)', 'Delivered via Murch or Spyke in Splatoon 3 for 1 in-game cash.', 50, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-3-shoes-neon-sea-slugs', 'game_cosmetic', 'Neon Sea Slugs (Sub Resistance Up)', 'Delivered via Murch or Spyke in Splatoon 3 for 1 in-game cash.', 30, ARRAY['switch'], 'game-native', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO game_items (item_id, game_id, game_ref, game_slot, rarity, origin, deliverable, verified_at, catalog_rev) VALUES
 ('splatoon-3-head-studio-headphones', 'splatoon-3', '0:5000:13:1', 'head', 'rare', 'earned', true, now(), 's3-v11.3.0'),
 ('splatoon-3-head-takoroka-mesh', 'splatoon-3', '0:1002:103:1', 'head', 'common', 'earned', true, now(), 's3-v11.3.0'),
 ('splatoon-3-head-pilot-goggles', 'splatoon-3', '0:3002:4:1', 'head', 'rare', 'earned', true, now(), 's3-v11.3.0'),
 ('splatoon-3-clothes-forge-inkling-parka', 'splatoon-3', '1:5010:104:1', 'clothes', 'epic', 'earned', true, now(), 's3-v11.3.0'),
 ('splatoon-3-clothes-varsity-jacket', 'splatoon-3', '1:5003:0:1', 'clothes', 'rare', 'earned', true, now(), 's3-v11.3.0'),
 ('splatoon-3-clothes-takoroka-nylon-vintage', 'splatoon-3', '1:5001:5:1', 'clothes', 'epic', 'earned', true, now(), 's3-v11.3.0'),
 ('splatoon-3-shoes-punk-whites', 'splatoon-3', '2:6006:109:1', 'shoes', 'rare', 'earned', true, now(), 's3-v11.3.0'),
 ('splatoon-3-shoes-moto-boots', 'splatoon-3', '2:6000:4:1', 'shoes', 'rare', 'earned', true, now(), 's3-v11.3.0'),
 ('splatoon-3-shoes-neon-sea-slugs', 'splatoon-3', '2:3002:12:1', 'shoes', 'common', 'earned', true, now(), 's3-v11.3.0')
ON CONFLICT (item_id) DO NOTHING;
