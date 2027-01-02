"""Check local Markdown links and heading anchors without third-party packages."""
import argparse
import re
from pathlib import Path
from urllib.parse import unquote, urlsplit

LINK = re.compile(r"!?\[[^\]\n]*\]\(([^\s)]+)\)")
HEADING = re.compile(r"^#{1,6}\s+(.+?)\s*#*\s*$")
FENCE = re.compile(r"^\s*(`{3,}|~{3,})")


def prose_lines(text):
    """Ignore fenced code examples when looking for Markdown syntax."""
    fence = None
    for line in text.splitlines():
        match = FENCE.match(line)
        if match:
            marker = match.group(1)
            if fence is None:
                fence = marker
                continue
            if marker[0] == fence[0] and len(marker) >= len(fence):
                fence = None
                continue
        if fence is None:
            yield line


def heading_anchors(text):
    """Handle the ATX headings and duplicate slugs used in this repository."""
    anchors = set()
    for line in prose_lines(text):
        match = HEADING.match(line)
        if not match:
            continue
        slug = re.sub(r"[^\w -]", "", match.group(1).lower()).replace(" ", "-")
        unique = slug
        suffix = 1
        while unique in anchors:
            unique = f"{slug}-{suffix}"
            suffix += 1
        anchors.add(unique)
    return anchors


def check(root):
    root = root.resolve()
    documents = sorted(
        p for p in root.rglob("*.md")
        if p.is_file() and not any(part.startswith(".") for part in p.relative_to(root).parts)
    )
    anchors = {p.resolve(): heading_anchors(p.read_text(encoding="utf-8")) for p in documents}
    errors = []
    checked = 0
    for document in documents:
        for line in prose_lines(document.read_text(encoding="utf-8")):
            for match in LINK.finditer(line):
                link = match.group(1)
                parsed = urlsplit(link)
                if parsed.scheme or parsed.netloc:
                    continue
                checked += 1
                target = (document.parent / unquote(parsed.path)).resolve() if parsed.path else document.resolve()
                label = f"{document.relative_to(root)}: {link}"
                if not target.is_relative_to(root) or not target.exists():
                    errors.append(f"{label} (missing or outside repository)")
                elif parsed.fragment and target.suffix.lower() == ".md":
                    if unquote(parsed.fragment) not in anchors.get(target, set()):
                        errors.append(f"{label} (missing heading anchor)")
    return len(documents), checked, errors


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[2])
    args = parser.parse_args()
    count, checked, errors = check(args.root)
    for error in errors:
        print(error)
    print(f"{count} Markdown files, {checked} local links, {len(errors)} errors")
    return 1 if errors or count == 0 else 0


if __name__ == "__main__":
    raise SystemExit(main())
