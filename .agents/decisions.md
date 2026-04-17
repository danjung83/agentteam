# Decisions (ADR Log)

> non-trivial 결정은 여기에 1줄 ADR로 기록. 구조적 결정은 long form으로 확장.

## One-line ADRs

Format: `YYYY-MM-DD | [role] | [ticket or n/a] | decision | reason`

- YYYY-MM-DD | pm | n/a | Adopt 5-agent team operating model | 병목 제거 + 품질 게이트 내재화

---

## Long-form ADRs

<!-- 구조적 결정은 아래 포맷 -->

### ADR-001 | YYYY-MM-DD | Adopt 5-agent team operating model
- **Context**: 단독 Claude Code 개발에서 복잡도 증가. 역할 분업 필요.
- **Decision**: tmux 5판 Claude Code, `.agents/`를 SSOT로 하는 Contract-First workflow.
- **Consequences**:
  - (+) 경계 명확, 병렬화, 리워크 감소
  - (+) `.agents/` 자체가 프로젝트 메타 히스토리
  - (−) 파일 기반 sync 레이턴시 (turn-start ritual로 완화)
  - (−) 초기 셋업 비용
- **Alternatives considered**:
  - 단일 Claude Code + subagents → 병렬성 저하, context 포화
  - 멀티 세션 but SSOT 없이 → 전통적 실패 패턴
