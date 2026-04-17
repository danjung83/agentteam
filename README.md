# Claude Agent Team Kit

Claude Code 5-agent team (PM / Designer / Frontend / Backend / Server·DB)을 tmux 5 pane에 동시에 띄워 풀스택 프로젝트를 운영하기 위한 **범용 템플릿**.

## 설치 — 한 줄 (one-liner)

GitHub에 업로드한 후:

```bash
cd ~/path/to/your-project
curl -sSL https://raw.githubusercontent.com/YOUR_GITHUB_USER/claude-agent-team-kit/main/install.sh | bash
```

> `YOUR_GITHUB_USER`를 실제 GitHub username으로 바꿔서 사용. `install.sh` 파일 내부의 `REPO_OWNER` 기본값도 같이 수정하면 future install이 더 깔끔.

## 설치 — 대안 방법

**방법 2 — degit (추천, .git 히스토리 없이 복사):**
```bash
cd ~/path/to/your-project
npx degit YOUR_GITHUB_USER/claude-agent-team-kit
bash scripts/bootstrap.sh
```

**방법 3 — git clone + install.sh:**
```bash
git clone --depth 1 https://github.com/YOUR_GITHUB_USER/claude-agent-team-kit /tmp/catk
bash /tmp/catk/install.sh ~/path/to/your-project
rm -rf /tmp/catk
```

**방법 4 — GitHub "Use this template" 버튼:**
GitHub에서 repo를 template으로 설정 후, "Use this template" 클릭해서 새 repo 생성.

---

## 설치 후 (공통)

```bash
# 1. CLAUDE.md의 [FILL IN] 섹션 채우기
$EDITOR CLAUDE.md

# 2. tmux 5판 실행
bash scripts/claude-team-5pane.sh
```

각 pane에 `prompts/01_pm.md` ~ `prompts/05_server_db.md` 전체를 첫 메시지로 붙여넣기. 그 후 **PM pane에만 지시**.

---

## 5개 역할과 소유권

| Pane | Role | Owns |
|---|---|---|
| 0 | **PM (Orchestrator)** | `.agents/board.md`, `roadmap.md`, `requests.md`, ADR 큐레이션, merge 권한, 사용자 인터페이스 **단독** |
| 1 | **UI/UX Designer** | `.agents/contracts/design/**` |
| 2 | **Frontend** | 프론트엔드 소스, `contracts/frontend/**` |
| 3 | **Backend** | API/서버 로직, `contracts/api/**` |
| 4 | **Server/DB** | 스키마, 마이그레이션, 인프라, CI, `contracts/db/**` |

---

## 리스크 완화책 (템플릿에 내재화)

| 리스크 | 완화책 |
|---|---|
| 파일 기반 sync 레이턴시 | **Turn-start ritual** — 매 턴 시작 시 board/contracts/requests 재독 강제 (모든 prompt 상단) |
| PM 병목 | **Parallelization rules** — 독립 티켓은 self-start 허용, PM은 sprint start + blocker + merge만 관여 |
| 장시간 세션 규칙 망각 | **Rules Check ritual** — PM이 N 머지마다 `[RULES CHECK]` 브로드캐스트, agent는 CLAUDE.md 재독 후 status 보고 |
| 5판 토큰 비용 | **Model allocation** — PM+Designer는 Opus, 구현 3판은 Sonnet |
| 사용자가 PM 우회 | **Bypass detection** — 다른 pane이 사용자 직접 지시 받으면 PM에게 re-route, PM이 사용자에게 알림 |

---

## GitHub에 올리는 법 (처음 한 번)

```bash
# 1. 다운로드한 kit 풀기
cd ~/workspace
tar -xzf ~/Downloads/claude-agent-team-kit.tar.gz
cd claude-agent-team-kit

# 2. (선택) install.sh의 REPO_OWNER 기본값을 본인 username으로 수정
# 파일 상단 `REPO_OWNER="YOUR_GITHUB_USER"` 라인

# 3. Git init & push (gh CLI 사용)
git init
git add .
git commit -m "Initial commit: Claude Agent Team Kit"
gh repo create claude-agent-team-kit --public --source=. --push

# 또는 GitHub 웹에서 new repo 만들고 remote add + push
```

그 이후 위의 one-liner가 그대로 동작.

---

## 파일 구조

```
claude-agent-team-kit/             ← GitHub repo root
├── README.md                      ← 이 파일
├── LICENSE                        ← MIT
├── install.sh                     ← 원샷 설치 스크립트
├── .gitignore
├── CLAUDE.md                      ← 템플릿 (target/CLAUDE.md로 복사)
├── .agents/                       ← 템플릿 (target/.agents/로 복사)
│   ├── board.md
│   ├── requests.md
│   ├── decisions.md
│   ├── roadmap.md
│   └── contracts/
│       ├── api/errors.md
│       ├── db/schema.md
│       └── design/tokens.md
├── prompts/                       ← 템플릿 (target/prompts/로 복사)
│   ├── 01_pm.md
│   ├── 02_designer.md
│   ├── 03_frontend.md
│   ├── 04_backend.md
│   └── 05_server_db.md
└── scripts/                       ← 템플릿 (target/scripts/로 복사)
    ├── bootstrap.sh
    └── claude-team-5pane.sh
```

설치 시 대상 프로젝트에는 `CLAUDE.md`, `.agents/`, `prompts/`, `scripts/`만 복사됨. `README.md`, `LICENSE`, `install.sh`, `.gitignore`는 kit 자체 파일이므로 복사되지 않음.

---

## 모델 배분 (권장)

- Pane 0 (PM): **Opus** — 설계·스펙 품질이 전체 품질 결정
- Pane 1 (Designer): **Opus** — 같은 이유
- Pane 2-4 (FE/BE/DB): **Sonnet** — 구현 속도·비용 효율

세션 중 `/model opus` 또는 `/model sonnet`으로 전환 가능.

---

## 기존 프로젝트 보호

`install.sh`는 **기존 파일을 덮어쓰지 않음**:
- 이미 `CLAUDE.md`가 있으면 스킵 (수동 병합 안내)
- 이미 `.agents/`에 파일이 있으면 해당 파일 스킵
- `prompts/`, `scripts/`도 동일

기존 프로젝트에 안전하게 추가 적용 가능.

---

## License

MIT — 자유롭게 fork·수정·재배포.
