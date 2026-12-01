-- Card #70: Wii U and 3DS NEX titles backed by the core leaderboards (NEX_CORE_STORAGE=rankings),
-- which announces leaderboard_new_best.<title> with the title's neutral key (the NEX_TITLE name).
-- Same shape as 0011/0012/0013 (terraria is already in 0011).
INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend) VALUES
 ('leaderboard_new_best.mario-kart-8', 'leaderboard_new_best', 'Mario Kart 8 new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.mario-kart-7', 'leaderboard_new_best', 'Mario Kart 7 new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.pikmin-3', 'leaderboard_new_best', 'Pikmin 3 new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.splatoon', 'leaderboard_new_best', 'Splatoon new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.puyo-puyo-tetris', 'leaderboard_new_best', 'Puyo Puyo Tetris new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.sonic-all-stars-racing-transformed-wiiu', 'leaderboard_new_best', 'Sonic & All-Stars Racing Transformed new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.dr-luigi', 'leaderboard_new_best', 'Dr. Luigi new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.miracle-cure', 'leaderboard_new_best', 'Dr. Mario: Miracle Cure new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.puyo-puyo-20th', 'leaderboard_new_best', 'Puyo Puyo!! 20th Anniversary new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.pokken-tournament', 'leaderboard_new_best', 'Pokken Tournament new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.super-smash-bros-3ds', 'leaderboard_new_best', 'Super Smash Bros. for Nintendo 3DS new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.super-smash-bros-wiiu', 'leaderboard_new_best', 'Super Smash Bros. for Wii U new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.yo-kai-watch-2', 'leaderboard_new_best', 'Yo-kai Watch 2 new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.monster-hunter-4', 'leaderboard_new_best', 'Monster Hunter 4 new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.monster-hunter-stories', 'leaderboard_new_best', 'Monster Hunter Stories new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.monster-hunter-xx', 'leaderboard_new_best', 'Monster Hunter XX new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.ice-station-z', 'leaderboard_new_best', 'Ice Station Z new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.resident-evil-the-mercenaries-3d', 'leaderboard_new_best', 'Resident Evil: The Mercenaries 3D new personal bests', 'sum', 100, 1, false),
 ('leaderboard_new_best.tetris-axis', 'leaderboard_new_best', 'Tetris: Axis new personal bests', 'sum', 100, 1, false)
ON CONFLICT (id) DO NOTHING;
