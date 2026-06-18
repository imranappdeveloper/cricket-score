# cricket-score

Flutter app for live cricket scores — free [CricketData.org](https://cricketdata.org/) API, Material 3 UI.

## Setup

1. Sign up at [cricketdata.org](https://cricketdata.org/) and copy your free API key.
2. Copy `.env.example` to `.env` and set your key:

```bash
cp .env.example .env
# Edit .env: CRICKET_API_KEY=your_key_here
```

3. Install dependencies and run:

```bash
flutter pub get
flutter run
```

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