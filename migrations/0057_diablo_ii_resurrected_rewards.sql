-- Diablo II: Resurrected (Switch 0100726014352000) OpenPak Rewards
-- metrics, missions, and profile titles (openpak/prds#678).
-- Follows 0056_ctr_nitro_fueled_rewards.sql (sort 3360..3367), using sort 3370..3377.
-- Note: game_sessions.diablo-ii-resurrected and first-session-diablo-ii-resurrected
-- (rewarding badge-first-diablo-ii-resurrected, "Horadric Hero") already exist from
-- migrations 0009_vendor_sessions.sql and 0027_wave2a_first_session_badges.sql.
-- D2R has no in-game cosmetic store, so Rewards grants OpenPak profile titles and
-- milestone points only (no gameplay-affecting in-game items).

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('d2r_party_sessions', 'd2r_party_sessions', 'Diablo II: Resurrected online party sessions', 'distinct', 40, 1, false, 0),
 ('d2r_bosses_slain', 'd2r_bosses_slain', 'Distinct Diablo II: Resurrected Act bosses defeated online', 'distinct', 40, 1, false, 0),
 ('d2r_levels_gained', 'd2r_levels_gained', 'Diablo II: Resurrected online character levels gained', 'sum', 50, 5, false, 0),
 ('d2r_acts_cleared', 'd2r_acts_cleared', 'Distinct Diablo II: Resurrected Acts cleared online', 'distinct', 40, 1, false, 0)
ON CONFLICT (id) DO NOTHING;

INSERT INTO items (id, kind, name, description, price, platforms, limit_per_account, license, state) VALUES
 ('title-d2r-rogue-wanderer', 'title', 'Rogue Wanderer', 'Diablo II: Resurrected profile title for OpenPak.', 80, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-d2r-horadric-scholar', 'title', 'Horadric Scholar', 'Diablo II: Resurrected profile title for OpenPak.', 120, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-d2r-sanctuary-slayer', 'title', 'Sanctuary Slayer', 'Diablo II: Resurrected profile title for OpenPak.', 150, ARRAY['web', 'app'], 1, 'openpak-original', 'active'),
 ('title-d2r-lord-of-destruction', 'title', 'Lord of Destruction', 'Diablo II: Resurrected profile title for OpenPak.', 200, ARRAY['web', 'app'], 1, 'openpak-original', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, reward_item, sort, active, auto_claim) VALUES
 ('d2r-sessions-5', 'Sanctuary Regular: 5', 'Play 5 online co-op sessions in Diablo II: Resurrected.', 'series', 'game_sessions.diablo-ii-resurrected', 5, 'first-session-diablo-ii-resurrected', 10, NULL, 3370, true, true),
 ('d2r-sessions-25', 'Eternal Wanderer: 25', 'Play 25 online co-op sessions in Diablo II: Resurrected.', 'series', 'game_sessions.diablo-ii-resurrected', 25, 'd2r-sessions-5', 25, NULL, 3371, true, true),
 ('d2r-party-first', 'Fellowship of Sanctuary', 'Join an active party in a Diablo II: Resurrected online game.', 'once', 'd2r_party_sessions', 1, NULL, 10, NULL, 3372, true, true),
 ('d2r-party-10', 'Party Veteran: 10', 'Play 10 online party sessions in Diablo II: Resurrected.', 'series', 'd2r_party_sessions', 10, 'd2r-party-first', 20, NULL, 3373, true, true),
 ('d2r-boss-first', 'Evil Vanquished', 'Defeat an Act boss online in Diablo II: Resurrected.', 'once', 'd2r_bosses_slain', 1, NULL, 10, NULL, 3374, true, true),
 ('d2r-boss-all', 'Prime Evil Hunter: 5', 'Defeat all 5 Act bosses online in Diablo II: Resurrected.', 'series', 'd2r_bosses_slain', 5, 'd2r-boss-first', 30, NULL, 3375, true, true),
 ('d2r-level-10', 'Rising Hero: 10 Levels', 'Gain 10 character levels online in Diablo II: Resurrected.', 'once', 'd2r_levels_gained', 10, NULL, 15, NULL, 3376, true, true),
 ('d2r-act-clear', 'Act Conqueror', 'Complete an Act online in Diablo II: Resurrected.', 'once', 'd2r_acts_cleared', 1, NULL, 15, NULL, 3377, true, true)
ON CONFLICT (id) DO NOTHING;
