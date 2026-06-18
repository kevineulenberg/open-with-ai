# Open with AI Finder Quick Actions

macOS Finder Quick Actions for opening the selected file or folder with AI coding tools, plus a clipboard helper for copying paths.

## Actions

- `☝️ Get PATH` copies the absolute path of the selected file or folder to the clipboard.
- `🟠 Claude Code` opens iTerm in the selected folder and runs `claude --dangerously-skip-permissions`.
- `🔵 Codex CLI` opens iTerm in the selected folder and runs `codex --dangerously-bypass-approvals-and-sandbox`.
- `🟢 Gemini CLI` opens iTerm in the selected folder and runs `gemini --approval-mode=yolo`.
- `🔷 Codex App` opens the selected folder in Codex Desktop via `codex app <folder>`.
- `⚪️ Devin IDE` opens the selected folder in `/Applications/Devin.app`.
- `🟣 Antigravity IDE` opens the selected folder in `/Applications/Antigravity IDE.app`.

Most actions appear for files and folders. If you select a file, the AI terminal and IDE actions open the file's parent folder. `☝️ Get PATH` copies the file path itself. `🔷 Codex App` appears only for folders.

## Requirements

- macOS with Finder Quick Actions / Services support.
- iTerm installed at `/Applications/iTerm.app`.
- Claude Code CLI available as `claude`.
- Codex CLI available as `codex`.
- Gemini CLI available as `gemini`.
- Codex Desktop installed at `/Applications/Codex.app`.
- Optional apps:
  - `/Applications/Devin.app`
  - `/Applications/Antigravity IDE.app`

The scripts search common CLI locations including `/opt/homebrew/bin` and `/usr/local/bin`.

## Install

From this project folder:

```sh
chmod +x scripts/open-with-ai scripts/install-quick-actions
./scripts/install-quick-actions
```

The installer copies the helper to:

```sh
~/Library/Application Support/OpenWithAI/open-with-ai
```

It installs the Finder Quick Actions in:

```sh
~/Library/Services
```

## Use

In Finder, right-click a file or folder and choose one of the actions from Quick Actions or Services.

If the actions do not appear immediately, restart Finder or log out and back in. macOS caches Services.

## Raycast

This repo also includes Raycast Script Commands in `raycast/`.

Setup:

1. Install the Finder helper first:

   ```sh
   ./scripts/install-quick-actions
   ```

2. Open Raycast Settings.
3. Go to `Extensions > Scripts > Script Commands`.
4. Add this folder as a Script Directory:

   ```sh
   /Users/kevgut/Desktop/open-with-ai/raycast
   ```

5. Search Raycast for:

   - `Get PATH`
   - `Claude Code`
   - `Codex CLI`
   - `Gemini CLI`
   - `Codex App`
   - `Devin IDE`
   - `Antigravity IDE`

The Raycast commands use the current Finder selection. Select a file or folder in Finder, open Raycast, run the command.

To make this fast, assign hotkeys in Raycast:

1. Search for a command, for example `Get PATH`.
2. Press `⌘K`.
3. Choose `Configure Command`.
4. Record a hotkey.

## Devin Alias

If the Devin Desktop shell command is installed, you can create a short terminal alias for opening the current folder in Devin:

```sh
echo 'alias dd="devin-desktop ."' >> ~/.zshrc
source ~/.zshrc
```

Then run this from any project folder:

```sh
dd
```

This expands to:

```sh
devin-desktop .
```

## AI CLI Aliases

You can also add short aliases for the CLI yolo commands:

```sh
cat <<'EOF' >> ~/.zshrc

# AI CLI yolo launchers
alias claude-yolo="claude --dangerously-skip-permissions"
alias codex-yolo="codex --dangerously-bypass-approvals-and-sandbox"
alias gemini-yolo="gemini --approval-mode=yolo"
EOF

source ~/.zshrc
```

Then use them from any project folder:

```sh
claude-yolo
codex-yolo
gemini-yolo
```

## iTerm Profiles

The default iTerm profiles are:

- Claude Code: `Grass`
- Codex CLI: `Ocean`
- Gemini CLI: `Default`

If those profiles do not exist in iTerm, the helper falls back to the iTerm default profile.

To change profiles, edit `scripts/open-with-ai`:

```sh
OPEN_WITH_AI_CLAUDE_PROFILE
OPEN_WITH_AI_CODEX_PROFILE
OPEN_WITH_AI_GEMINI_PROFILE
```

Then reinstall:

```sh
./scripts/install-quick-actions
```

## Customize Actions

Edit `scripts/install-quick-actions` to change names, emojis, or app paths. Then run:

```sh
./scripts/install-quick-actions
```

## Permissions

On first use, macOS may ask for Automation permissions so the workflow can control iTerm or Finder. Allow the request.

If commands do not run in iTerm, check:

```text
System Settings > Privacy & Security > Automation
```

Allow Automator, Finder, or the shell process to control iTerm if macOS lists that permission.

## Uninstall

Remove the installed Quick Actions:

```sh
rm -rf ~/Library/Services/"☝️ Get PATH.workflow"
rm -rf ~/Library/Services/"🟠 Claude Code.workflow"
rm -rf ~/Library/Services/"🔵 Codex CLI.workflow"
rm -rf ~/Library/Services/"🟢 Gemini CLI.workflow"
rm -rf ~/Library/Services/"🔷 Codex App.workflow"
rm -rf ~/Library/Services/"⚪️ Devin IDE.workflow"
rm -rf ~/Library/Services/"🟣 Antigravity IDE.workflow"
```

Remove the copied helper:

```sh
rm -rf ~/Library/Application\ Support/OpenWithAI
```

Restart Finder if macOS still shows cached entries:

```sh
killall Finder
```
