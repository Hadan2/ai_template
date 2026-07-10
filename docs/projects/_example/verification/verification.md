# {{PROJECT}} — 검증 지침 (Verification)

> 역할: 코드 변경 후 "무엇을 실행/확인해야 하는가"를 적는다.
> 테스트 프레임워크나 배포 방식은 프로젝트마다 다르므로, 이 문서는 검증 인터페이스만 제공한다.

## 자동 검증 명령

> 적용 가능한 계층을 **Unit → Integration → App(E2E)** 순서로 실행한다.
> `verify`/`run` skill을 추가하거나 제공하는 환경에서는 이 절을 검증 명령의 원본으로 읽고 같은 순서로 실행·보고한다.

### Unit

| 적용 대상 | 명령 | 성공 기준 | 비고 |
|---|---|---|---|
| {{함수·클래스·모듈 단위 변경}} | {{예: npm test -- --runInBand / dotnet test --filter Unit / pytest tests/unit / cargo test --lib}} | exit code 0 | {{테스트 위치·필터}} |

### Integration

| 적용 대상 | 명령 | 성공 기준 | 비고 |
|---|---|---|---|
| {{DB·파일·프로세스·서비스 간 연동 변경}} | {{예: npm run test:integration / dotnet test --filter Integration / pytest tests/integration}} | exit code 0 | {{필요 서비스·fixture}} |

### App (E2E)

| 적용 대상 | 명령 | 성공 기준 | 비고 |
|---|---|---|---|
| {{실행 앱·사용자 시나리오·전체 흐름 변경}} | {{예: npm run test:e2e / playwright test / dotnet test --filter E2E}} | exit code 0 + {{주요 시나리오 기준}} | {{실행 환경·포트·계정}} |

### 보조 검사

| 검사 | 명령 | 성공 기준 | 비고 |
|---|---|---|---|
| 빌드 | {{예: npm run build / dotnet build}} | exit code 0 | {{선택}} |
| 정적 검사 | {{예: npm run lint / ruff check / dotnet format --verify-no-changes}} | exit code 0 | {{선택}} |

## 수동 검증

| 변경 종류 | 확인할 것 | 확인 주체 |
|---|---|---|
| {{UI/화면 변경}} | {{화면, 스크린샷, 주요 흐름}} | {{AI/사용자}} |
| {{외부 시스템/API/장비 연동}} | {{실제 응답, 로그, 상태 변화}} | 사용자 |
| {{성능/대용량 경로}} | {{측정값, 기준 초과 여부}} | {{AI/사용자}} |

## 검증 불가 시 보고 규칙

- 적용 대상인 계층의 명령이 비어 있거나 플레이스홀더 상태면 `검증 명령 미정의(<Unit|Integration|App/E2E>)`라고 보고한다.
- **검증 명령이 미정의된 계층을 임의로 통과 처리하지 않는다.** 실행하지 않은 검증은 성공·통과로 기록할 수 없다.
- 외부 시스템, 실물 장비, 계정, 비밀값이 필요하면 임의로 통과 처리하지 않는다.
- 실행하지 못한 검증은 사유와 함께 남긴다.
- 빌드/테스트 통과와 실제 동작 검증을 구분해서 보고한다.
