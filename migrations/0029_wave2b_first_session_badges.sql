-- Wave 2B (Part 2/2): Remaining Switch game_sessions.* first-session badges (openpak/prds#583).
-- All 19 game_sessions.<slug> metrics already exist in prod/seed migrations.
INSERT INTO missions (id, title, description, kind, metric, target, reward_points, sort, active, auto_claim)
SELECT 'first-session-' || game, 'First online session: ' || label,
       'Play ' || label || ' online with another player for at least three minutes.',
       'once', 'game_sessions.' || game, 1, 5, position, true, true
FROM (VALUES
 ('monopoly', 'Monopoly', 3048),
 ('moving-out', 'Moving Out', 3049),
 ('moving-out-2', 'Moving Out 2', 3050),
 ('nidhogg-2', 'Nidhogg 2', 3051),
 ('nobody-saves-the-world', 'Nobody Saves the World', 3052),
 ('northgard', 'Northgard', 3053),
 ('plateup', 'PlateUp!', 3054),
 ('pokemon-legends-arceus', 'Pokémon Legends: Arceus', 3055),
 ('pokken-tournament', 'Pokkén Tournament DX', 3056),
 ('puyo-puyo-tetris', 'Puyo Puyo Tetris', 3057),
 ('risk-of-rain', 'Risk of Rain', 3058),
 ('risk-of-rain-2', 'Risk of Rain 2', 3059),
 ('risk-of-rain-returns', 'Risk of Rain Returns', 3060),
 ('rivals-of-aether', 'Rivals of Aether', 3061),
 ('speedrunners', 'SpeedRunners', 3062),
 ('tmnt-shredders-revenge', 'TMNT: Shredder''s Revenge', 3063),
 ('unrailed', 'Unrailed!', 3064),
 ('wavecade', 'Wavecade', 3065),
 ('we-were-here', 'We Were Here', 3066)
) AS games(game, label, position)
ON CONFLICT (id) DO NOTHING;
