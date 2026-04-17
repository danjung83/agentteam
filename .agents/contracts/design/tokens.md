# Design Tokens — SSOT

Designer 소유. 토큰 이외의 값은 UI 코드에 등장 금지.

## Source of truth

실제 token 값은 프로젝트의 styling 시스템 (예: `packages/ui/src/tokens.ts`, Tailwind config, CSS custom properties)에 정의.
이 파일은 **의미적 이름과 사용처**를 설명하는 메타 문서.

## Color

### Brand
- `brand/primary`
- `brand/primary-hover`
- `brand/secondary`

### Neutral
- `neutral/0` ~ `neutral/900`

### Semantic
- `semantic/success`
- `semantic/warning`
- `semantic/danger`
- `semantic/info`

### Surface
- `surface/base`
- `surface/raised`
- `surface/overlay`

## Typography

- `font/family/sans` — [FILL IN preferred font]
- `font/size/{xs|sm|md|lg|xl|2xl|3xl}`
- `font/weight/{regular|medium|semibold|bold}`
- `line-height/{tight|normal|relaxed}`

## Spacing

- `space/{0|1|2|3|4|5|6|8|10|12|16|20|24}`

## Radius

- `radius/{none|sm|md|lg|full}`

## Shadow

- `shadow/{sm|md|lg|overlay}`

## Motion

- `motion/duration/{fast|normal|slow}`
- `motion/easing/{in|out|in-out|spring}`

## Z-index

- `z/{base|dropdown|sticky|modal|toast|tooltip}`

## Breakpoints

- `bp/{sm|md|lg|xl|2xl}`

---

## Change policy

- 신규 토큰 추가: Designer 단독 가능
- 기존 토큰 값 변경: ADR + PM 승인 (전역 영향)
