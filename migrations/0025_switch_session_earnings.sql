-- Switch NEX and NPLN already report distinct sessions. Both Pokémon
-- editions use the same metric and share one lifetime award.
INSERT INTO missions (id,title,description,kind,metric,target,reward_points,sort,active,auto_claim)
SELECT 'first-session-' || game, 'First online session: ' || label,
       'Play ' || label || ' online with another player for at least three minutes.',
       'once', 'game_sessions.' || game, 1, 5, position, true, true
FROM (VALUES
 ('pico-park','PICO PARK',3010),
 ('pokemon-scarlet-violet','Pokémon Scarlet or Pokémon Violet',3011),
 ('mario-party-superstars','Mario Party Superstars',3012)
) AS games(game,label,position)
ON CONFLICT (id) DO NOTHING;
