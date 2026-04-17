# API Error Envelope — SSOT

모든 API 에러는 이 envelope를 따른다. Backend 소유. 변경 시 ADR + PM 승인.

## Envelope

```typescript
{
  error: {
    code: string;          // UPPER_SNAKE_CASE, stable identifier
    message: string;       // 사용자에게 보여줄 수 있는 수준 (language: CLAUDE.md 참조)
    details?: unknown;     // field-level validation errors 등
    requestId: string;     // tracing id
  }
}
```

## Standard codes

| HTTP | Code | Meaning |
|---|---|---|
| 400 | `VALIDATION_ERROR` | Request schema 위반 |
| 401 | `UNAUTHORIZED` | 인증 실패 |
| 403 | `FORBIDDEN` | 권한 부족 or tenant mismatch |
| 404 | `NOT_FOUND` | 리소스 없음 |
| 409 | `CONFLICT` | 상태 충돌 |
| 422 | `UNPROCESSABLE` | 스키마 OK, 비즈니스 룰 위반 |
| 429 | `RATE_LIMITED` | Rate limit 초과 |
| 500 | `INTERNAL_ERROR` | 서버 에러 |
| 503 | `SERVICE_UNAVAILABLE` | 외부 의존성 장애 |

## Domain-specific codes

(엔드포인트별 contract에서 선언. 여기에 중앙 등록.)

- (예시) `DOMAIN_CONFLICT_X`
- (프로젝트 진행하며 추가)
