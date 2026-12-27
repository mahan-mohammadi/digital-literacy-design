#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
files=(diagrams/0*.puml)
if command -v plantuml >/dev/null 2>&1; then
  plantuml -charset UTF-8 -tpng "${files[@]}"
elif [[ -n "${PLANTUML_JAR:-}" ]]; then
  java -jar "$PLANTUML_JAR" -charset UTF-8 -tpng "${files[@]}"
else
  echo 'PlantUML not found; install it or set PLANTUML_JAR to the jar path.' >&2
  exit 1
fi
