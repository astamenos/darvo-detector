# Setup

This guide installs the DARVO Detector as a Hermes Agent profile distribution.

## Prerequisites

- Hermes Agent installed and available as `hermes` in your terminal.
- Git installed.
- Access to this GitHub repository.
- Any credentials required by the model or tools configured for this distribution.

## Install the profile

Install the distribution from GitHub and create a command alias:

```bash
hermes profile install github.com/astamenos/darvo-detector --alias
```

## What happens:

1. Clones the repo into a temporary directory.
2. Reads `distribution.yaml`, shows you the manifest (name, version, description, author, required env vars).
3. Checks each required env var against your shell environment and the target agent's existing `.env`. Marks each as `✓ set` or `needs setting` so you know exactly what to configure.
4. Asks for confirmation. Pass `-y` / `--yes` to skip.
5. Copies distribution-owned files into `~/.hermes/profiles/darvo-detector/` (or wherever the manifest's `name` resolves). The [hard-excluded paths](#whats-not-in-a-distribution-ever) are stripped during this copy, even if the author accidentally left them in the repo.
6. Writes `.env.EXAMPLE` with the required keys commented out — copy to `.env` and fill in.
7. With `--alias`, creates a wrapper so you can run `darvo-detector chat` directly.

### Source types

Any git URL works:

```bash
# GitHub shorthand
hermes profile install github.com/astamenos/darvo-detector

# Full HTTPS
hermes profile install https://github.com/astamenos/darvo-detector.git

# SSH
hermes profile install git@github.com:astamenos/darvo-detector.git

# Self-hosted, GitLab, Gitea, Forgejo — any Git host
hermes profile install https://git.example.com/team/darvo-detector.git

# Private repo using your configured git auth
hermes profile install git@github.com:your-org/internal-bot.git

# Local directory during development (no git push needed)
hermes profile install ~/my-profile-in-progress/
```

### Override the agent name [#override-the-profile-name]

### Fill in env vars

After install, the agent's directory contains a `.env.EXAMPLE`:

```
# Environment variables required by this Hermes distribution.
# Copy to `.env` and fill in your own values before running.

# OpenAI API key (for model access)
# (required)
OPENAI_API_KEY=

# SerpAPI key for web search
# (optional)
# SERPAPI_KEY=
```

Copy it:

```bash
cp ~/.hermes/profiles/darvo-detector/.env.EXAMPLE ~/.hermes/profiles/darvo-detector/.env
# Edit .env, paste your real keys
```

Required keys that were already in your shell environment (e.g. `OPENAI_API_KEY` exported in your `~/.zshrc`) are marked `✓ set` during install — you don't need to duplicate them in `.env`.

### Check what you installed

```bash
hermes profile info darvo-detector
```

Shows:

```
Distribution: darvo-detector
Version:      1.0.0
Description:  Autonomous DARVO detector
Author:       Your Name
Requires:     Hermes >=0.12.0
Source:       https://github.com/astamenos/darvo-detector
Installed:    2026-05-08T17:04:32+00:00

Environment variables:
  OPENAI_API_KEY (required) — OpenAI API key (for model access)
  SERPAPI_KEY (optional) — SerpAPI key for web search
```

`hermes profile list` also shows a `Distribution` column so at a glance you can see which of your agents came from repos and which you hand-built:

```
 Profile          Model                        Gateway      Alias        Distribution
 ───────────────    ───────────────────────────    ───────────    ───────────    ────────────────────
 ◆default         claude-sonnet-4              stopped      —            —
  coder           gpt-5                        stopped      coder        —
  darvo-detector    claude-opus-4                stopped      darvo-detector darvo-detector@1.0.0
  telemetry       claude-sonnet-4              running      telemetry    telemetry@2.3.1
```

### Update

```bash
hermes profile update darvo-detector
```

What happens:

1. Re-clones the repo from the recorded source URL.
2. Replaces distribution-owned files (SOUL, mcp.json) and shipped skills, then merges `cron/jobs.json` by job id. Your own jobs stay, shipped job definitions refresh without changing your paused/enabled choice, and newly shipped jobs arrive paused.
3. **Preserves** your `config.yaml` unless you pass `--force-config`. Even a normal update checks your existing config and the one in the release before copying files. If either is unreadable or invalid, correct the local file or get a corrected release and retry. `update --force-config` and `install --force` also keep your approvals when replacing an existing config.
4. **Never touches** user data: memories, sessions, auth, `.env`, logs, state.

No re-downloading the whole archive. No stomping your local changes to config. No deleting your conversation history.

### Remove

```bash
hermes profile delete darvo-detector
```

The delete prompt surfaces distribution info before asking you to confirm:

```
Profile: darvo-detector
Path:    ~/.hermes/profiles/darvo-detector
Model:   claude-opus-4 (anthropic)
Skills:  12
Distribution: darvo-detector@1.0.0
Installed from: https://github.com/astamenos/darvo-detector

This will permanently delete:
  • All config, API keys, memories, sessions, skills, cron jobs
  • Command alias (~/.local/bin/darvo-detector)

Type 'darvo-detector' to confirm:
```

So you never accidentally delete an agent without knowing where it came from or being able to re-install it.
