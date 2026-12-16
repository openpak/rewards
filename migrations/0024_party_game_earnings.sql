-- Photon and roundd report distinct multiplayer sessions. Login, shop
-- refresh and matchmaking alone cannot trigger either mission.
INSERT INTO missions (id,title,description,kind,metric,target,reward_points,sort,active,auto_claim)
SELECT 'first-session-' || game, 'First online session: ' || label,
       'Play ' || label || ' online with another player for at least three minutes.',
       'once', 'game_sessions.' || game, 1, 5, position, true, true
FROM (VALUES
 ('stumble-guys','Stumble Guys',3008),
 ('fall-guys','Fall Guys',3009)
) AS games(game,label,position)
ON CONFLICT (id) DO NOTHING;
