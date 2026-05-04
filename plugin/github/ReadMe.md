# GitHub Activity Plugin

Report on notable activity across configured GitHub repositories.

## Config

```yaml
github:
  repos:
  - owner/repo
  - owner/other-repo
  days: 7
  prompt: |
    Optional editorial direction for tone and focus.
```

## Instructions

Use the `gh` CLI to gather activity from the listed repos over the
configured time window (default: 7 days).

For each repo, check:
- Recent commits on the default branch (`gh api repos/{owner}/{repo}/commits`)
- Open and recently closed pull requests (`gh pr list`)
- Notable issues opened or closed (`gh issue list`)

Then write a section covering what's interesting.
Focus on architectural decisions, breaking changes, and new features.
Skip routine maintenance, dependency bumps, and CI-only changes unless
they indicate something larger.

If the config includes a `prompt`, follow its editorial direction for tone
and emphasis.

## Output

A markdown section with a narrative summary.
Use subheadings per repo only if there's enough to say; otherwise weave
them together thematically.
Link to specific PRs or commits when referencing them.
