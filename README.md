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

# Option B — edit the bundled template locally (do not commit real keys)
# Set CRICKET_API_KEY in .env.example, then:
flutter run
```

`.env.example` is bundled as a Flutter asset so analyze/build work on a fresh clone without a gitignored `.env` file.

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