-- Splatoon 2 Rewards metrics, missions, and Annie's Gear Shop (Murch) Rewards catalog (openpak/prds#613).
-- Game items use kind='game_cosmetic', license='game-native', game_id='splatoon-2', and
-- game_ref='<gear_kind>:<gear_id>:<main_skill>:<in_game_price>' (0=Shoes, 1=Clothes, 2=Head;
-- price=0 at Murch since redeemed with OpenPak Rewards points).

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('splatoon2_battles', 'splatoon2_battles', 'Splatoon 2 online battles completed', 'sum', 20, 1, false, 1),
 ('splatoon2_anemo_pickups', 'splatoon2_anemo_pickups', 'Splatoon 2 OpenSplat gear orders picked up from Murch', 'sum', 20, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('splatoon2-anemo-first', 'First OpenSplat Gear Order', 'Order gear on OpenSplat and pick it up from Murch in Splatoon 2.', 'once', 'splatoon2_anemo_pickups', 1, NULL, 10, 3120, true, true),
 ('splatoon2-battles-10', 'Splatoon 2 Battles: 10', 'Complete 10 online battles in Splatoon 2.', 'series', 'splatoon2_battles', 10, NULL, 10, 3121, true, true),
 ('splatoon2-battles-50', 'Splatoon 2 Battles: 50', 'Complete 50 online battles in Splatoon 2.', 'series', 'splatoon2_battles', 50, 'splatoon2-battles-10', 25, 3122, true, true),
 ('splatoon2-battles-250', 'Splatoon 2 Battles: 250', 'Complete 250 online battles in Splatoon 2.', 'series', 'splatoon2_battles', 250, 'splatoon2-battles-50', 50, 3123, true, true)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, license, state) VALUES
 ('splatoon-2-head-studio-headphones', 'game_cosmetic', 'Studio Headphones (Main Power Up)', 'Delivered via Murch in Inkopolis Square for 0 in-game cash.', 40, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-2-head-takoroka-mesh', 'game_cosmetic', 'Takoroka Mesh (Comeback)', 'Delivered via Murch in Inkopolis Square for 0 in-game cash.', 30, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-2-head-pilot-goggles', 'game_cosmetic', 'Pilot Goggles (Swim Speed Up)', 'Delivered via Murch in Inkopolis Square for 0 in-game cash.', 60, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-2-clothes-forge-inkling-parka', 'game_cosmetic', 'Forge Inkling Parka (Ninja Squid)', 'Delivered via Murch in Inkopolis Square for 0 in-game cash.', 80, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-2-clothes-varsity-jacket', 'game_cosmetic', 'Varsity Jacket (Ink Saver Main)', 'Delivered via Murch in Inkopolis Square for 0 in-game cash.', 50, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-2-clothes-takoroka-nylon-vintage', 'game_cosmetic', 'Takoroka Nylon Vintage (Special Charge Up)', 'Delivered via Murch in Inkopolis Square for 0 in-game cash.', 70, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-2-shoes-punk-whites', 'game_cosmetic', 'Punk Whites (Stealth Jump)', 'Delivered via Murch in Inkopolis Square for 0 in-game cash.', 60, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-2-shoes-moto-boots', 'game_cosmetic', 'Moto Boots (Swim Speed Up)', 'Delivered via Murch in Inkopolis Square for 0 in-game cash.', 50, ARRAY['switch'], 'game-native', 'active'),
 ('splatoon-2-shoes-neon-sea-slugs', 'game_cosmetic', 'Neon Sea Slugs (Bomb Defense Up DX)', 'Delivered via Murch in Inkopolis Square for 0 in-game cash.', 30, ARRAY['switch'], 'game-native', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO game_items (item_id, game_id, game_ref, game_slot, rarity, origin, deliverable, verified_at, catalog_rev) VALUES
 ('splatoon-2-head-studio-headphones', 'splatoon-2', '2:3000:201:0', 'head', 'rare', 'earned', true, now(), 's2-v5.5.2'),
 ('splatoon-2-head-takoroka-mesh', 'splatoon-2', '2:2002:103:0', 'head', 'common', 'earned', true, now(), 's2-v5.5.2'),
 ('splatoon-2-head-pilot-goggles', 'splatoon-2', '2:4001:4:0', 'head', 'rare', 'earned', true, now(), 's2-v5.5.2'),
 ('splatoon-2-clothes-forge-inkling-parka', 'splatoon-2', '1:6000:105:0', 'clothes', 'epic', 'earned', true, now(), 's2-v5.5.2'),
 ('splatoon-2-clothes-varsity-jacket', 'splatoon-2', '1:4000:0:0', 'clothes', 'rare', 'earned', true, now(), 's2-v5.5.2'),
 ('splatoon-2-clothes-takoroka-nylon-vintage', 'splatoon-2', '1:8000:5:0', 'clothes', 'epic', 'earned', true, now(), 's2-v5.5.2'),
 ('splatoon-2-shoes-punk-whites', 'splatoon-2', '0:7000:110:0', 'shoes', 'rare', 'earned', true, now(), 's2-v5.5.2'),
 ('splatoon-2-shoes-moto-boots', 'splatoon-2', '0:8000:4:0', 'shoes', 'rare', 'earned', true, now(), 's2-v5.5.2'),
 ('splatoon-2-shoes-neon-sea-slugs', 'splatoon-2', '0:3000:200:0', 'shoes', 'common', 'earned', true, now(), 's2-v5.5.2')
ON CONFLICT (item_id) DO NOTHING;
