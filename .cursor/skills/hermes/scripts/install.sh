#!/usr/bin/env bash
set -euo pipefail

# Hermes Agent v1.1.2. The installer and the checkout use the same commit.
HERMES_COMMIT=d8778557d325ba4ad5c7da02ec9717c7e7b72e66

hermes_bin="$HOME/.local/bin/hermes"
if [ -x "$hermes_bin" ]; then
  "$hermes_bin" --version
  exit 0
fi

installer="$(mktemp)"
trap 'rm -f "$installer"' EXIT
curl -fsSL "https://raw.githubusercontent.com/NousResearch/hermes-agent/${HERMES_COMMIT}/scripts/install.sh" -o "$installer"

bash "$installer" --commit "$HERMES_COMMIT" --non-interactive \
  --no-gateway-service --skip-browser --skip-computer-use

"$hermes_bin" --version
