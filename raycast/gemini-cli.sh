#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Gemini CLI
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🟢
# @raycast.packageName Open With AI

# Documentation:
# @raycast.description Open the selected Finder file or folder in Gemini CLI.

set -euo pipefail

"$HOME/Library/Application Support/OpenWithAI/open-with-ai" gemini
