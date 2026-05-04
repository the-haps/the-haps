CLAUDE-MODE := full

include $M/claude.mk
include $M/uv.mk

WTH-DATE ?= $(shell date +%Y-%m-%d)
WTH-PROMPT := Generate the newspaper issue for $(WTH-DATE)

CLAUDE-FLAGS := \
  --allowedTools 'Bash(gh:*)' \
  --allowedTools 'Bash(curl:*)' \
  --allowedTools Read \
  --allowedTools Write \
  --allowedTools Glob \
  --allowedTools Grep \
  --allowedTools WebFetch \

news: $(CLAUDE-READY)
	$(CLAUDE) $(CLAUDE-FLAGS) -p "$(WTH-PROMPT)"

site:
	git worktree add -f site gh-pages

publish:
	cd site && \
	  git add -A && \
	  git diff --cached --quiet || \
	  ( git commit -q -m "Publish $$(date +%Y-%m-%d)" && \
	    git push origin gh-pages )

SERVE-PORT ?= 8000

serve: $(UV)
	$(UV) run python -m http.server $(SERVE-PORT) -d site
