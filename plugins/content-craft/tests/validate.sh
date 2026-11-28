#!/usr/bin/env bash
# content-craft: config-valid + skill-lint suite (SPEC-repo-conventions §5, einteilig).
# Pure knowledge plugin (skills + references, no scripts), so the suite checks the
# wiring a skill split can break: manifest, version sync, frontmatter, and that every
# relative link and anchor in SKILL.md and references/ resolves.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
PLUGIN="$(cd "$HERE/.." && pwd)"
ROOT="$(cd "$PLUGIN/../.." && pwd)"
rc=0
ok()   { printf '  \xe2\x9c\x94 %s\n' "$1"; }
fail() { printf '  \xe2\x9c\x98 %s\n' "$1"; rc=1; }

echo "=== 1. Manifest ==="
if node -e 'JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"))' "$PLUGIN/.claude-plugin/plugin.json"; then
  ok "plugin.json parses"
else
  fail "plugin.json is not valid JSON"
fi
if bash "$ROOT/tests/lib/check-version-sync.sh" content-craft >/dev/null; then
  ok "version in plugin.json == marketplace.json"
else
  fail "version drift between plugin.json and marketplace.json"
fi

echo "=== 2. Skills: frontmatter, links, anchors, orphans ==="
node - "$PLUGIN/skills" <<'JS' || rc=1
const fs = require("fs"), path = require("path");
const skillsDir = process.argv[2];
let bad = 0;
const ok = (m) => console.log("  ✔ " + m);
const fail = (m) => { console.log("  ✘ " + m); bad++; };

// GitHub-style heading slug, code blocks excluded.
const slugs = (file) => {
  const t = fs.readFileSync(file, "utf8").replace(/```[\s\S]*?```/g, "");
  return new Set([...t.matchAll(/^#{1,6} (.+)$/gm)].map((m) =>
    m[1].trim().toLowerCase().replace(/[^\w\- ]/g, "").replace(/ /g, "-")));
};

for (const skill of fs.readdirSync(skillsDir)) {
  const dir = path.join(skillsDir, skill);
  const skillMd = path.join(dir, "SKILL.md");
  if (!fs.existsSync(skillMd)) { fail(`${skill}: SKILL.md missing`); continue; }
  const text = fs.readFileSync(skillMd, "utf8");

  const fm = text.match(/^---\n([\s\S]*?)\n---\n/);
  if (!fm) { fail(`${skill}: no frontmatter`); continue; }
  const name = (fm[1].match(/^name:\s*(\S+)/m) || [])[1];
  name === skill ? ok(`${skill}: name matches directory`) : fail(`${skill}: name '${name}' != directory`);
  /^description:/m.test(fm[1]) ? ok(`${skill}: description present`) : fail(`${skill}: description missing`);

  const lines = text.split("\n").length;
  lines <= 500 ? ok(`${skill}: SKILL.md ${lines} lines (<= 500)`) : fail(`${skill}: SKILL.md ${lines} lines (> 500)`);

  const refDir = path.join(dir, "references");
  const refs = fs.existsSync(refDir) ? fs.readdirSync(refDir).filter((f) => f.endsWith(".md")) : [];
  const files = [skillMd, ...refs.map((f) => path.join(refDir, f))];
  let links = 0, broken = 0;
  for (const file of files) {
    const body = fs.readFileSync(file, "utf8").replace(/```[\s\S]*?```/g, "");
    for (const m of body.matchAll(/\]\(([^)\s]+)\)/g)) {
      const href = m[1];
      if (/^[a-z]+:/i.test(href)) continue;           // external URL
      links++;
      const [p, anchor] = href.split("#");
      const target = p ? path.resolve(path.dirname(file), p) : file;
      const rel = path.relative(dir, file);
      if (!fs.existsSync(target)) { fail(`${skill}: ${rel} -> ${href} (file missing)`); broken++; continue; }
      if (anchor && target.endsWith(".md") && !slugs(target).has(anchor)) {
        fail(`${skill}: ${rel} -> ${href} (anchor missing)`); broken++;
      }
    }
  }
  if (!broken) ok(`${skill}: ${links} relative links and anchors resolve`);

  const orphans = refs.filter((f) => !text.includes(`references/${f}`));
  orphans.length ? fail(`${skill}: references not linked from SKILL.md: ${orphans.join(", ")}`)
                 : ok(`${skill}: every reference is linked from SKILL.md`);
}
process.exit(bad ? 1 : 0);
JS

echo "=== Result ==="
[ "$rc" -eq 0 ] && echo "  ALL CHECKS PASSED" || echo "  FAILURES"
exit "$rc"
