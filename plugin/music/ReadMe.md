# Music Plugin

A recurring column connecting a song lyric to this issue's content.

## Config

```yaml
music:
  artist: Steely Dan
  prompt: |
    Optional editorial direction.
```

## Instructions

Pick a lyric from the configured artist that somehow connects to the
developer news in this issue.
The connection can be literal, thematic, or playfully tangential.

If no `artist` is configured, pick from any well-known artist.

Keep it short: one quote, one sentence connecting it to this week's
content.
The tone should be playful and a little surprising.

## Output

Format the section as:

```markdown
> "{lyric quote}"
> -- {Artist}, "{Song Title}" ({Album}, {Year})

{One sentence connecting the lyric to this week's news.}
```
