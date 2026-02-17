---
name: autoskill-lite
description: Quick session summary tool that captures only the most obvious patterns and corrections. Use for lightweight learning without deep analysis. Minimal, conservative updates to Skills.
license: Complete terms in LICENSE.txt
---

A lightweight learning tool that captures only clear, repeated patterns from sessions. Focuses on **quick summaries** rather than comprehensive analysis. Conservative by design—only HIGH confidence signals are captured.

## When to activate

Trigger only on explicit request:
- "quick autoskill", "summarize session", "brief learn"
- "capture the obvious patterns"

Skip if the session had no clear patterns or only one-off corrections.

## Quick Summary Process

### 1. Scan for obvious patterns (30 seconds max)

Look only for:
- **Repeated corrections** (same feedback 3+ times in one session)
- **Explicit "always/never" rules** stated clearly
- **Consistent approvals** on the same pattern

Skip everything else. This is quick capture, not deep analysis.

### 2. Apply strict filter

Only capture if ALL are true:
1. Pattern was repeated or explicitly stated as a rule
2. Clear project-specific convention (not general best practice)
3. Actionable in one sentence
4. HIGH confidence only—if unsure, skip it

### 3. Summarize, don't analyze

Format your output as a brief summary:

```
## Quick Session Summary

**Pattern found:** [one-line description]
**Source:** [user quote or brief context]
**Suggested skill update:** [one-line addition]

Apply? [y/n]
```

No detailed breakdown. No MEDIUM confidence items. Just the obvious stuff.

## Example Output

```
## Quick Session Summary

**Pattern found:** Use `cn()` utility for class merging
**Source:** "We always use cn() instead of clsx() here" (repeated 3x)
**Suggested skill update:** Add "Use `cn()` not `clsx()` for class merging" to project-conventions skill

Apply? [y/n]
```

## Constraints

- **Only HIGH confidence**—skip anything uncertain
- **One pattern at a time**—don't batch multiple changes
- **Minimal additions**—one line per pattern
- **Skip if unclear**—better to miss than over-capture
- **No new skills**—only update existing ones

## Quick Mode vs Full Mode

This is **quick mode**—designed for:
- Capturing obvious patterns without ceremony
- Lightweight session summaries
- Conservative learning that won't over-train

For deep analysis, use the full autoskill. This is the fast-food version—quick, simple, just the highlights.

## GitHub Authentication

When connecting to GitHub to push changes, use the `GITHUB_TOKEN` environment variable:

```bash
# Token is read from environment—no config changes needed
export GITHUB_TOKEN="your_token_here"
```

The skill reads this variable directly without modifying any configuration files.
