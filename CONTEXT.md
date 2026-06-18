# cricket-score

A Flutter mobile app for casual cricket fans to browse today's live and upcoming matches and view current scores in a polished UI, powered by a third-party cricket data API.

## Language

**Live score**:
The current state of an in-progress cricket match — runs, wickets, overs, and which teams are batting/bowling.
_Avoid_: Scorecard (reserved for full post-match detail)

**Match**:
A single cricket fixture between two teams, identified by the third-party API.
_Avoid_: Game

**Fixture**:
A scheduled match that has not started yet; shown alongside live matches on the home screen.
_Avoid_: Game, event

**Innings**:
One team's batting turn within a match; the live score reflects the active innings.
_Avoid_: Round, period

**Series**:
A named competition or tour grouping multiple matches (e.g. IPL, Test series).
_Avoid_: Tournament (unless the API uses that label), league

**Scorecard**:
Post-match or detailed per-player breakdown — out of MVP scope; reserved for a later version.
_Avoid_: Live score

**Country**:
A cricket-playing nation used to filter the home match list (e.g. India, Australia). The selector shows a curated set of nations plus **All**; filtering matches where the nation appears in teams, match name, or series.
_Avoid_: Region, locale