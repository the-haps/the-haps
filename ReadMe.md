whats-the-haps
==============

What's the Haps?

A framework for AI-generated personalized newspapers, published from GitHub
repos.
Powered by headless Claude Code.

## Status

Early development — first working prototype.

## How It Works

1. Define your paper in `config.yaml` (plugins, layout, editorial briefs)
2. Claude Code reads the config and gathers context from your sources
3. Output: a markdown newspaper issue (`issue.md`)

## Quick Start

```bash
make          # bootstrap dependencies
claude -p "Generate this week's issue"
```

## License

MIT
