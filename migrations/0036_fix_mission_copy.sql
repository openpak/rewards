-- Clean up player-facing mission and badge copy:
-- 1. Fix singular grammar on tier-1 missions and badges ("1 day of play", "1 hour online", "1 game", etc.).
-- 2. Replace raw internal badge IDs ("Reward: badge-days-1 badge.") with human badge names.
-- 3. Rename "First SplatNet Gear Order" to "First OpenSplat Gear Order".

-- Fix singular grammar on tier-1 badge items first so subsequent name lookups use clean names.
UPDATE items SET name = '1 Hour Online',        description = 'Play online for 1 hour in total. (Wood)' WHERE id = 'badge-hours-1';
UPDATE items SET name = '1 Day Played',         description = 'Play online on 1 day. (Wood)' WHERE id = 'badge-days-1';
UPDATE items SET name = '1 Game',               description = 'Play 1 game online. (Wood)' WHERE id = 'badge-titles-1';
UPDATE items SET name = '1 Online Session',     description = 'Played 1 online session in any game. (Wood)' WHERE id = 'badge-online-1';
UPDATE items SET name = '1 Turf Session',       description = 'Play 1 online session in the turf-painting games. (Wood)' WHERE id = 'badge-turf-1';
UPDATE items SET name = '1 Kart Session',       description = 'Play 1 online session in the kart games. (Wood)' WHERE id = 'badge-kart-1';
UPDATE items SET name = '1 Brawl Session',      description = 'Play 1 online session in the crossover fighting games. (Wood)' WHERE id = 'badge-brawl-1';
UPDATE items SET name = '1 Sports Session',     description = 'Play 1 online session in the arcade sports and boxing games. (Wood)' WHERE id = 'badge-sports-1';
UPDATE items SET name = '1 Royale Session',     description = 'Play 1 online session in the battle royale games. (Wood)' WHERE id = 'badge-royale-1';
UPDATE items SET name = '1 Hunt Session',       description = 'Play 1 online session in the monster hunting games. (Wood)' WHERE id = 'badge-hunt-1';
UPDATE items SET name = '1 Friend Played With', description = 'Played online with 1 friend. (Wood)' WHERE id = 'badge-friends-1';
UPDATE items SET name = '1 Course Played',      description = 'Played 1 course in the course-maker games. (Wood)' WHERE id = 'badge-cplayed-1';
UPDATE items SET name = '1 Course Uploaded',    description = 'Uploaded 1 course. (Wood)' WHERE id = 'badge-cmade-1';
UPDATE items SET name = '1 Trade',              description = 'Completed 1 trade (GTS and Wonder Trade). (Wood)' WHERE id = 'badge-trades-1';
UPDATE items SET name = '1 Splatfest Joined',   description = 'Joined 1 Splatfest. (Wood)' WHERE id = 'badge-fests-1';
UPDATE items SET name = '1 Tournament Entered', description = 'Entered 1 kart tournament. (Wood)' WHERE id = 'badge-tourney-1';

-- Fix singular grammar on tier-1 missions.
UPDATE missions SET title = '1 hour online', description = replace(description, 'Play online for 1 hours in total.', 'Play online for 1 hour in total.') WHERE id = 'hours-1';
UPDATE missions SET title = '1 day of play', description = replace(description, 'Play online on 1 different days.', 'Play online on 1 day.') WHERE id = 'days-1';
UPDATE missions SET title = '1 game',        description = replace(description, 'Play 1 different games online.', 'Play 1 game online.') WHERE id = 'titles-1';

UPDATE missions SET description = '1 online session played in any game.' WHERE id = 'online-sessions-1';
UPDATE missions SET description = '1 Mario Kart online session, in any game.' WHERE id = 'kart-races-1';
UPDATE missions SET description = '1 Splatoon online session, in any game.' WHERE id = 'splatoon-matches-1';
UPDATE missions SET description = '1 Smash online session, in any game.' WHERE id = 'smash-battles-1';
UPDATE missions SET description = '1 online session in the ARMS, tennis, football and golf games.' WHERE id = 'sports-sessions-1';
UPDATE missions SET description = '1 online session in the battle royale games.' WHERE id = 'royale-sessions-1';
UPDATE missions SET description = '1 online session in the Monster Hunter games.' WHERE id = 'hunt-sessions-1';
UPDATE missions SET description = '1 friend played with online.' WHERE id = 'friends-played-1';
UPDATE missions SET description = '1 Maker course played.' WHERE id = 'maker-played-1';
UPDATE missions SET description = '1 Maker course uploaded.' WHERE id = 'maker-uploaded-1';
UPDATE missions SET description = '1 trade completed.' WHERE id = 'trades-1';
UPDATE missions SET description = '1 Splatfest joined.' WHERE id = 'splatfests-1';
UPDATE missions SET description = '1 Kart tournament entered.' WHERE id = 'kart-tournaments-1';

