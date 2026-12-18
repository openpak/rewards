-- Wave 2A (Part 1/2): Switch game_sessions.* first-session badges (openpak/prds#583).
-- All 19 game_sessions.<slug> metrics already exist in prod/seed migrations.
INSERT INTO missions (id, title, description, kind, metric, target, reward_points, sort, active, auto_claim)
SELECT 'first-session-' || game, 'First online session: ' || label,
       'Play ' || label || ' online with another player for at least three minutes.',
       'once', 'game_sessions.' || game, 1, 5, position, true, true
FROM (VALUES
 ('astroneer', 'Astroneer', 3029),
 ('bayonetta-3', 'Bayonetta 3', 3030),
 ('black-ice', 'Black Ice', 3031),
 ('brawlhalla', 'Brawlhalla', 3032),
 ('castle-crashers-remastered', 'Castle Crashers Remastered', 3033),
 ('core-keeper', 'Core Keeper', 3034),
 ('diablo-3', 'Diablo III', 3035),
 ('diablo-ii-resurrected', 'Diablo II: Resurrected', 3036),
 ('dinkum', 'Dinkum', 3037),
 ('doom-plus-doom-ii', 'DOOM + DOOM II', 3038),
 ('endless-ocean-luminous', 'Endless Ocean Luminous', 3039),
 ('full-metal-furies', 'Full Metal Furies', 3040),
 ('gang-beasts', 'Gang Beasts', 3041),
 ('go-go-town', 'Go-Go Town!', 3042),
 ('grounded', 'Grounded', 3043),
 ('hamster-playground', 'Hamster Playground', 3044),
 ('hello-kitty-island-adventure', 'Hello Kitty Island Adventure', 3045),
 ('heroes-of-hammerwatch', 'Heroes of Hammerwatch', 3046),
 ('lethal-league-blaze', 'Lethal League Blaze', 3047)
) AS games(game, label, position)
ON CONFLICT (id) DO NOTHING;
