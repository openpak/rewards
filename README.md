# Rewards Server

OpenPak's points, missions and reward shop, in the style of My Nintendo / Club Nintendo.

| | |
| --- | --- |
| Network | Console-neutral: Switch, Wii U/3DS, Wii/DS, PS3, Xbox 360, Xbox |
| Role | Point accrual from server-side play, missions, reward catalogue, redemption, entitlements for platform adapters |
| Depends on | [`account`](https://github.com/openpak/account) (gRPC and HTTP), PostgreSQL |
| Image | `ghcr.io/openpak/rewards` |
| Licence | AGPL-3.0-only (code); reward artwork is not part of this repository |

## What it serves

| Endpoint | What |
| --- | --- |
| HTTP, port 20180, `/v1` | Website and app: balance, missions, shop, inventory, equip. A signed-in user presents their account-core session as `Authorization: Bearer`; the catalogue and previews are anonymous |
| HTTP, port 20180, `/internal/v1` | Private network only: adapter entitlement reads, optional companion summaries and confirmed mission claims, showcase, and the admin API for the website's `/admin`. Not routed publicly |
| `GET /healthz` | open |

Play time is read only from the account core's own session records. Nothing a console, an app or a
browser claims is ever worth a point. See [Design](docs/design.md) for the rules and limits.

## Run

```sh
cp example.env .env   # fill in; secrets as *_FILE
go run ./cmd/rewards
```

## Docs

- [API](docs/api.md): the reference for the website and app
- [Design](docs/design.md): rules, anti-abuse limits, data model, privacy
- [Deploy](docs/deploy.md)

## Local testing and contributing

Run the clean-checkout check without owner credentials or production access:

```sh
GOWORK=off go vet ./... && GOWORK=off go test -race ./...
```

Use `example.env` and a throwaway local PostgreSQL for local runs.

- **Quickstart & starter tasks:** [Repository quickstarts](https://docs.openpak.org/contributors/quickstarts/) · [Contributor backlog](https://docs.openpak.org/contributors/backlog/) · [Ports](https://docs.openpak.org/contributors/ports/)
- **Owner & triage:** `core` team · [Issues](https://github.com/openpak/rewards/issues) · [CONTRIBUTING.md](https://github.com/openpak/.github/blob/main/CONTRIBUTING.md) · [SECURITY.md](https://github.com/openpak/.github/blob/main/SECURITY.md)

## Licence

AGPL-3.0-only. See [LICENSE](LICENSE).

## Shared game wallet

Game servers can report activity, read a shared points balance, deliver
cosmetics and sell them through the adapter API. Configure automatic payout
per mission. See [wallet integration](docs/api.md#shared-wallet-for-games).

Migration 0023 enables one automatic five-point first session per supported
title and the existing Maker play and upload tiers. It preserves prior claims.
Migration 0024 extends that first-session award to Stumble Guys (Photon) and
Fall Guys (roundd). Each requires a qualifying multiplayer session. Login,
matchmaking and wallet requests alone earn nothing.
Migration 0025 adds PICO PARK and Mario Party Superstars (Switch NEX)
and a single shared mission for Pokémon Scarlet and Pokémon Violet (NPLN).
Each awards five points once per account. The default threshold is three
continuous minutes in the same online session with another player.

Migration 0026 enables automatic claims for Super Smash Bros. Ultimate
(`smash-first-ult`), adds session metrics for Minecraft Dungeons and Super
Mario Odyssey, and adds automatic five-point first-session missions for 16
additional Switch titles (`first-session-streets-of-rage-4` through
`first-session-kirbys-dream-buffet`).

Migration 0027 adds automatic five-point first-session missions for 19 Wave 2A
Switch titles (`first-session-astroneer` through
`first-session-lethal-league-blaze`).

An account with qualifying history can receive outstanding points at the next
mission refresh. Replaying a session never duplicates its award. See the
[player guide](https://docs.openpak.org/players/account/#shared-rewards-points)
for the titles. Keep the same IDs and auto-claim flags on catalogue imports.

### Optional Discord link bonus

The website calls `POST /internal/v1/accounts/{id}/discord-link` using X-Internal-Key after a successful Discord OAuth link or authenticated role save. The only body field is `subject_hash`, a lowercase SHA-256 digest of `openpak:discord-link:v1:` followed by the decimal Discord user ID. Never send a username, access token or raw Discord ID. This endpoint trusts the internal caller to verify the link.

Migration 0058 records the claim in the same transaction as the five-point discord_link ledger credit. Uniqueness covers each account and each Discord subject. Replays, paused or frozen accounts return 204 without another credit. Saving choices retries transient failures. Unlinking retains the claim and account erasure deletes it. A fresh database also tolerates catalogues without the optional royale-first-smb35 predecessor in migration 0053.

Run database tests serially with `GOWORK=off go test -p 1 ./...` and REWARDS_TEST_DATABASE_URL pointing at a disposable database. Tests recreate the public schema.
