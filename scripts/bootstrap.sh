#!/usr/bin/env bash
set -euo pipefail

# Bootstrap script for Claude Agent Team Kit.
# Run from your project root: bash scripts/bootstrap.sh
#
# - .agents/ 디렉토리 구조가 없으면 생성
# - 기본 파일이 없으면 빈 틀 생성 (기존 파일은 보존)
# - 이 스크립트는 멱등 (여러 번 실행 안전)

ROOT_DIR="$(pwd)"
AGENTS_DIR="${ROOT_DIR}/.agents"
KIT_DIR="${KIT_DIR:-$(dirname "$(realpath "$0")")/..}"

echo "==> Bootstrapping Claude Agent Team Kit"
echo "    Project root : ${ROOT_DIR}"
echo "    Kit source   : ${KIT_DIR}"
echo ""

# Directory structure
mkdir -p "${AGENTS_DIR}"
mkdir -p "${AGENTS_DIR}/contracts/api"
mkdir -p "${AGENTS_DIR}/contracts/db"
mkdir -p "${AGENTS_DIR}/contracts/design/components"
mkdir -p "${AGENTS_DIR}/contracts/design/flows"
mkdir -p "${AGENTS_DIR}/contracts/frontend"

# Helper: create file only if it doesn't exist
ensure_file() {
  local path="$1"
  local source="$2"
  if [[ -f "${path}" ]]; then
    echo "    [skip]   ${path#${ROOT_DIR}/} (already exists)"
  else
    if [[ -n "${source}" && -f "${source}" ]]; then
      cp "${source}" "${path}"
      echo "    [create] ${path#${ROOT_DIR}/}"
    else
      touch "${path}"
      echo "    [create] ${path#${ROOT_DIR}/} (empty)"
    fi
  fi
}

ensure_file "${AGENTS_DIR}/board.md"                        "${KIT_DIR}/.agents/board.md"
ensure_file "${AGENTS_DIR}/requests.md"                     "${KIT_DIR}/.agents/requests.md"
ensure_file "${AGENTS_DIR}/decisions.md"                    "${KIT_DIR}/.agents/decisions.md"
ensure_file "${AGENTS_DIR}/roadmap.md"                      "${KIT_DIR}/.agents/roadmap.md"
ensure_file "${AGENTS_DIR}/contracts/api/errors.md"         "${KIT_DIR}/.agents/contracts/api/errors.md"
ensure_file "${AGENTS_DIR}/contracts/db/schema.md"          "${KIT_DIR}/.agents/contracts/db/schema.md"
ensure_file "${AGENTS_DIR}/contracts/design/tokens.md"      "${KIT_DIR}/.agents/contracts/design/tokens.md"

# CLAUDE.md handling
if [[ -f "${ROOT_DIR}/CLAUDE.md" ]]; then
  echo ""
  echo "==> CLAUDE.md already exists. NOT overwriting."
  echo "    기존 CLAUDE.md와 kit의 CLAUDE.md를 직접 병합하세요:"
  echo "    diff ${ROOT_DIR}/CLAUDE.md ${KIT_DIR}/CLAUDE.md"
else
  cp "${KIT_DIR}/CLAUDE.md" "${ROOT_DIR}/CLAUDE.md"
  echo ""
  echo "==> CLAUDE.md copied to repo root"
fi

echo ""
echo "==> Done."
echo ""
echo "다음 단계:"
echo "  1. CLAUDE.md의 [FILL IN] 섹션을 채우기"
echo "     - Section 1: Project 이름/목적/stage/owner"
echo "     - Section 2: Repository layout"
echo "     - Section 3: Tech stack"
echo "     - Section 4: Critical rules"
echo "     - Section 5: Ticket ID prefix"
echo "     - Section 6: Communication language"
echo ""
echo "  2. bash scripts/claude-team-5pane.sh 로 tmux 5판 실행"
echo ""
echo "  3. 각 pane에 prompts/0{1..5}_*.md 전체를 첫 메시지로 붙여넣기"
echo "     (self-contained이므로 prefix 별도 병합 불필요)"
