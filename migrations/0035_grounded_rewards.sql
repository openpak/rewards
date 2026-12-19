-- Grounded (Switch) Rewards metrics and missions (openpak/prds#617).
-- Follows 0034_wave4b_ps3_x360_badges.sql (sort 3140..3163), using sort 3170..3177.
-- Note: game_sessions.grounded and first-session-grounded already exist from
-- migrations 0009_vendor_sessions.sql and 0027_wave2a_first_session_badges.sql.

INSERT INTO metrics (id, family, title, mode, daily_cap, max_delta, require_friend, points_per_unit) VALUES
 ('grounded_shared_worlds_created', 'grounded_shared_worlds_created', 'Grounded Shared Worlds created and saved', 'sum', 3, 1, false, 0),
 ('grounded_shared_worlds_shared', 'grounded_shared_worlds_shared', 'Grounded Shared Worlds shared with friends', 'sum', 10, 1, false, 0),
 ('grounded_playgrounds_published', 'grounded_playgrounds_published', 'Grounded Community Playgrounds published', 'sum', 5, 1, false, 0),
 ('grounded_playgrounds_downloaded', 'grounded_playgrounds_downloaded', 'Grounded Community Playgrounds downloaded', 'sum', 10, 1, false, 0),
 ('grounded_playgrounds_votes_given', 'grounded_playgrounds_votes_given', 'Grounded Community Playgrounds rated', 'sum', 20, 1, false, 0),
 ('grounded_playgrounds_upvotes_received', 'grounded_playgrounds_upvotes_received', 'Upvotes received on Grounded Community Playgrounds', 'sum', 20, 1, false, 1)
ON CONFLICT (id) DO NOTHING;

INSERT INTO missions (id, title, description, kind, metric, target, requires, reward_points, sort, active, auto_claim) VALUES
 ('grounded-coop-5', 'Backyard Squad: 5', 'Play 5 online co-op sessions in Grounded.', 'series', 'game_sessions.grounded', 5, 'first-session-grounded', 10, 3170, true, true),
 ('grounded-coop-25', 'Backyard Veterans: 25', 'Play 25 online co-op sessions in Grounded.', 'series', 'game_sessions.grounded', 25, 'grounded-coop-5', 25, 3171, true, true),
 ('grounded-shared-first', 'Shared Backyard', 'Create and save a Shared World in Grounded.', 'once', 'grounded_shared_worlds_created', 1, NULL, 10, 3172, true, true),
 ('grounded-shared-invite', 'Keys to the Yard', 'Share a Shared World with a friend in Grounded.', 'once', 'grounded_shared_worlds_shared', 1, NULL, 10, 3173, true, true),
 ('grounded-playground-publish', 'Playground Architect', 'Publish a Community Playground in Grounded.', 'once', 'grounded_playgrounds_published', 1, NULL, 15, 3174, true, true),
 ('grounded-playground-download-5', 'Playground Explorer', 'Download 5 Community Playgrounds created by other players in Grounded.', 'once', 'grounded_playgrounds_downloaded', 5, NULL, 10, 3175, true, true),
 ('grounded-playground-votes-5', 'Yard Critic', 'Rate 5 Community Playgrounds created by other players in Grounded.', 'once', 'grounded_playgrounds_votes_given', 5, NULL, 10, 3176, true, true),
 ('grounded-playground-upvotes-10', 'Community Favorite', 'Receive 10 upvotes from other players on your Grounded Playgrounds.', 'once', 'grounded_playgrounds_upvotes_received', 10, NULL, 25, 3177, true, true)
ON CONFLICT (id) DO NOTHING;
