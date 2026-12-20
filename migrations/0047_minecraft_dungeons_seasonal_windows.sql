-- Recurring annual seasonal availability windows for Minecraft Dungeons holiday and anniversary cosmetics (openpak/prds#639).
-- Matches UTC MM-DD window bounds in 0043_seasonal_windows.sql (Halloween 10-01..11-05, Winter 12-01..01-05)
-- and Minecraft Dungeons' May 26 launch anniversary window (05-15..06-05).

-- Halloween / Spooky Fall: 10-01 to 11-05 UTC (6 items)
UPDATE items SET season_start = '10-01', season_end = '11-05'
 WHERE id IN (
    'mcd1-cape-spooky-2',
    'mcd1-cape-spooky-3',
    'mcd1-pet-spooky-2',
    'mcd1-pet-spooky-3',
    'mcd1-s01-premium-respawn-06',
    'mcd1-s02-premium-emote-08'
 );

-- Winter / Frost: 12-01 to 01-05 UTC (2 items)
UPDATE items SET season_start = '12-01', season_end = '01-05'
 WHERE id IN (
    'mcd1-s02-premium-emote-07',
    'mcd1-s02-premium-respawn-04'
 );

-- Minecraft Dungeons Anniversary (May 26 launch): 05-15 to 06-05 UTC (3 items)
UPDATE items SET season_start = '05-15', season_end = '06-05'
 WHERE id IN (
    'mcd1-cape-anniversary-1',
    'mcd1-cape-anniversary-2',
    'mcd1-pet-anniversary-2'
 );
