#!/usr/bin/env python3
"""Regenerate the download links and the version history in README.md from
this repository's GitHub Releases.

Usage: GH_TOKEN=... python3 scripts/update_readme.py <owner/repo>
Only the text between the `<!-- downloads:* -->` and `<!-- history:* -->`
markers is rewritten.
"""
import json
import re
import subprocess
import sys

HISTORY_ROWS = 40
PLATFORMS = [
    ("win", "Windows", "Windows 10 / 11, 64 位"),
    ("android", "Android", "安卓手机 / 平板, arm64"),
]


def releases(repo):
    out = subprocess.check_output(
        ["gh", "api", "--paginate", f"repos/{repo}/releases?per_page=100"]
    )
    # --paginate concatenates JSON arrays back to back.
    items = []
    decoder = json.JSONDecoder()
    text = out.decode("utf-8").strip()
    pos = 0
    while pos < len(text):
        chunk, end = decoder.raw_decode(text, pos)
        items.extend(chunk)
        pos = end
        while pos < len(text) and text[pos].isspace():
            pos += 1
    items = [r for r in items if not r["draft"] and r.get("published_at")]
    items.sort(key=lambda r: r["published_at"], reverse=True)
    return items


def platform_of(tag):
    # v<version>-<build number>-<platform>.<run>; releases made before the
    # build number was part of the tag have no <build number>.
    m = re.match(
        r"^v(?P<version>[0-9.]+)(-(?P<build>\d+))?-(?P<key>[a-z]+)\.(?P<run>\d+)$",
        tag,
    )
    if not m:
        return None
    label = m["version"]
    label += f" ({m['build']})" if m["build"] else f" (#{m['run']})"
    for key, name, _ in PLATFORMS:
        if key == m["key"]:
            return key, name, label
    return None


def notes_of(body):
    """Bullets under the `## 更新内容` heading of a release body."""
    lines = (body or "").replace("\r\n", "\n").split("\n")
    out, inside = [], False
    for line in lines:
        if line.startswith("## "):
            inside = line.strip() == "## 更新内容"
            continue
        if inside and line.strip():
            out.append(re.sub(r"^\s*[-*]\s*", "", line).strip())
    return out


def cell(text):
    return text.replace("|", "\\|")


def asset_of(release):
    """The file to link: the Windows installer when the release has one."""
    assets = release.get("assets") or []
    setup = [a for a in assets if a["name"].endswith("-setup.exe")]
    if setup:
        return setup[0]
    return assets[0] if assets else None


def render(repo):
    rows = []
    for r in releases(repo):
        info = platform_of(r["tag_name"])
        asset = asset_of(r)
        if info is None or asset is None:
            continue
        rows.append((r, info, asset))

    downloads = []
    for key, name, requirement in PLATFORMS:
        latest = next((x for x in rows if x[1][0] == key), None)
        if latest is None:
            continue
        r, (_, _, label), asset = latest
        downloads.append(
            f"- **{name}** ({requirement}): "
            f"[{asset['name']}]({asset['browser_download_url']}) — "
            f"{label}, {r['published_at'][:10]}"
        )
    if not downloads:
        downloads.append("暂无可下载的版本。")

    history = [
        "| 日期 | 平台 | 版本 | 下载 | 更新内容 |",
        "| --- | --- | --- | --- | --- |",
    ]
    for r, (_, name, label), asset in rows[:HISTORY_ROWS]:
        notes = "<br>".join(cell(n) for n in notes_of(r["body"])) or "—"
        history.append(
            f"| {r['published_at'][:10]} | {name} | {label} | "
            f"[下载]({asset['browser_download_url']}) | {notes} |"
        )
    if len(rows) > HISTORY_ROWS:
        history.append("")
        history.append(
            f"更早的版本见 [Releases](https://github.com/{repo}/releases)。"
        )
    return "\n".join(downloads), "\n".join(history)


def replace_block(text, name, content):
    pattern = re.compile(
        rf"(<!-- {name}:start -->\n).*?(<!-- {name}:end -->)", re.S
    )
    if not pattern.search(text):
        raise SystemExit(f"README.md has no {name} markers")
    return pattern.sub(
        lambda m: m.group(1) + content + "\n" + m.group(2), text
    )


def main():
    repo = sys.argv[1]
    downloads, history = render(repo)
    with open("README.md", encoding="utf-8") as f:
        text = f.read()
    text = replace_block(text, "downloads", downloads)
    text = replace_block(text, "history", history)
    with open("README.md", "w", encoding="utf-8") as f:
        f.write(text)


if __name__ == "__main__":
    main()
