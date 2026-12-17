#!/usr/bin/env bash
set -euo pipefail
# Ejecutar desde la raíz de la aplicación, en una rama feature/standards.
: "${1:?Ruta al clon de engineering-standards}"
for d in agents instructions skills prompts; do
  mkdir -p ".github/$d"
  cp -R "$1/ai/$d/." ".github/$d/"
done
cp "$1/ai/copilot-instructions.md" .github/
cp "$1/ai/AGENTS.md" .
cp "$1/security/security-policy.md" docs/
git diff
