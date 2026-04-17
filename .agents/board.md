# Board

> **Single source of truth for tickets.** PM이 유일한 소유자. 다른 역할은 자기 티켓의 status, branch, PR 필드만 업데이트.

Last updated: _PM이 매 턴 업데이트_

## Status legend
- `todo` — 착수 전
- `in-progress` — owner가 작업 중
- `blocked` — dependency or clarification 대기 (notes에 사유)
- `ready-for-review` — PR 오픈, PM review 대기
- `done` — merged

## Current Sprint
(PM이 기간·목표를 기입)

---

## Active Tickets

<!-- 새 티켓은 이 아래에 추가. 완료 티켓은 Archive로 이동. -->

### [EXAMPLE] TICKET-000 | Bootstrap agent team infrastructure
- **Owner**: pm
- **Depends on**: none
- **Acceptance Criteria**:
  - [ ] `.agents/` 구조 생성 & 검증
  - [ ] CLAUDE.md의 [FILL IN] 섹션 모두 채워짐
  - [ ] 5개 역할이 자기 `contracts/` 경로 인지
  - [ ] ADR-001로 "Agent Team operating model 채택" 기록
- **DoD**:
  - [ ] 모든 agent가 CLAUDE.md 재독 + 자기 경계 확인
  - [ ] PM review
- **Status**: `todo`
- **Branch**: n/a (infra)
- **PR**: n/a
- **Notes**: 사용자 첫 지시 후 착수.

---

## Archive
(완료 티켓을 여기로 이동)