-- Replace any raw internal badge IDs in mission descriptions using the human badge name from items.
UPDATE missions m
SET description = replace(m.description, 'Reward: ' || i.id || ' badge.', 'Reward: ' || i.name || ' badge.')
FROM items i
WHERE m.description LIKE '%Reward: ' || i.id || ' badge.%';

-- Explicit fallbacks for known milestone badges in case their item rows were not seeded yet.
UPDATE missions SET description = replace(description, 'Reward: badge-hours-1 badge.',     'Reward: 1 Hour Online badge.') WHERE description LIKE '%Reward: badge-hours-1 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-warm-up badge.',     'Reward: Warm Up badge.') WHERE description LIKE '%Reward: badge-warm-up badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-hours-25 badge.',    'Reward: 25 Hours Online badge.') WHERE description LIKE '%Reward: badge-hours-25 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-regular badge.',     'Reward: Regular badge.') WHERE description LIKE '%Reward: badge-regular badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-centurion badge.',   'Reward: Hundred Hours badge.') WHERE description LIKE '%Reward: badge-centurion badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-hours-250 badge.',   'Reward: 250 Hours Online badge.') WHERE description LIKE '%Reward: badge-hours-250 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-hours-500 badge.',   'Reward: 500 Hours Online badge.') WHERE description LIKE '%Reward: badge-hours-500 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-hours-1000 badge.',  'Reward: 1,000 Hours Online badge.') WHERE description LIKE '%Reward: badge-hours-1000 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-hours-2500 badge.',  'Reward: 2,500 Hours Online badge.') WHERE description LIKE '%Reward: badge-hours-2500 badge.%';

UPDATE missions SET description = replace(description, 'Reward: badge-days-1 badge.',      'Reward: 1 Day Played badge.') WHERE description LIKE '%Reward: badge-days-1 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-days-7 badge.',      'Reward: 7 Days Played badge.') WHERE description LIKE '%Reward: badge-days-7 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-steady-flame badge.','Reward: Steady Flame badge.') WHERE description LIKE '%Reward: badge-steady-flame badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-days-60 badge.',     'Reward: 60 Days Played badge.') WHERE description LIKE '%Reward: badge-days-60 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-bonfire badge.',     'Reward: Bonfire badge.') WHERE description LIKE '%Reward: badge-bonfire badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-days-200 badge.',    'Reward: 200 Days Played badge.') WHERE description LIKE '%Reward: badge-days-200 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-days-365 badge.',    'Reward: 365 Days Played badge.') WHERE description LIKE '%Reward: badge-days-365 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-days-730 badge.',    'Reward: 730 Days Played badge.') WHERE description LIKE '%Reward: badge-days-730 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-days-1000 badge.',   'Reward: 1,000 Days Played badge.') WHERE description LIKE '%Reward: badge-days-1000 badge.%';

UPDATE missions SET description = replace(description, 'Reward: badge-titles-1 badge.',    'Reward: 1 Game badge.') WHERE description LIKE '%Reward: badge-titles-1 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-wanderer badge.',    'Reward: Wanderer badge.') WHERE description LIKE '%Reward: badge-wanderer badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-titles-5 badge.',    'Reward: 5 Different Games badge.') WHERE description LIKE '%Reward: badge-titles-5 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-pathfinder badge.',  'Reward: Pathfinder badge.') WHERE description LIKE '%Reward: badge-pathfinder badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-cartographer badge.','Reward: Cartographer badge.') WHERE description LIKE '%Reward: badge-cartographer badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-titles-50 badge.',   'Reward: 50 Different Games badge.') WHERE description LIKE '%Reward: badge-titles-50 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-titles-100 badge.',  'Reward: 100 Different Games badge.') WHERE description LIKE '%Reward: badge-titles-100 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-titles-200 badge.',  'Reward: 200 Different Games badge.') WHERE description LIKE '%Reward: badge-titles-200 badge.%';
UPDATE missions SET description = replace(description, 'Reward: badge-titles-300 badge.',  'Reward: 300 Different Games badge.') WHERE description LIKE '%Reward: badge-titles-300 badge.%';

-- Rename Splatoon 2 gear order mission & metric to OpenSplat branding.
UPDATE missions SET title = 'First OpenSplat Gear Order' WHERE id = 'splatoon2-anemo-first';
UPDATE metrics  SET title = 'Splatoon 2 OpenSplat gear orders picked up from Murch' WHERE id = 'splatoon2_anemo_pickups';
