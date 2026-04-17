# Cross-Role Requests

> 자기 도메인 밖이 필요하면 여기에 요청만 기록. 직접 수정 금지.

## Format

```markdown
## REQ-YYYY-MM-DD-### [open|in-review|closed]
- from: [role]
- to: [role]
- ticket: [TICKET-ID]
- ask: (명확한 요청 한 문장)
- reason: (왜 필요한지, 어떤 contract/AC 때문인지)
- urgency: (blocks [TICKET-ID] | non-blocking | nice-to-have)
- response: (수신 role이 기입)
- resolved_at: (closed 전환 시 기입)
```

## Rules
- open 요청은 **수신 role이 당일 내 triage**. PM이 매 턴 모니터.
- `blocks` 요청은 최우선.
- closed 후에도 기록 삭제하지 않고 archive.

## User bypass records

다른 pane이 사용자 직접 지시를 받은 경우 이 섹션에 기록:

```markdown
## BYPASS-YYYY-MM-DD-### [open|closed]
- from: user
- routed-through: [role]
- content: [요약]
- pm-action: (PM이 티켓화·거절·clarify 중 어떤 액션)
```

---

## Open

<!-- 새 요청은 여기에 추가 -->

---

## Archive (closed)

<!-- closed 요청을 여기로 이동 -->
