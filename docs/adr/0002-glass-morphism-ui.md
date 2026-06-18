# ADR-0002: Glass morphism presentation layer

| Field | Value |
|-------|-------|
| status | accepted |
| date | 2026-06-18 |
| work_id | WR-003 |

## Context

WR-001 delivered a functional Material 3 card layout. Users expect a more polished, modern mobile aesthetic. Glass morphism (frosted translucent panels over a rich background) is a well-established Flutter pattern using `BackdropFilter` and requires no new dependencies.

## Decision

1. Adopt a **dark gradient backdrop** (`AppBackground`) with soft accent glow orbs so glass surfaces have visual depth.
2. Introduce a reusable **`GlassContainer`** widget: `ClipRRect` → `BackdropFilter` (σ≈16) → semi-transparent white gradient fill → 1px border → soft shadow.
3. Set **`scaffoldBackgroundColor: Colors.transparent`** and wrap screen bodies in `AppBackground`; use **`extendBodyBehindAppBar: true`** with frosted app bars.
4. Refresh **`AppTheme`** to a dark glass-friendly palette (emerald accent `#34D399`, `AppColors.onGlass` text hierarchy).
5. **No new pub dependencies** — blur via `dart:ui` `ImageFilter` only.
6. **Dark mode only** for v1; light mode deferred.

## Consequences

- **Positive:** Cohesive modern UI across home, detail, and async states without domain changes.
- **Positive:** Reusable `GlassContainer` reduces duplication; future screens inherit the pattern.
- **Positive:** Zero dependency footprint; no asset pipeline changes.
- **Negative:** `BackdropFilter` has GPU cost on scroll — acceptable for today's match list size; revisit if list grows or perf regresses.
- **Negative:** Glass effect is subtle on solid-color screenshots; best seen on-device over gradient.

## References

- `work/feature/WR-003.md`
- `lib/presentation/widgets/glass_container.dart`
- `lib/presentation/widgets/app_background.dart`