# Changelog — rewards

`git log` stays the source of truth; this file is the readable summary.

## Unreleased

- Diablo II: Resurrected (Switch `v1.0.34.0`, `0100726014352000`) Rewards metrics, missions & profile titles (migration `0057_diablo_ii_resurrected_rewards.sql`, `openpak/prds#678`): added `d2r_party_sessions`, `d2r_bosses_slain`, `d2r_levels_gained`, and `d2r_acts_cleared` metrics, 8 auto-claim missions (`d2r-sessions-5`, `d2r-sessions-25`, `d2r-party-first`, `d2r-party-10`, `d2r-boss-first`, `d2r-boss-all`, `d2r-level-10`, `d2r-act-clear`), and 4 OpenPak profile titles (`title-d2r-rogue-wanderer`, `title-d2r-horadric-scholar`, `title-d2r-sanctuary-slayer`, `title-d2r-lord-of-destruction`).
- Dinkum (Switch `v1.0.7.13`, `0100A5A020D5E000`) Rewards metrics, missions, profile badge & titles (migration `0054_dinkum_rewards.sql`, `openpak/prds#673`): added `dinkum_islands_hosted`, `dinkum_full_island_party`, and `dinkum_islands_visited` distinct metrics, 7 auto-claim missions (`dinkum-coop-5`, `dinkum-coop-25`, `dinkum-host-first`, `dinkum-host-10`, `dinkum-full-party`, `dinkum-visit-3`, `dinkum-visit-10`), the `badge-dinkum-outback-pioneer` ("Outback Pioneer") mission badge, and 3 profile titles (`title-dinkum-bush-ranger`, `title-dinkum-island-mayor`, `title-dinkum-outback-legend`).
- Moving Out 2 (Switch `v1.3.315`, `010065D018172000`) Rewards metrics, missions & profile titles (migration `0055_moving_out_2_rewards.sql`, `openpak/prds#675`): added `moving_out_2_sessions_hosted` and `moving_out_2_full_crew` distinct metrics, 6 auto-claim missions (`moving-out-2-sessions-5`, `moving-out-2-sessions-25`, `moving-out-2-host-first`, `moving-out-2-host-10`, `moving-out-2-full-crew-first`, `moving-out-2-full-crew-5`), and 3 profile titles (`title-moving-out-2-mover`, `title-moving-out-2-captain`, `title-moving-out-2-dimension-hauler`).
- Crash Team Racing Nitro-Fueled (Switch `v1.0.15`, `0100F9F00C696000`) Rewards metrics, missions & profile titles (migration `0056_ctr_nitro_fueled_rewards.sql`, `openpak/prds#674`): added `ctr_matchmaking_sessions`, `ctr_private_sessions`, and `ctr_time_trials_submitted` distinct metrics, 8 auto-claim missions (`ctr-sessions-5`, `ctr-sessions-25`, `ctr-matchmaking-first`, `ctr-matchmaking-10`, `ctr-private-first`, `ctr-time-trial-first`, `ctr-time-trial-10`, `ctr-time-trial-25`), and 3 profile titles (`title-ctr-turbo-booster`, `title-ctr-blue-fire-ace`, `title-ctr-time-trial-champ`).
- Super Mario Bros. 35 (Switch `v1.0.2`, `0100277011F1A000`) Rewards metrics, missions, profile badges & titles (migration `0053_smb35_rewards.sql`, `openpak/prds#671`): added referee-verified metrics (`smb35_matches_completed`, `smb35_wins`, `smb35_top5_finishes`, `smb35_special_battles_played`, `smb35_coin_haul_1000`), 8 auto-claim missions (`smb35-matches-5`, `smb35-matches-25`, `smb35-top5-5`, `smb35-first-win`, `smb35-wins-10`, `smb35-special-first`, `smb35-special-5`, `smb35-coin-haul-1000`), 4 mission badges (`badge-smb35-winner`, `badge-smb35-champion`, `badge-smb35-special-contender`, `badge-smb35-coin-tycoon`), and 3 profile titles (`title-smb35-survivor`, `title-smb35-speedrunner`, `title-smb35-coin-hunter`).

