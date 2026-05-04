# XKCD Plugin

Include a relevant XKCD comic that connects to this issue's content.

## Config

```yaml
xkcd:
  relevance: true
```

## Instructions

Fetch the latest XKCD comic via the JSON API:
- Latest: `https://xkcd.com/info.0.json`
- By number: `https://xkcd.com/{num}/info.0.json`

The API returns JSON with fields: `num`, `title`, `alt`, `img`,
`transcript`, `year`, `month`, `day`.

When `relevance: true`, pick a comic that thematically connects to other
content in this issue.
Look at recent comics (latest 10-20) and choose the best match based on
the title, alt text, and transcript fields.

If nothing recent fits well, it's fine to reach further back for a classic
that's clearly relevant.

## Output

Format the section exactly as shown below.
The image MUST be embedded using markdown image syntax -- do not omit it
or replace it with a text link.

```markdown
**[{title}](https://xkcd.com/{num}/)**
#{num} | {year}-{month}-{day}

![{title}]({img})

> {alt text}

{One sentence explaining why this comic is relevant to this week's news.}
```

`{img}` is the `img` field from the XKCD JSON API response (e.g.,
`https://imgs.xkcd.com/comics/bottle.png`).
