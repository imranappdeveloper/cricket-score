# cricket-score

Flutter app for live cricket scores — free [CricketData.org](https://cricketdata.org/) API, Material 3 UI.

## Setup

1. Sign up at [cricketdata.org](https://cricketdata.org/) and copy your free API key.
2. Install dependencies:

```bash
flutter pub get
```

3. Run with your key (pick one):

```bash
# Option A — dart-define (recommended; key not written to disk)
flutter run --dart-define=CRICKET_API_KEY=your_key_here

# Option B — local .env file (recommended for daily dev; gitignored)
cp .env.example .env
# Edit .env and set your real CRICKET_API_KEY, then:
flutter run
```

The app loads `.env` first, then falls back to `.env.example` (placeholder key) on a fresh clone.

## Tests

```bash
flutter test
flutter analyze
```

## Project docs

| Path | Purpose |
|------|---------|
| `CONTEXT.md` | Domain glossary |
| `work/` | PRD, architecture, discovery artifacts |
| `AGENTS.md` | Agent instructions |