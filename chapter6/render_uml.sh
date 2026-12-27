#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v plantuml >/dev/null 2>&1; then
  plantuml -charset UTF-8 -tpng diagrams/*.puml
elif [ -n "${PLANTUML_JAR:-}" ]; then
  java -jar "$PLANTUML_JAR" -charset UTF-8 -tpng diagrams/*.puml
else
  echo 'PlantUML not found; install it or set PLANTUML_JAR.' >&2
  exit 1
fi
