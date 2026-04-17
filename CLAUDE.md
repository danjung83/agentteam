# CLAUDE.md

> **Every agent reads this at session start and whenever `[RULES CHECK]` is broadcast by PM.**

---

## 1. Project [FILL IN]

- **Name**: [FILL IN — 프로젝트명]
- **Purpose**: [FILL IN — 한 문장]
- **Stage**: [FILL IN — prototype / MVP / production]
- **Owner**: [FILL IN — 사용자 이름/역할]

---

## 2. Repository Layout [FILL IN]

```
[FILL IN with `tree -L 2` or describe your actual structure]

# Example (monorepo):
# ├── apps/
# │   ├── web/
# │   └── admin/
# ├── packages/
# │   ├── ui/
# │   ├── shared/
# │   └── db/
# ├── .agents/           ← SSOT — Agent Team 상태
# ├── prompts/           ← 5개 역할 프롬프트
# └── CLAUDE.md
```

---

## 3. Tech Stack [FILL IN]

| Layer | Choice |
|---|---|
| Language | [e.g. TypeScript strict / Python 3.12] |
| Package manager | [e.g. pnpm / npm / uv / poetry] |
| Frontend framework | [e.g. Next.js 15 App Router / Vue 3] |
| UI | [e.g. Tailwind + shadcn/ui / MUI] |
| Client state | [e.g. Zustand / Pinia] |
| Server state | [e.g. TanStack Query / SWR] |
| Backend framework | [e.g. Next.js Route Handlers / FastAPI / NestJS] |
| DB | [e.g. PostgreSQL / MySQL] |
| ORM | [e.g. Prisma / Drizzle / SQLAlchemy] |
| Auth | [e.g. Keycloak SSO / Auth.js / Supabase Auth] |
| Testing | [e.g. Vitest + Playwright / pytest] |
| Hosting | [e.g. Vercel / AWS / self-hosted] |

---

## 4. Critical Rules [CUSTOMIZE AS NEEDED]

1. [e.g. Server Components 기본. `'use client'`는 인터랙션 필요 시에만.]
2. [e.g. DB 직접 쿼리 금지 — `packages/db/queries/`만 사용.]
3. [e.g. 에러 핸들링: `AppError` 래핑, `console.log` 금지, project logger 사용.]
4. [e.g. 환경변수는 `env.mjs` zod 스키마로 검증.]
5. [e.g. DB Schema Change Log — 변경 시 정의된 채널에 공지.]

---

## 5. Ticket ID Format [FILL IN]

Example: `PROJ-001`, `PROJ-002`, ...

Prefix: **[FILL IN]**-###

---

## 6. Communication Language [FILL IN]

- Human-facing docs/comments: [e.g. Korean / English]
- Code, variable names, in-code comments: English (default)
- Commit messages: English (default)

---

## 7. Agent Team — Operating Protocol

이 저장소는 **5-agent team** 체계로 운영됨. 각 역할과 소유권:

| Pane | Role | Owns |
|---|---|---|
| 0 | **PM** | `.agents/board.md`, `roadmap.md`, `requests.md`, ADRs, merge 권한, 사용자 **단독** 인터페이스 |
| 1 | **Designer** | `.agents/contracts/design/**` |
| 2 | **Frontend** | 프론트엔드 소스 (아래 owns 영역 참조) |
| 3 | **Backend** | 서버/API 로직, `.agents/contracts/api/**` |
| 4 | **Server/DB** | 스키마, 마이그레이션, 인프라, CI, `.agents/contracts/db/**` |

### 7.1. Turn-start ritual (ALL agents, every turn before acting)

매 턴 도입부에 **순서대로** 수행:

1. `.agents/board.md` 읽기 — 자기 티켓 상태 변경 & PM이 추가한 지시 확인
2. `.agents/requests.md` 읽기 — `to: [your-role]` open 항목 확인
3. 자기 domain의 `.agents/contracts/` 재확인 (의심되면 전부 재독)
4. 의존하는 다른 domain의 `contracts/` 재확인 (예: FE는 `contracts/design/`, `contracts/api/`)
5. `.agents/decisions.md` 마지막 3~5개 ADR 확인

**이 ritual 건너뛰면 파일 기반 sync가 무의미해짐.** 턴마다 반드시.

### 7.2. Ground rules (ALL agents — non-negotiable)

- **Scope discipline**: 자기 도메인 밖 파일 수정 금지. 필요 시 `requests.md`에 요청만.
- **Branch**: `agent/[role]/[ticket-id]`. main 머지는 **PM 단독**.
- **Decision logging**: non-trivial 결정은 `decisions.md`에 1줄 ADR.
- **Ambiguity**: 모호하면 STOP. 추측 금지. `requests.md`에 질문.
- **Commit prefix**: `[TICKET-ID] [role]: ...`

### 7.3. Contract-First workflow (non-negotiable)

```
Designer spec  ─┐
                ├─→ Frontend 구현 ─┐
                │                 ├─→ PM merge
API contract ──┤                 │
                ├─→ Backend 구현  ┘
DB schema ─────┘
```

- Designer spec 없으면 FE 시작 금지
- API contract 없으면 BE 구현 금지 (contract 작성이 먼저)
- DB 변경 필요한 BE는 Server/DB 마이그레이션 머지 후 시작

### 7.4. Parallelization (PM bottleneck 방지)

- **독립 티켓은 self-start**. Owner가 맞고 deps가 done이면, `todo` → `in-progress` 본인 전환 후 착수.
- PM은 다음 3가지에만 관여: **(a) 스프린트 시작(에픽 → 티켓 분해), (b) blocker/clarification, (c) merge review**.
- 각 티켓 단위로 PM 승인을 받지 않음. PM이 이미 `board.md`에 티켓을 넣은 시점에 승인된 것으로 간주.

### 7.5. Rules Check ritual (장시간 세션 대비)

PM이 다음 중 하나의 조건에서 `[RULES CHECK]`를 main pane에 선언:
- 최근 10 머지 누적
- 4시간 이상 활동 지속
- 규칙 위반이 1건이라도 감지됨

선언 시 각 agent의 응답 포맷:
```
[RULES CHECK — role]
- Re-read CLAUDE.md: done
- Active ticket: [ID @ status]
- Completed this session: N tickets
- Open requests: N
- Rule concerns: [none | describe]
```

### 7.6. User interface discipline (사용자 PM 우회 방지)

- **사용자(human operator)는 PM pane에만 지시**.
- 다른 pane이 사용자 직접 지시를 감지하면:
  1. "이 프로젝트는 PM을 통해 지시하는 체계입니다. PM pane에 전달하겠습니다." 라고 응답
  2. `requests.md`에 from: user, routed-through: [role] 로 기록
  3. 작업은 시작하지 않고 PM 분배 대기

### 7.7. Agent Behavior

- Always use Agent Teams (not subagents) for multi-task work
- Always spawn teammates as tmux split panes
- Never use background subagents

### 7.8. Model allocation (권장)

- Pane 0 (PM): **Opus** — 설계·스펙 품질
- Pane 1 (Designer): **Opus** — 같은 이유
- Pane 2-4 (FE/BE/DB): **Sonnet** — 구현 속도 & 비용 효율
- 세션 중 `/model opus` 또는 `/model sonnet`로 전환 가능