- Super Mario Maker 2 (Switch `v3.0.3`, `01009B90006DC000`) Rewards metrics, missions, profile badges & titles (migration `0052_super_mario_maker_2_rewards.sql`, `openpak/prds#668`): added 11 metrics (`maker_courses_cleared`, `smm2_first_clears`, `smm2_world_records`, `smm2_likes_received`, `smm2_endless_clears`, `smm2_versus_wins`, `smm2_coop_clears`, `smm2_super_worlds_published`, `smm2_super_worlds_cleared`, `smm2_comments_posted`, `smm2_ninji_clears`), 20 auto-claim missions (`smm2-clear-1/25/100`, `smm2-first-clear-1/10`, `smm2-world-record-1/10`, `smm2-likes-1/25`, `smm2-endless-10/50`, `smm2-versus-win-1/25`, `smm2-coop-clear-1/25`, `smm2-world-publish-1`, `smm2-world-clear-1/5`, `smm2-comments-5`, `smm2-ninji-clear-1`), 6 original profile badges, and 3 profile titles.
- Risk of Rain Returns (Switch `v1.0.3`, `0100D1801A0F4000`) Rewards metrics, missions, profile badge & titles (migration `0051_risk_of_rain_returns_rewards.sql`, `openpak/prds#672`): added `rorr_quickplay_sessions`, `rorr_friends_sessions`, and `rorr_squad_sessions`, 8 auto-claim missions covering online co-op sessions (`rorr-sessions-5`, `rorr-sessions-25`), Quickplay (`rorr-quickplay-first`, `rorr-quickplay-10`), Friends lobbies (`rorr-friends-first`, `rorr-friends-10`), and full 4-player squads (`rorr-squad-first`, `rorr-squad-5`), the `badge-rorr-monsoon-veteran` ("Monsoon Veteran") mission badge, and 3 profile titles (`title-rorr-contact-light`, `title-rorr-petrichor-wanderer`, `title-rorr-providence-challenger`).
- ARMS (Switch `v5.5.1`, `01009B500007C000`) Rewards metrics, missions & profile titles (migration `0050_arms_rewards.sql`, `openpak/prds#667`): added mode-scoped session metrics (`arms_party_sessions`, `arms_ranked_sessions`, `arms_friend_sessions`), 9 auto-claim missions covering online sessions (`arms-sessions-5`, `arms-sessions-25`), Party Match (`arms-party-first`, `arms-party-10`), Ranked Match (`arms-ranked-first`, `arms-ranked-10`), Friends lobbies (`arms-friends-first`), and Party Crash bonus points (`arms-party-crash-points-500`, `arms-party-crash-points-2500`), plus 3 ARMS profile titles (`title-arms-spring-brawler`, `title-arms-grand-prix-champ`, `title-arms-party-crash-star`).
- Minecraft Legends (Switch `v1.18.19068.0`, `01007C6012CC8000`) Rewards metric, missions, profile badge & titles (migration `0049_minecraft_legends_rewards.sql`, `openpak/prds#648`): added `game_sessions.minecraft-legends`, 3 auto-claim missions (`first-session-minecraft-legends`, `minecraft-legends-sessions-5`, `minecraft-legends-sessions-25`), the `badge-minecraft-legends-champion` ("Overworld Banner Bearer") mission badge, and 2 profile titles (`title-minecraft-legends-hero`, `title-minecraft-legends-strategist`).
- Minecraft Bedrock full Rewards catalog & seasonal windows (migration `0048_minecraft_bedrock_full_catalog.sql`, `openpak/prds#625`): expanded from 6 starter cosmetics to 47 original OpenPak in-game Bedrock items across all 7 deliverable content types (12 Capes, 6 Skin Packs, 12 Character Creator Persona pieces across 8 slots, 5 Custom Emotes, 5 Resource Packs, 4 Playable World Templates, 3 Behavior Add-Ons), added 4 mission-linked Minecraft profile badges (`badge-minecraft-world-host`, `badge-minecraft-crafting-party`, `badge-minecraft-photographer`, `badge-minecraft-veteran`) + 2 purchasable profile titles (`title-minecraft-architect`, `title-minecraft-explorer`), and gated all 10 seasonal items to recurring annual UTC `MM-DD` windows (Winter `12-01`..`02-28`, Spring `03-01`..`05-31`, Summer `06-01`..`08-31`, Autumn `09-01`..`11-30`).
- Minecraft Dungeons seasonal shop windows (migration `0047_minecraft_dungeons_seasonal_windows.sql`, `openpak/prds#639`): gated Halloween (`10-01`..`11-05`: Spooky Fall items + `Spooky` + `Zombified Shuffle`), Winter (`12-01`..`01-05`: `Snow Shapes` + `Wraith's Rising`), and May Anniversary (`05-15`..`06-05`: `Birthday Cape`, `Gift Wrap Cape`, `Baby Moobloom`) cosmetics so each appears only during its matching annual window.
- Minecraft Dungeons complete 214-item Rewards catalog (migration `0046_minecraft_dungeons_full_catalog.sql`, `openpak/prds#639`): upgraded all 61 existing items to their exact official localized names and descriptions from Switch `v1.17.0.0` `Game.locres` and added the remaining 153 verified deliverable `game_dungeons_*` cosmetics (13 Capes, 42 Pets, 30 Hero Skins, 45 Emotes, 84 Flairs total).
- Minecraft Dungeons (Switch `v1.17.0.0`) Rewards metrics, missions & in-game cosmetics (migration `0045_minecraft_dungeons_rewards.sql`, `openpak/prds#638`): added `mcd1_trials_completed`, `mcd1_coop_sessions`, `mcd1_rewards_claimed`, `mcd1_adventure_points`, and `mcd1_cloud_uploads` metrics, 11 auto-claim missions (`mcd1-sessions-5/25` chained from `first-session-minecraft-dungeons`, `mcd1-trial-first/5/15`, `mcd1-coop-first/5`, `mcd1-cloud-hero`, `mcd1-reward-claim`, `mcd1-ap-1000/5000`), and 61 verified deliverable `game_cosmetic` items (`game_id='minecraft-dungeons'`, `license='game-native'`, 13 Capes, 18 Pets, 12 Hero Skins, 9 Emotes, and 9 Flairs, with Halloween `10-01`..`11-05` seasonal windows on Spooky Fall items) delivered automatically via `dungeonsd`.
- Minecraft Dungeons II (Switch `v1.2.2.0`) Rewards metrics, missions & in-game cosmetics (migration `0044_minecraft_dungeons_2_rewards.sql`, `openpak/prds#632`): added `game_sessions.minecraft-dungeons-2`, `mcd2_characters_created`, `mcd2_characters_synced`, `mcd2_parties_formed`, `mcd2_coop_sessions`, and `mcd2_codes_claimed` metrics, 11 auto-claim missions (`first-session-minecraft-dungeons-2`, `mcd2-sessions-5/25`, `mcd2-hero-first/3`, `mcd2-cloud-sync`, `mcd2-party-first/5`, `mcd2-code-claim`), and 21 verified deliverable `game_cosmetic` items (`game_id='minecraft-dungeons-2'`, `license='game-native'`, 9 Capes, 4 Pets, and 8 Unlockable Hero Skins) delivered automatically via `dungeonsd`.
- Recurring seasonal shop windows (migration `0043_seasonal_windows.sql`, `openpak/prds#628`): added `season_start` / `season_end` (`MM-DD` UTC inclusive, supporting year-wrapping windows like `12-01`..`01-05`) on `items`, enforced in `Item.onSale` (catalog, in-game shops, and redemption) and reflected in `limited: true`, supported in admin item upsert and game catalog import, and tagged 507 seasonal/holiday game cosmetics across Fall Guys, Super Animal Royale, Don't Starve Together, Astroneer, Splatoon 2, Splatoon 3, and Among Us so off-season items stay off sale until their annual window.
- Hello Kitty Island Adventure (Switch `v3.1.8`) Rewards metrics, missions & in-game cosmetic items (migration `0042_hello_kitty_island_adventure_rewards.sql`): added `hkia_sessions_hosted` and `hkia_sessions_visited` distinct metrics, 6 auto-claim missions covering online multiplayer milestones (`hkia-coop-5`, `hkia-coop-25`), hosting island visits (`hkia-host-first`, `hkia-host-10`), and visiting friends' islands (`hkia-visit-first`, `hkia-visit-10`), plus 12 verified base-game `game_cosmetic` items (`game_id='hello-kitty-island-adventure'`, `license='game-native'`, slots `furniture`, `decor`, `outfit`) redeemable in-game via one-time `S1` Support Codes.
- Minecraft Bedrock (Switch `v1.26.71+`) Rewards metrics, missions & original Dressing Room cosmetics (migration `0041_minecraft_bedrock_rewards.sql`, `openpak/prds#625`): added `minecraft_worlds_hosted`, `minecraft_4p_sessions`, `minecraft_gallery_uploads`, and `minecraft_featured_server_joins` metrics, 8 auto-claim missions (`minecraft-coop-5/25`, `minecraft-host-first/10`, `minecraft-4p-world`, `minecraft-gallery-first/5`, `minecraft-featured-join`), and 6 original OpenPak `game_cosmetic` items (`game_id='minecraft'`, `license='openpak-original'`, `origin='openpak'`): 5 Capes (`persona_capes`) and the Explorers Skin Pack (`skin_pack`) delivered dynamically by `bedrockd`.
- Don't Starve Together (Switch) Rewards metrics & missions (migration `0040_dont_starve_together_rewards.sql`, `openpak/prds#626`): added `dst_sessions_hosted`, `dst_party_sessions`, `dst_seasons_played`, and `dst_caves_sessions` distinct metrics, plus 8 auto-claim missions covering co-op session milestones (`dst-coop-5`, `dst-coop-25`), hosting (`dst-host-first`, `dst-host-10`), 4+ player groups (`dst-squad-4`), playing across seasons (`dst-seasons-2`, `dst-seasons-4`), and Caves sessions (`dst-caves-first`).
- Human: Fall Flat (Switch) Rewards metrics & missions (migration `0039_human_fall_flat_rewards.sql`): added `human_fall_flat_sessions_hosted`, `human_fall_flat_party_sessions`, `human_fall_flat_full_house`, and `human_fall_flat_levels_played` distinct metrics, plus 8 auto-claim missions covering co-op session milestones (`human-fall-flat-coop-5`, `human-fall-flat-coop-25`), hosting (`human-fall-flat-host-first`, `human-fall-flat-host-10`), 4+ player squads (`human-fall-flat-squad-4`), full 8-player lobbies (`human-fall-flat-full-house`), and playing distinct levels online (`human-fall-flat-levels-3`, `human-fall-flat-levels-10`).
- PlateUp! (Switch) Rewards metric & missions (migration `0038_plateup_rewards.sql`): added `leaderboard_new_best.plateup` (family `leaderboard_new_best`), plus 5 auto-claim missions covering online co-op milestones (`plateup-coop-5`, `plateup-coop-25`) and weekly speedrun leaderboard records (`plateup-speedrun-first`, `plateup-speedrun-5`, `plateup-speedrun-20`).
- Outbound (Switch) Rewards metrics & missions (migration `0037_outbound_rewards.sql`): added `outbound_sessions_hosted`, `outbound_full_convoy`, and `outbound_biomes_visited` distinct metrics, plus 7 auto-claim missions covering co-op session milestones (`outbound-coop-5`, `outbound-coop-25`), hosting (`outbound-host-first`, `outbound-host-10`), 4-player convoys (`outbound-full-convoy`), and exploring regions online (`outbound-biomes-2`, `outbound-biomes-4`).
- Grounded (Switch) Rewards metrics & missions (migration `0035_grounded_rewards.sql`, `openpak/prds#617`): added `grounded_shared_worlds_created`, `grounded_shared_worlds_shared`, `grounded_playgrounds_published`, `grounded_playgrounds_downloaded`, `grounded_playgrounds_votes_given`, and `grounded_playgrounds_upvotes_received` (1 pt/upvote, daily cap 20), plus 8 auto-claim missions covering co-op session milestones (`grounded-coop-5`, `grounded-coop-25`), Shared Worlds, and Community Playgrounds.
- Splatoon 3 Rewards metrics, missions & GesoTown gear catalog (migration `0033_splatoon3_rewards.sql`, `openpak/prds#616`): restored `splatoon-first-s3` (`turf_sessions.s3`), added `splatoon3_battles` (1 pt/battle, daily cap 20), `splatoon3_coop_shifts` (1 pt/shift, daily cap 20), `splatoon3_special_fest_wins` (5 pts/win, daily cap 10), `splatoon3_replays_shared`, `splatoon3_plaza_posts`, `splatoon3_ikasu_given`, and `splatoon3_gesotown_pickups` metrics with auto-claim missions, plus 9 `game_cosmetic` (`game_id='splatoon-3'`) Murch/Spyke-deliverable gear items redeemable with OpenPak Rewards points.
- Splatoon 2 Rewards gear & battle metrics (migration `0032_splatoon2_gear_and_metrics.sql`, `openpak/prds#613`): added `splatoon2_battles` (1 pt/battle, daily cap 20) and `splatoon2_anemo_pickups` metrics, auto-claim missions (`splatoon2-anemo-first`, `splatoon2-battles-10/50/250`), and 9 `game_cosmetic` (`game_id='splatoon-2'`) Murch-deliverable gear items redeemable with OpenPak Rewards points.

