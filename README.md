# ⚔ CyberQuest AI
### RPG Cybersecurity Learning Path Generator

A self-hosted RPG-style cybersecurity training engine powered by OpenRouter.

## Quick Start

### Requirements
- Node.js v22.5+ (uses the built-in SQLite module)

On Windows:
```bat
start.bat
```

On Linux/macOS:
```bash
chmod +x start.sh
./start.sh
```

For local testing, the OpenRouter key is hardcoded in `server.js`.

Then open http://localhost:3000, create an account, and choose your operative name and learning track.

## How It Works

1. Create an account with an email and password.
2. Create an operative and choose a learning track.
3. Generate missions, research independently, and take the 10-question multiple-choice validation quiz.
4. Earn XP and unlock harder missions and boss quests.

Each level requires 100 XP. Scores of 80 or 100 pass and award XP; a score of 50 is partial, earns no XP, and keeps the current mission open for another submission. Failed missions also stay active. A player must pass or request a same-level reinforcement before another quest can be generated. Mission prompts use progressively stricter level bands: foundation (1–5), applied (6–10), intermediate (11–20), advanced (21–40), expert (41–60), specialist (61–80), and capstone (81–100). Repeat quests at the same level get distinct objectives, and the validator grades against the mission's level.


## Configuration

| Variable | Default | Description |
|----------|---------|-------------|
| `OPENROUTER_MODEL` | `meta-llama/llama-3.3-70b-instruct` | Model ID |
| `OPENROUTER_BASE` | `https://openrouter.ai/api/v1` | API base URL |
| `PORT` | `3000` | Server port |

Accounts, login sessions, and separate progress profiles for each learning track are stored in `data/cyberquest.sqlite`. Switching tracks loads that track's saved operative, missions, XP, and level; new tracks start their own Level 1 profile. Passwords are stored as salted PBKDF2 hashes. The first account created after upgrading imports any existing save in `data/player.json`.

## Privacy

Account and progress data stays local. Mission generation and mentor chat requests are sent to OpenRouter. There is no telemetry or cloud sync.

## License

MIT
# cyberquest
