#!/usr/bin/env bash
set -euo pipefail

# Launch a tmux session with 5 panes, each running `claude --dangerously-skip-permissions`.
#
# Layout:
#   ┌─────────────┬──────────┐
#   │             │ Designer │
#   │     PM      ├──────────┤
#   │  (largest)  │ Frontend │
#   │             ├──────────┤
#   │             │ Backend  │
#   │             ├──────────┤
#   │             │ Server/DB│
#   └─────────────┴──────────┘
#
# Usage: bash scripts/claude-team-5pane.sh
# Optional env:
#   SESSION_NAME  — tmux session name (default: derived from current dir)
#   CLAUDE_CMD    — command to run in each pane (default: claude --dangerously-skip-permissions)
# Requires: tmux, claude CLI

SESSION="${SESSION_NAME:-$(basename "$(pwd)")-team}"
CLAUDE_CMD="${CLAUDE_CMD:-claude --dangerously-skip-permissions}"

# Kill any previous session with the same name
if tmux has-session -t "${SESSION}" 2>/dev/null; then
  echo "==> Killing existing session '${SESSION}'"
  tmux kill-session -t "${SESSION}"
fi

echo "==> Creating tmux session '${SESSION}' with 5 panes"

# Create session; first pane will be PM on the left
tmux new-session -d -s "${SESSION}" -x 260 -y 60

# Split vertically: left=PM (60%), right=rest (40%)
tmux split-window -h -t "${SESSION}:0.0" -p 40

# Now split the right pane (index 1) into 4 horizontal stripes
tmux split-window -v -t "${SESSION}:0.1" -p 75  # => pane 2
tmux split-window -v -t "${SESSION}:0.2" -p 66  # => pane 3
tmux split-window -v -t "${SESSION}:0.3" -p 50  # => pane 4

# Label panes
tmux select-pane -t "${SESSION}:0.0" -T "PM"
tmux select-pane -t "${SESSION}:0.1" -T "Designer"
tmux select-pane -t "${SESSION}:0.2" -T "Frontend"
tmux select-pane -t "${SESSION}:0.3" -T "Backend"
tmux select-pane -t "${SESSION}:0.4" -T "Server/DB"

# Turn on pane title bar
tmux set -t "${SESSION}" pane-border-status top
tmux set -t "${SESSION}" pane-border-format "#{pane_index}: #{pane_title}"

# Launch claude in each pane
for i in 0 1 2 3 4; do
  tmux send-keys -t "${SESSION}:0.${i}" "${CLAUDE_CMD}" C-m
done

# Focus PM pane
tmux select-pane -t "${SESSION}:0.0"

echo ""
echo "==> Launched. 각 pane에 다음 파일 전체를 첫 메시지로 붙여넣으세요:"
echo "    Pane 0 (PM)       : prompts/01_pm.md"
echo "    Pane 1 (Designer) : prompts/02_designer.md"
echo "    Pane 2 (Frontend) : prompts/03_frontend.md"
echo "    Pane 3 (Backend)  : prompts/04_backend.md"
echo "    Pane 4 (Server/DB): prompts/05_server_db.md"
echo ""
echo "    그 후 PM pane에만 지시하세요."
echo ""

# Attach
tmux attach -t "${SESSION}"
