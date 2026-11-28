# tests/content-craft

**Ablage:** einteilig (SPEC-repo-conventions §5). Das Plugin besteht nur aus Skills mit
`references/`, ohne Skripte und ohne Build. Die Suite liegt deshalb code-nah unter
[`plugins/content-craft/tests/validate.sh`](../../plugins/content-craft/tests/validate.sh),
[`run.sh`](run.sh) hängt sie in `tests/run-all.sh` ein.

**Ausführen:**

```bash
bash tests/content-craft/run.sh                     # über den Aggregator
bash plugins/content-craft/tests/validate.sh        # direkt, identisch
```

**Was die Suite prüft** (Ebenen `config-valid` und `skill-lint`):

- `plugin.json` ist gültiges JSON, die Version stimmt mit `marketplace.json` überein
  (`tests/lib/check-version-sync.sh`).
- Jede `SKILL.md` hat Frontmatter, `name` gleich Ordnername, eine `description` und höchstens
  500 Zeilen.
- Jeder relative Link und jeder Anker in `SKILL.md` und `references/*.md` löst auf.
- Jede Datei in `references/` ist aus der `SKILL.md` verlinkt (keine verwaisten Referenzen).

**Nicht abgedeckt:** inhaltliche Qualität der Skills. Evals fehlen, eine Spec ebenfalls.
