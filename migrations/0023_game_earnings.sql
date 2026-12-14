-- Existing installations can have this mission from the catalogue loader.
INSERT INTO missions (id,title,description,kind,metric,target,reward_points,sort,active,auto_claim)
VALUES ('sports-first-arms','First online session: ARMS','Play an online session of ARMS.',
        'once','game_sessions.arms',1,5,3000,true,true)
ON CONFLICT (id) DO NOTHING;

-- Keep the existing thresholds, prerequisites, badges and claim history.
UPDATE missions SET active = true, auto_claim = true
 WHERE id IN ('kart-first-mk8dx','splatoon-first-s1','splatoon-first-s2','sports-first-arms');

UPDATE missions SET active = true, auto_claim = true
 WHERE (metric = 'maker_courses_played' AND id LIKE 'maker-played-%')
    OR (metric = 'maker_courses_uploaded' AND id LIKE 'maker-uploaded-%');

-- Only games with counted session events and no equivalent first-session award.
INSERT INTO missions (id,title,description,kind,metric,target,reward_points,sort,active,auto_claim)
SELECT 'first-session-' || game, 'First online session: ' || label,
       'Play an online session of ' || label || '.', 'once',
       'game_sessions.' || game, 1, 5, position, true, true
FROM (VALUES
 ('terraria','Terraria',3001),
 ('minecraft-wiiu','Minecraft: Wii U Edition',3002),
 ('clubhouse-games-51','Clubhouse Games: 51 Worldwide Classics',3003),
 ('super-mario-3d-world-bowsers-fury','Super Mario 3D World + Bowser''s Fury',3004),
 ('super-mario-bros-wonder','Super Mario Bros. Wonder',3005),
 ('human-fall-flat','Human: Fall Flat',3006),
 ('duck-game','Duck Game',3007)
) AS games(game,label,position)
ON CONFLICT (id) DO NOTHING;
