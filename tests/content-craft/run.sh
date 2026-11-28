#!/usr/bin/env bash
# Wrapper: hängt die code-nahe Suite plugins/content-craft/tests/validate.sh in den
# Aggregator ein (SPEC-repo-conventions §5, „einteilig"). tests/run-all.sh findet
# sie per Auto-Discovery über */run.sh.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
exec bash "$HERE/../../plugins/content-craft/tests/validate.sh"
