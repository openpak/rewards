-- Live event metrics (Splatoon 3 Big Run/Eggstra Work/Challenge, ARMS Party Crash, Tetris 99 Maximus Cups)
-- and activate the seeded kart-tournaments badge ladder.
INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend) VALUES
 ('s3_big_run_shifts', '', 'Splatoon 3 Big Run shifts completed', 'sum', 100, 1, false),
 ('s3_eggstra_work_shifts', '', 'Splatoon 3 Eggstra Work shifts completed', 'sum', 100, 1, false),
 ('s3_challenge_matches', '', 'Splatoon 3 Challenge matches completed', 'sum', 100, 1, false),
 ('arms_party_crash_joined', '', 'ARMS Party Crash events joined', 'distinct', 10, 1, false),
 ('arms_party_crash_points', '', 'ARMS Party Crash bonus points earned', 'sum', 5000, 500, false),
 ('tetris99_maximus_cups_joined', '', 'Tetris 99 Maximus Cups joined', 'distinct', 10, 1, false)
ON CONFLICT (id) DO NOTHING;

UPDATE missions
   SET active = true
 WHERE id IN (
   'kart-tournaments-1',
   'kart-tournaments-5',
   'kart-tournaments-10',
   'kart-tournaments-25',
   'kart-tournaments-50',
   'kart-tournaments-100'
 );
