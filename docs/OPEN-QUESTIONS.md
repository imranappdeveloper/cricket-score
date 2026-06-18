# Open questions

Deferred during kickoff grill — resolve before or during discovery.

| # | Question | Notes |
|---|----------|-------|
| 1 | ~~Which free cricket API provider?~~ | **Resolved (discovery):** [CricketData.org](https://cricketdata.org/) / `api.cricapi.com` — free tier 100 hits/day. |
| 2 | ~~Refresh strategy for live scores?~~ | **Resolved (discovery):** Pull-to-refresh + auto-poll every 3 min on live match detail only; use `cricScore` bulk endpoint to conserve quota. |
| 3 | Commercial use? | If the app ships to app stores with ads or paid features, confirm API license allows it. |