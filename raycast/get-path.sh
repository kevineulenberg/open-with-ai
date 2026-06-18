#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Get PATH
# @raycast.mode silent

# Optional parameters:
# @raycast.icon ☝️
# @raycast.packageName Open With AI

# Documentation:
# @raycast.description Copy the selected Finder file or folder path to the clipboard.

set -euo pipefail

"$HOME/Library/Application Support/OpenWithAI/open-with-ai" get-path
