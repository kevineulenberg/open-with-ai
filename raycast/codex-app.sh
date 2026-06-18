#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Codex App
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🔷
# @raycast.packageName Open With AI

# Documentation:
# @raycast.description Open the selected Finder folder in Codex Desktop.

set -euo pipefail

"$HOME/Library/Application Support/OpenWithAI/open-with-ai" codex-app
