-- Splatfest matches per game (family: splatfest_matches) and activate the seeded Splatfests Joined badge ladder.
INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend) VALUES
 ('splatfest_matches.s1', 'splatfest_matches', 'Splatoon Splatfest matches completed', 'sum', 100, 1, false),
 ('splatfest_matches.s2', 'splatfest_matches', 'Splatoon 2 Splatfest matches completed', 'sum', 100, 1, false),
 ('splatfest_matches.s3', 'splatfest_matches', 'Splatoon 3 Splatfest matches completed', 'sum', 100, 1, false)
ON CONFLICT (id) DO NOTHING;

UPDATE missions
   SET active = true
 WHERE id IN ('splatfests-1', 'splatfests-5', 'splatfests-10', 'splatfests-25', 'splatfests-50');
