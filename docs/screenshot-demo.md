# Release Notes — v2.1

> MDView renders Markdown with GitHub-style formatting, straight into your browser.
> Run `mdview notes.md` and you're reading, not squinting at asterisks.

## What's New

- **Syntax highlighting** for fenced code blocks
- Tabbed multi-file view with `mdview -g *.md`
- Temp files clean themselves up (`MDVIEW_CLEANUP_DELAY` to tune)

## Example

```python
from pathlib import Path

def word_count(path: Path) -> int:
    """Count words in a Markdown file, skipping code fences."""
    in_fence, total = False, 0
    for line in path.read_text(encoding="utf-8").splitlines():
        if line.startswith("```"):
            in_fence = not in_fence
        elif not in_fence:
            total += len(line.split())
    return total  # e.g. 1_024
```

## Modes

| Mode    | Flag | Needs            |
|---------|------|------------------|
| Browser | —    | `markdown`       |
| GUI     | `-g` | `pywebview`      |
| README  | `-r` | nothing extra    |