## v0.35.1 — 2026-12-17

- Fetch per-namespace play histories concurrently per account in `accrual.Poller`, skip `Accrue` when a namespace returns no titles, skip `refreshMissions` in `Store.Accrue` when no play cursor changed and no history was paid, and guard `mission_progress` upserts with `WHERE ... IS DISTINCT FROM` to eliminate no-op WAL writes and cut accrual tick duration and Postgres load (prds#574).

## v0.33.1 — 2026-12-14

- Handle termination during service restarts. Allow active requests up to six seconds to finish. Long-lived connections can close at the deadline.

## v0.32.0 — 2026-12-14
- Live-event metrics & Weekend Cup badge activation (migration `0022_live_events.sql`):
  - Added metrics `s3_big_run_shifts`, `s3_eggstra_work_shifts`, `s3_challenge_matches`, `arms_party_crash_joined`, `arms_party_crash_points`, and `tetris99_maximus_cups_joined`.
  - Activated the seeded `kart-tournaments-1`, `kart-tournaments-5`, `kart-tournaments-10`, `kart-tournaments-25`, `kart-tournaments-50`, and `kart-tournaments-100` missions.

## v0.29.0 — 2026-12-14
- Splatfest integration (`openpak/prds#274`): added `splatfest_matches.s1`/`.s2`/`.s3` sum metrics, activated `splatfests-1`..`50` missions (migration `0020_splatfest_rewards.sql`), and added network `identities` lookup support (`namespace` + `subject`) to `POST /internal/v1/admin/grants`.

## v0.27.4 — 2026-12-01

- Migration `0019_wiiu_3ds_leaderboard_metrics.sql` (`openpak/prds#70`): define `leaderboard_new_best.<title>` for the 19 Wii U / 3DS NEX titles backed by core leaderboards (`NEX_CORE_STORAGE=rankings`), so new personal best events from `leaderboards` are no longer rejected as unknown metrics.

## v0.27.3 — 2026-11-09

- Card #170: when the core's play total for a title falls (it dropped time it once reported, e.g. a running session that expired unclosed), the cursor's `counted_seconds` is pulled down to the new total. Points already paid stay paid; the cursor just never claims more seconds than the core's history holds (dedup-check: a cache never leads the core).

## v0.27.2 -- 2026-11-06

- Card #150: tests only. `TestDSTWholeCatalogueFollowsTheGamesRules` (set `REWARDS_DST_CATALOG` to klei `tools/catalog/dst-packs-import.json`) activates every chest, buys all 481 in dependency order under the requirement rule, and checks the inventory.

## v0.27.0 — 2026-11-06
- Card #150: the game's own purchase rules. A game item carries `grants` (the in-game keys owning it gives: a DST chest's skins) and `requires` (keys the buyer must already hold: a chest with Wanda skins needs Wanda, as in the game's Shop). `Redeem` refuses with 409 `requires` until the buyer owns an item whose `game_ref` or `grants` holds each key; the shop list marks such items `locked` for that player. The admin import accepts `grants` and `requires`. Items whose origin is `event` can never be activated: what the game hands out by playing is not sold. Migration 0018.

## v0.26.0 — 2026-11-06
- Cards #141/#148 (owner rule 2026-11-06): every game item has its own picture. A game cosmetic cannot go active without a preview in the ledger (`item_assets`, role `preview`); the art for the 806 DST items found in the game files is imported as data, not by this code.

## v0.25.0 — 2026-11-06
- Card #148: adapter shop items carry `item` (the ledger item id) and `art` (the item has preview art, served at `GET /v1/items/{item}/preview`), so a console shop can show each pack's own picture.

## v0.24.0 — 2026-11-06
- Card #148: `GET /internal/v1/adapter/shop` without `game` lists every game's items on sale (each item now carries `game`), so a console shop can show game cosmetics next to its homebrew. Same ledger, points only.

## v0.23.0 — 2026-11-05
- Card #141: a game's own shop sells for points through the same ledger. `GET /internal/v1/adapter/shop?game=&namespace=&subject=` lists the items on sale (active, deliverable, priced) with the player's points; `POST /internal/v1/adapter/redeem {namespace, subject, game, game_ref, expected_price?, trans_id?}` buys one (events key): 402 `insufficient` with the balance, 409 `price_mismatch` / `owned` / `not_for_sale`, 404 unlinked; a retried `trans_id` is charged once. The inventory answer carries the player's `balance`.

## v0.22.0 — 2026-11-05
- Card #141: a game server reads a player's game inventory with the events key it already holds and names the player by network identity: `GET /internal/v1/adapter/inventory?namespace=switch&subject=<BAAS id>&game=dst` (resolved through the account core, cached 10 min like events; an unlinked identity owns nothing) and `PUT /internal/v1/adapter/equipped` takes the same. The inventory answers the resolved `account` so the adapter can drop its cache on `entitlement_changed`. The website's internal key still works on both routes.

## v0.21.0 — 2026-11-05
- Card #141 phase 2: every change to a player's game cosmetics (grant, buy, revoke, equip, freeze, deliverable) is written to `game_outbox` (migration 0017, erased with the account) in the same transaction and announced on the account core stream as `entitlement_changed` (subject = game id; account v0.24.0). Drained every 2 s; removed only after the core accepted it.

## v0.20.0 — 2026-11-05
- Card #141 phase 1 (game cosmetics core, migration 0016): item kind `game_cosmetic`, licence `game-native`, `game_items` (game, in-game id, slot, rarity, origin, deliverable), `game_equipped`, `game_rev`; redemption source `event`.
  Catalogue import, deliverable gate for going live, base set, adapter inventory (ETag on a per-account revision) and equip routes, revoke clears game slots, frozen accounts get the base set only. Erasure covers the new tables.

## v0.19.0 — 2026-11-05
- Card #131 phase 9, owner decision: the 20-title cap is lifted. History asks the core for every title (`limit = -1`, account v0.23.0). Titles that were hidden
  by the cap get a play_cursor row on first sight and are paid once through the normal history rule (`payHistory`); titles already counted keep their cursor
  and are not paid again. A second or later `history` payment carries a ledger `ref` naming it a catch-up. No ledger row is written by hand.
- Cursors stay fresh because every title is now returned each tick, so the 180-day stale purge cannot drop a counted title and re-pay it.

## v0.18.0 — 2026-11-05
- Card #131 phase 9 (playtime exists once): documented that `play_cursor`/`activity` are a cache of the core, not a second measurement
  (`total_seconds` is overwritten from the core's GetPlayHistory every tick; no other writer). New consistency check at boot (+10 min) and
  every 24 h: logs `playtime consistency: accounts titles missing differing max_diff_seconds` (counts only). New test that Purge covers every
  table with an account_id (audit excepted). Known gap, not changed: the core caps GetPlayHistory at 20 titles per namespace, so older titles
  never reach the cache (counted as `missing`).

## v0.17.0 — 2026-11-05
- Migration 0015 (card #132): `game_sessions.call-of-duty-modern-warfare-3` (PS3, reported by demonware under the `np` namespace; the existing
  `np` network mapping and link resolution already cover that namespace).

## v0.16.0 — 2026-11-04
- Card #85 (database only): reward artwork bytes live in Postgres (`asset_blobs`, migration 0014, keyed by sha256); serving reads from the database.
  Start-up imports any file in `REWARDS_ASSET_DIR` not yet in the table (counts logged, files never deleted).

## v0.15.0 — 2026-11-04
- Migration 0013: `leaderboard_new_best.<title>` for the 33 PS3 boards (29 titles plus the EU/JP regions of Demon's Souls and Armored Core V), the 30 Xbox 360 titles
  (`x360:<title id>`) and `mario-kart-wii`.

## v0.14.0 — 2026-11-04
- Migration 0012 (card #63): `leaderboard_new_best.<title>` for the 24 switch-nex Ranking/Ranking2 titles (Castle Crashers Remastered, Monopoly, TMNT Shredder's Revenge,
  Pac-Man 99, Mario Party Superstars, Mario Golf Super Rush, ARMS, SMB35, Mario Tennis Aces, Animal Crossing NH, Luigi's Mansion 3, Mario Strikers, Minecraft, Splatoon 2,
  Super Mario Maker 2, Super Mario Odyssey, Smash Ultimate, 3D World + Bowser's Fury, Kirby's Dream Buffet, Clubhouse Games 51, Risk of Rain 1/Returns/2, Don't Starve Together).

## v0.13.0 — 2026-11-04
- Migration 0011 (card #67): metric families `leaderboard_new_best` and `achievement_unlocked`, one `<family>.<title>` metric per
  title (mode sum, delta 1) as titles start emitting, matching what the core leaderboards and achievements services send.
  First rows: `leaderboard_new_best.terraria`, `leaderboard_new_best.mario-kart-8-deluxe`, `achievement_unlocked.terraria`.
  Add a row per title in a new migration; an undefined title is rejected as an unknown metric.

## v0.12.0 — 2026-11-03
- Per-request logging: one slog line per HTTP request (method, path, status, ms) on stderr via internal/httplog. Query strings, headers and bodies are never logged; /healthz and /metrics are skipped.

## 0.11.0

- Migration 0010 (card #80): three metric families for ladders that span games. `sports_sessions` (ARMS, Mario Tennis Aces,
  Mario Strikers: Battle League, Mario Golf: Super Rush), `royale_sessions` (Super Mario Bros. 35, Pac-Man 99) and
  `hunt_sessions` (the Monster Hunter games on Wii U, 3DS and Switch). Members keep their `game_sessions.<game>` ids, only
  the family moves. New metric `game_sessions.monster-hunter-generations-ultimate`.

## 0.10.0

- Migration 0009: `game_sessions.<game>` for the vendor-hosted Switch titles (Outbound, Moving Out 1 and 2, We Were
  Here, Stumble Guys, Among Us, Fall Guys, Diablo II: Resurrected, Diablo III, Crash Team Racing Nitro-Fueled,
  DOOM + DOOM II, Northgard, TMNT Shredder's Revenge, PvZ Battle for Neighborville, Brawlhalla, Unrailed!, Super
  Animal Royale, Grounded, Hello Kitty Island Adventure, Black Ice; Core Keeper, Don't Starve Together and Gang
  Beasts already exist), plus `spelunky2_daily_runs` and `spelunky2_ranked_runs` (card #78).

## 0.9.0

- Migration 0008: 16 new `game_sessions.<game>` metrics for the Switch NPLN titles (npln 0.11.0): Stardew Valley,
  Super Mario Bros. Wonder, Human: Fall Flat, PlateUp!, Dinkum, Core Keeper, Go-Go Town!, Bayonetta 3, Pokemon
  Scarlet/Violet, Pokemon Legends: Arceus, Super Mario Party Jamboree, Monster Hunter Rise, Hamster Playground,
  Wavecade, Endless Ocean Luminous, MGS Peace Walker. Terraria reuses the existing id.

## 0.8.0

- Migration 0007. History also counts online sessions (`play_cursor.history_sessions`, the cursor's sessions that no
  activity row holds) and play days (`history_days`, filled once per account from the new account core RPC
  `Sessions.GetPlayDays`, account-api v0.1.1, with the account's first sight as the cutoff). The all-time `sessions`
  and `play_days` metrics include them (days are the union with activity, so none counts twice); daily and weekly
  periods never read them. No extra points.

## 0.7.0

- Play from before Rewards first saw an account now counts, once (owner, 2026-11-03). Migration 0006 keeps each
  cursor's history (`history_seconds`, `history_done`). It adds to lifetime play (hours missions) and to the
  all-time titles/networks/play-seconds metrics, and pays `floor(seconds / SecondsPerPoint)` as ONE ledger entry
  (source `history`, no daily cap). It writes no `activity` rows, so play days and daily/weekly missions are untouched.
- Runs at start for existing accounts (`SettleAllHistory`, idempotent, skips frozen and paused) and at first sight
  for new ones, through the same `payHistory`.

## 0.6.0

- Migration 0005: 65 `game_sessions.<game>` metrics (family `game_sessions`, distinct, cap 40) for every title whose
  server reports online sessions: the Switch NEX titles (switch-nex 0.10.0) and the Wii U/3DS NEX titles (nex 1.5.0).
  No mission uses them yet.

## 0.5.0

- Migration 0004: metric `turf_sessions.s3` (Splatoon 3 online sessions, family `turf_sessions`), sent by npln.
- Docs: Mario Kart Wii and DS sessions have a source (`wfc-qr2`); WFC identities are console user ids.

## 0.4.1

- Friends missions count every accepted friend, not only friends who have played.
- A friend pays its points at once, with no play needed (`FriendMinSeconds` is now 0); the lifetime cap of 10 paid
  friends stays, and a frozen or paused friend still pays nothing.
- At start the service settles every friendship the rules now pay but nothing has paid yet.

## 0.4.0

- `GET /v1/catalog?upcoming=1` (and `/v1/me/catalog?upcoming=1`, which leaves out what the account owns) lists
  active, priced items whose sale starts in the future, soonest first, with `available_from`. An item whose
  `available_until` has passed is never listed. Buying them stays closed until their date.

## 0.3.1

- Kart, Turf and Brawl ladders, per-game firsts and Collectors now count online sessions per game
  (`kart_sessions.*`, `turf_sessions.*`, `brawl_sessions.*`, distinct by session id) instead of finished
  races. The `*_completed.*` metrics are removed. Splatoon 3 has no metric; the Splatoon Collector needs two games.

## 0.3.0

- OpenVerse activity posts: when an account receives a badge (shop purchase, mission reward, admin or event grant),
  the service tells OpenVerse (`POST /internal/v1/activity`), fire and forget with retries. OpenVerse only posts for
  players who opted in. Off unless `REWARDS_VERSE_URL` and `REWARDS_VERSE_KEY` are set.

## 0.2.1

- An event with no `delta` counts as one.

## 0.2.0

- Ladder badges: a metric registry and per-account counts fed only by game servers through
  `POST /internal/v1/events` (idempotent by event id, batched, network identities resolved through the
  account core's links), `sum` and `distinct` metrics, per-game metrics that sum into a family, and
  `family_games:` for Collector badges.
- Daily cap per metric and account: events over it are held, a `metric-cap:` flag is raised, an admin
  releases or discards them.
- 91 ladder, per-game and Collector missions seeded **inactive** (docs/metrics.md).
- Admin grant API for event and supporter items (account ids or handles), audited and idempotent.
- `GET /v1/metrics`, `GET /v1/me/metrics`; a claim now refreshes the next ladder tier.
- Optional `REWARDS_EVENTS_KEY` so game servers do not hold the website key.

## 0.1.0

- First release: point accrual from the account core's server-side play history with daily,
  per-title and elapsed-time limits; check-in, new-title and friend bonuses; missions (daily,
  weekly, once, series) with explicit claims; the catalogue, redemption, inventory, equip and
  showcase; adapter entitlement reads; internal admin API (items, assets, missions, adjust,
  freeze, revoke, flags, audit, stats); erase and pause for privacy.
