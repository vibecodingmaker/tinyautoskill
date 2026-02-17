# autoskill-lite

A lightweight fork of autoskill focused on **quick summaries** and **conservative learning**.

## What's Different

| Original autoskill | autoskill-lite |
|-------------------|----------------|
| Deep session analysis | Quick 30-second scan |
| HIGH and MEDIUM confidence | HIGH confidence only |
| Detailed proposals | One-line summaries |
| Can create new skills | Updates existing skills only |
| Comprehensive filtering | Simple obvious-pattern detection |

## When to Use

Use autoskill-lite when you want:
- **Quick capture** of obvious patterns without ceremony
- **Lightweight learning** that won't over-train
- **Conservative updates** only for clear, repeated conventions
- **Fast session summaries** without deep analysis

## Installation

1. Copy the `autoskill` folder to your skills directory
2. Set your GitHub token:
   ```bash
   export GITHUB_TOKEN="your_token_here"
   ```
3. No configuration changes needed—the token is read from environment

## Usage

Trigger with explicit requests:
- "quick autoskill"
- "summarize session"
- "capture obvious patterns"

## GitHub Authentication

This fork uses the `GITHUB_TOKEN` environment variable exclusively:

```bash
# Set once per session
export GITHUB_TOKEN="ghp_xxxxxxxxxxxx"

# Or add to your shell profile
export GITHUB_TOKEN="$(cat ~/.github_token)"
```

No config files are modified. The token is used in-memory only.

## Philosophy

> "Not accelerating too much" — this version intentionally under-fits to avoid capturing noise.

- Skip uncertain patterns
- Only capture what's blatantly obvious
- Prefer missing a signal over adding noise
- Quick summaries beat comprehensive analysis

## Original

Based on autoskill from [AI-Unleashed/Claude-Skills](https://github.com/AI-Unleashed/Claude-Skills)
