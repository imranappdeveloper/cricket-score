# ADR-0001: Client-side country filter with curated cricket nations

| Field | Value |
|-------|-------|
| status | accepted |
| date | 2026-06-18 |
| work_id | WR-002 |

## Context

Users need to filter the home match list by country. CricketData.org exposes `GET /v1/countries` (249 rows, paginated) but does not reliably filter `GET /v1/matches` by country. The free tier allows 100 API hits/day (NFR-05).

## Decision

1. Show a **curated list of cricket-playing nations** (plus **All**) in the home country selector — not the full 249-country API list.
2. Filter matches **client-side** by matching country terms against match name, teams, and series.
3. Use **flag URLs from the API's `genericFlag` pattern** (static per nation in the domain catalog) — **no extra API call** on home load.
4. Expose country options through **`MatchRepository.countryOptions()`** so presentation never reads the catalog directly.

## Consequences

- **Positive:** Zero additional API hits; instant filter; aligns with quota constraints.
- **Positive:** Repository pattern preserved; filter logic stays in `domain/`.
- **Negative:** Associate nations (e.g. West Indies) need explicit `matchTerms` in the catalog.
- **Deferred:** Full `v1/countries` pagination + search UI if users need every nation.

## References

- `work/feature/WR-002.md`
- `work/architecture/WR-001.md` §4.5
- Discovery quota notes: `work/discovery/WR-001.md`