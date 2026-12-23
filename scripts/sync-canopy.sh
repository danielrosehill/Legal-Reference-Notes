#!/usr/bin/env bash
# Pull this repository and load new or changed notes into a Canopy memory store. Run on the machine that hosts Canopy.
# CANOPY_MEMORY_CONTAINER: the memory container. LEGAL_NAMESPACE: default `legal`. Canopy's memory-embed job adds the vectors.
set -euo pipefail
cd "$(dirname "$0")/.."
container="${CANOPY_MEMORY_CONTAINER:-canopy-memory-1}"
state="${XDG_STATE_HOME:-$HOME/.local/state}/legal-reference-notes.json"
mkdir -p "$(dirname "$state")"
git pull -q --ff-only
out="$(mktemp)"; trap 'rm -f "$out"' EXIT
python3 scripts/notes.py export --namespace "${LEGAL_NAMESPACE:-legal}" --state "$state" > "$out"
if [ -s "$out" ]; then
  docker exec -i "$container" python -m canopy.memory import - --replace < "$out"
else
  echo "nothing changed"
fi
mv "$state.next" "$state"
