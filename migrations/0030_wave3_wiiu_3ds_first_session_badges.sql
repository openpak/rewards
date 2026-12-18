-- Wave 3: Wii U & 3DS first-session / leaderboard starter badges (openpak/prds#583).
-- 21 titles use existing game_sessions.<slug> metrics; pikmin-3 uses existing leaderboard_new_best.pikmin-3.
INSERT INTO missions (id, title, description, kind, metric, target, reward_points, sort, active, auto_claim)
SELECT 'first-session-' || game, 'First online session: ' || label,
       'Play ' || label || ' online with another player for at least three minutes.',
       'once', 'game_sessions.' || game, 1, 5, position, true, true
FROM (VALUES
 ('animal-crossing-new-leaf', 'Animal Crossing: New Leaf', 3067),
 ('bayonetta-2', 'Bayonetta 2', 3068),
 ('call-of-duty-modern-warfare-3', 'Call of Duty: Modern Warfare 3', 3069),
 ('dr-luigi', 'Dr. Luigi', 3070),
 ('f1-2011', 'F1 2011', 3071),
 ('ice-station-z', 'Ice Station Z', 3072),
 ('ironfall-invasion', 'IronFall: Invasion', 3073),
 ('kid-icarus-uprising', 'Kid Icarus: Uprising', 3074),
 ('luigis-mansion-2', 'Luigi''s Mansion 2', 3075),
 ('metal-gear-solid-peace-walker', 'Metal Gear Solid: Peace Walker', 3076),
 ('metroid-prime-federation-force', 'Metroid Prime: Federation Force', 3077),
 ('pokemon-gen6', 'Pokémon X / Y / OR / AS', 3079),
 ('puyo-puyo-20th', 'Puyo Puyo!! 20th Anniversary', 3080),
 ('resident-evil-the-mercenaries-3d', 'Resident Evil: The Mercenaries 3D', 3081),
 ('sonic-all-stars-racing-transformed-wiiu', 'Sonic & All-Stars Racing Transformed', 3082),
 ('steel-diver-sub-wars', 'Steel Diver: Sub Wars', 3083),
 ('super-street-fighter-iv', 'Super Street Fighter IV', 3084),
 ('tetris-axis', 'Tetris: Axis', 3085),
 ('tri-force-heroes', 'The Legend of Zelda: Tri Force Heroes', 3086),
 ('yo-kai-watch-2', 'Yo-kai Watch 2', 3087),
 ('yo-kai-watch-blasters', 'Yo-kai Watch Blasters', 3088)
) AS games(game, label, position)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, reward_points, sort, active, auto_claim)
VALUES (
  'first-session-pikmin-3',
  'First online record: Pikmin 3',
  'Post a Pikmin 3 online Mission Mode score to the leaderboard.',
  'once',
  'leaderboard_new_best.pikmin-3',
  1,
  5,
  3078,
  true,
  true
)
ON CONFLICT (id) DO NOTHING;
