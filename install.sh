#!/usr/bin/env bash
set -euo pipefail

# Claude Agent Team Kit — Installer
#
# Works in 3 modes:
#   1. Piped (one-liner):
#      curl -sSL https://raw.githubusercontent.com/USER/REPO/main/install.sh | bash
#   2. Local (after git clone):
#      bash install.sh [target_dir]
#   3. npx degit / manual extract:
#      bash install.sh (from inside a copy of the repo)
#
# Usage:
#   install.sh                  # install into current directory (PWD)
#   install.sh /path/to/project # install into specified project directory

# ----- Configuration -----
# Change these if you fork:
REPO_OWNER="${CATK_REPO_OWNER:-YOUR_GITHUB_USER}"
REPO_NAME="${CATK_REPO_NAME:-claude-agent-team-kit}"
BRANCH="${CATK_BRANCH:-main}"

TARBALL_URL="https://codeload.github.com/${REPO_OWNER}/${REPO_NAME}/tar.gz/refs/heads/${BRANCH}"

# ----- Helpers -----
err()  { printf "\033[31m[error]\033[0m %s\n" "$*" >&2; exit 1; }
info() { printf "\033[36m[info]\033[0m %s\n" "$*"; }
ok()   { printf "\033[32m[ok]\033[0m %s\n" "$*"; }

# ----- Target directory -----
TARGET_DIR="${1:-$(pwd)}"
TARGET_DIR="$(cd "${TARGET_DIR}" 2>/dev/null && pwd || echo "${TARGET_DIR}")"

if [[ ! -d "${TARGET_DIR}" ]]; then
  err "Target directory does not exist: ${TARGET_DIR}"
fi

info "Installing Claude Agent Team Kit to: ${TARGET_DIR}"

# ----- Source resolution -----
# If this script is run from inside the kit (has CLAUDE.md + prompts/ next to it), use local.
# Otherwise, download tarball.

SCRIPT_PATH="${BASH_SOURCE[0]:-}"
USE_LOCAL=0
KIT_SRC=""

if [[ -n "${SCRIPT_PATH}" && -f "${SCRIPT_PATH}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${SCRIPT_PATH}")" && pwd)"
  if [[ -f "${SCRIPT_DIR}/CLAUDE.md" && -d "${SCRIPT_DIR}/prompts" ]]; then
    USE_LOCAL=1
    KIT_SRC="${SCRIPT_DIR}"
  fi
fi

if [[ "${USE_LOCAL}" -eq 1 ]]; then
  info "Using local kit source: ${KIT_SRC}"
  # Guard: don't install the kit into itself
  if [[ "$(cd "${KIT_SRC}" && pwd)" == "${TARGET_DIR}" ]]; then
    err "Target is the kit itself. Provide a different target directory."
  fi
else
  info "Downloading kit from ${TARBALL_URL}"
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "${TMP_DIR}"' EXIT

  if command -v curl >/dev/null 2>&1; then
    curl -sSL "${TARBALL_URL}" | tar -xz -C "${TMP_DIR}"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO- "${TARBALL_URL}" | tar -xz -C "${TMP_DIR}"
  else
    err "Neither curl nor wget found. Install one and retry."
  fi

  # Tarball extracts to ${REPO_NAME}-${BRANCH}/
  KIT_SRC="$(find "${TMP_DIR}" -maxdepth 1 -type d -name "${REPO_NAME}-*" | head -n1)"
  [[ -d "${KIT_SRC}" ]] || err "Failed to locate extracted kit"
fi

# ----- Copy files -----
info "Copying files..."

# Helper: copy a file if it doesn't exist at target, skip with notice if it does
copy_file_safe() {
  local src="$1"
  local dst="$2"
  if [[ -f "${dst}" ]]; then
    printf "  \033[33m[skip]\033[0m %s (already exists)\n" "${dst#${TARGET_DIR}/}"
  else
    mkdir -p "$(dirname "${dst}")"
    cp "${src}" "${dst}"
    printf "  [create] %s\n" "${dst#${TARGET_DIR}/}"
  fi
}

# Helper: copy a directory recursively, skipping files that exist
copy_dir_safe() {
  local src="$1"
  local dst_base="$2"
  while IFS= read -r -d '' src_file; do
    local rel="${src_file#${src}/}"
    copy_file_safe "${src_file}" "${dst_base}/${rel}"
  done < <(find "${src}" -type f -print0)
}

# Top-level files
copy_file_safe "${KIT_SRC}/CLAUDE.md" "${TARGET_DIR}/CLAUDE.md"

# .agents/
if [[ -d "${KIT_SRC}/.agents" ]]; then
  copy_dir_safe "${KIT_SRC}/.agents" "${TARGET_DIR}/.agents"
fi

# prompts/
if [[ -d "${KIT_SRC}/prompts" ]]; then
  copy_dir_safe "${KIT_SRC}/prompts" "${TARGET_DIR}/prompts"
fi

# scripts/ (the ones useful for daily operation)
if [[ -d "${KIT_SRC}/scripts" ]]; then
  mkdir -p "${TARGET_DIR}/scripts"
  for name in bootstrap.sh claude-team-5pane.sh; do
    if [[ -f "${KIT_SRC}/scripts/${name}" ]]; then
      copy_file_safe "${KIT_SRC}/scripts/${name}" "${TARGET_DIR}/scripts/${name}"
      chmod +x "${TARGET_DIR}/scripts/${name}" 2>/dev/null || true
    fi
  done
fi

# ----- Verify and print next steps -----
ok "Installation complete."
echo ""
echo "다음 단계:"
echo ""
echo "  1. CLAUDE.md의 [FILL IN] 섹션 채우기"
echo "     cd ${TARGET_DIR}"
echo "     \$EDITOR CLAUDE.md"
echo ""
echo "  2. (선택) 부트스트랩 재실행으로 .agents/ 구조 검증"
echo "     bash scripts/bootstrap.sh"
echo ""
echo "  3. tmux 5판 실행"
echo "     bash scripts/claude-team-5pane.sh"
echo ""
echo "  4. 각 pane에 prompts/0{1..5}_*.md 전체를 첫 메시지로 붙여넣기"
echo "     그 후 PM pane(0번)에만 지시"
echo ""
