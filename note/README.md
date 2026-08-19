# 학습 진도표 — Spring Boot 빈 · AOP · 프록시 · @Transactional

주 자료: [slog.gg/p/14164](https://www.slog.gg/p/14164) · 참조: `jhs512/p-14164-1`
진행 방식: 시각화 → 코드 매핑 → 자동 반영/커밋 (상세는 [CLAUDE.md](../CLAUDE.md))

## 진도

| 단원 | 주제 | 상태 | 노트 |
|------|------|------|------|
| 1 | 프로젝트 세팅 (Spring Boot 4 / Java 25 스캐폴드) | ✅ 완료 | 세팅 단원(코드 없음) |
| 2 | 컨트롤러 2개 + PersonService, `new`로 직접 생성 | ✅ 완료 | [02](02-무식하게-직접-생성.md) |
| 3 | `@Bean`으로 빈 등록, 생성자 주입 | ✅ 완료 | [03](03-Bean-등록-생성자주입.md) |
| 4 | `@Component`로 간편 빈 등록 | ✅ 완료 | [04](04-Component-스캔-자동등록.md) |
| 5 | 같은 타입 빈 2개 등록 + @Qualifier 선택 | ✅ 완료 | [05](05-같은타입-빈2개-Qualifier.md) |
| 6 | @Component 최대한, @Bean은 최소한 | ✅ 완료 | [06](06-Component최대-Bean최소.md) |
| 7 | ApplicationRunner (시작 시 자동 실행) | ✅ 완료 | [07](07-ApplicationRunner.md) |
| 8 | @Order로 실행 순서 제어 | ✅ 완료 | [08](08-Order-실행순서.md) |
| 9 | 직접 구현 클래스는 @Component가 편함 | ✅ 완료 | [09](09-러너-Component-자동등록.md) |
| 10 | ApplicationRunner는 @Bean+람다가 편함 | ✅ 완료 | [10](10-Runner-Bean-람다.md) |
| 11 | self 변수엔 필드주입+@Lazy 필요 | ⏳ 다음 | |
| 12~16 | @Lazy·프록시 개념, self에 @Lazy 붙인 이유 | ⬜ 예정 | |
| 17~23 | 프록시 경유 빈 · @Transactional · this vs self | ⬜ 예정 | |
| 24~34 | 명언(WiseSaying) CRUD 앱 (JPA, 마크다운, 패키지 구조) | ⬜ 예정 | |
| 35~37 | MySQL 전환 · 트랜잭션 쿼리 로그 분석 | ⬜ 예정 | |

## 로드맵 5부
1. **빈 등록**(2~10강) — 스프링이 객체를 대신 만들어 관리한다
2. **self와 프록시**(11~16강) — @Lazy로 자기 자신을 주입받는 모순 해결
3. **AOP·트랜잭션**(17~23강) — 프록시 전/후처리로 트랜잭션 자동 적용
4. **실전 CRUD**(24~34강) — 배운 것으로 진짜 앱 제작
5. **실무 심화**(35~37강) — 트랜잭션이 DB에서 실제로 도는 모습 관찰
