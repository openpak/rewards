-- Minecraft Bedrock (Switch v1.26.71+) Rewards metrics, missions, and original OpenPak cosmetics (openpak/prds#625).
-- Follows 0040_dont_starve_together_rewards.sql (sort 3210..3217), using sort 3220..3227.
-- Note: game_sessions.minecraft and first-session-minecraft already exist from
-- migrations 0005_game_sessions.sql and 0026_wave1_first_session_badges.sql.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('minecraft_worlds_hosted', 'minecraft_worlds_hosted', 'Minecraft online worlds hosted with other players', 'distinct', 10, 1, false, 0),
 ('minecraft_4p_sessions', 'minecraft_4p_sessions', 'Minecraft 4+ player online world sessions completed', 'distinct', 10, 1, false, 0),
 ('minecraft_gallery_uploads', 'minecraft_gallery_uploads', 'Minecraft in-game screenshots saved to the gallery', 'sum', 10, 1, false, 0),
 ('minecraft_featured_server_joins', 'minecraft_featured_server_joins', 'Minecraft community featured server joins', 'distinct', 10, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('minecraft-coop-5', 'Overworld Crew: 5', 'Play 5 online sessions in Minecraft.', 'series', 'game_sessions.minecraft', 5, 'first-session-minecraft', 10, 3220, true, true),
 ('minecraft-coop-25', 'Overworld Veterans: 25', 'Play 25 online sessions in Minecraft.', 'series', 'game_sessions.minecraft', 25, 'minecraft-coop-5', 25, 3221, true, true),
 ('minecraft-host-first', 'World Host', 'Host an online world with another player in Minecraft.', 'once', 'minecraft_worlds_hosted', 1, NULL, 10, 3222, true, true),
 ('minecraft-host-10', 'Master World Host: 10', 'Host 10 online worlds with other players in Minecraft.', 'series', 'minecraft_worlds_hosted', 10, 'minecraft-host-first', 25, 3223, true, true),
 ('minecraft-4p-world', 'Full Crafting Party', 'Play an online Minecraft world with 4 or more players.', 'once', 'minecraft_4p_sessions', 1, NULL, 15, 3224, true, true),
 ('minecraft-gallery-first', 'First Memory Saved', 'Save an in-game screenshot to your Minecraft gallery.', 'once', 'minecraft_gallery_uploads', 1, NULL, 10, 3225, true, true),
 ('minecraft-gallery-5', 'Block Photographer: 5', 'Save 5 in-game screenshots to your Minecraft gallery.', 'series', 'minecraft_gallery_uploads', 5, 'minecraft-gallery-first', 15, 3226, true, true),
 ('minecraft-featured-join', 'Community Server Explorer', 'Join a featured community server in Minecraft.', 'once', 'minecraft_featured_server_joins', 1, NULL, 10, 3227, true, true)
ON CONFLICT (id) DO NOTHING;

-- Original OpenPak Dressing Room cosmetics delivered dynamically via bedrockd (openpak/minecraft-bedrock).
INSERT INTO items (id, kind, name, description, price, platforms, license, state) VALUES
 ('minecraft-openpak-cape-founder', 'game_cosmetic', 'OpenPak Founder Cape', 'Teal and gold compass cape celebrating early OpenPak explorers.', 50, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-cape-aurora', 'game_cosmetic', 'OpenPak Aurora Cape', 'Shifting northern-lights emerald and violet cape.', 75, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-cape-obsidian', 'game_cosmetic', 'Obsidian Portal Cape', 'Deep obsidian weave with glowing amethyst portal runes.', 100, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-cape-emerald', 'game_cosmetic', 'Emerald Navigator Cape', 'Pixel emerald crest cape for seasoned builders.', 100, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-cape-champion', 'game_cosmetic', 'OpenPak Champion Cape', 'Royal crimson banner woven with a golden crown crest.', 200, ARRAY['switch'], 'openpak-original', 'active'),
 ('minecraft-openpak-skinpack-explorers', 'game_cosmetic', 'OpenPak Explorers Skin Pack', 'Four original OpenPak explorer skins: Navigator, Redstone Engineer, Skyfarer, and Deep Miner.', 150, ARRAY['switch'], 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO game_items (item_id, game_id, game_ref, game_slot, rarity, origin, deliverable, verified_at, catalog_rev) VALUES
 ('minecraft-openpak-cape-founder', 'minecraft', 'openpak-cape-founder', 'persona_capes', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71'),
 ('minecraft-openpak-cape-aurora', 'minecraft', 'openpak-cape-aurora', 'persona_capes', 'rare', 'openpak', true, now(), 'mc-bedrock-v1.26.71'),
 ('minecraft-openpak-cape-obsidian', 'minecraft', 'openpak-cape-obsidian', 'persona_capes', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71'),
 ('minecraft-openpak-cape-emerald', 'minecraft', 'openpak-cape-emerald', 'persona_capes', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71'),
 ('minecraft-openpak-cape-champion', 'minecraft', 'openpak-cape-champion', 'persona_capes', 'legendary', 'openpak', true, now(), 'mc-bedrock-v1.26.71'),
 ('minecraft-openpak-skinpack-explorers', 'minecraft', 'openpak-skinpack-explorers', 'skin_pack', 'epic', 'openpak', true, now(), 'mc-bedrock-v1.26.71')
ON CONFLICT (item_id) DO NOTHING;
