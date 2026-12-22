-- Card #745: achievement_unlocked.<title> metrics for live games wired to the neutral
-- achievements core (xbl: Minecraft, Minecraft Dungeons, Minecraft Dungeons II, Minecraft
-- Legends, Grounded; demonware: Crash Team Racing Nitro-Fueled; astroneer: ASTRONEER).
INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend) VALUES
 ('achievement_unlocked.minecraft',                      'achievement_unlocked', 'Minecraft achievements unlocked',                      'sum', 200, 1, false),
 ('achievement_unlocked.minecraft-dungeons',             'achievement_unlocked', 'Minecraft Dungeons achievements unlocked',             'sum', 200, 1, false),
 ('achievement_unlocked.minecraft-dungeons-2',           'achievement_unlocked', 'Minecraft Dungeons II achievements unlocked',          'sum', 200, 1, false),
 ('achievement_unlocked.minecraft-legends',              'achievement_unlocked', 'Minecraft Legends achievements unlocked',              'sum', 200, 1, false),
 ('achievement_unlocked.grounded',                       'achievement_unlocked', 'Grounded achievements unlocked',                       'sum', 200, 1, false),
 ('achievement_unlocked.crash-team-racing-nitro-fueled', 'achievement_unlocked', 'Crash Team Racing Nitro-Fueled achievements unlocked', 'sum', 200, 1, false),
 ('achievement_unlocked.astroneer',                      'achievement_unlocked', 'ASTRONEER achievements unlocked',                      'sum', 200, 1, false)
ON CONFLICT (id) DO NOTHING;
