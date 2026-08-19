# 5단원 · 같은 타입 빈 2개 등록 + 선택 주입(이름/@Qualifier)

## 머릿속 그림
```
AppConfig  @Bean × 2 ─▶ [ 컨테이너 ]
                          personRepository   (version=1)
                          personRepositoryV2 (version=2)  ◀── 선택
                                    ▲
                        타입만으론 애매(후보 2개) → 이름 또는 @Qualifier로 지목
                                    │
                              PersonService
```
같은 타입(PersonRepository)이라도 **@Bean 이름을 달리하면 여러 개** 등록 가능.

## 핵심 내용
- `@Bean` 메서드 이름 = 빈 이름. → `personRepository`(v1), `personRepositoryV2`(v2) 2개 등록.
- 같은 타입 후보가 여럿이면 타입만으로 주입 불가 → **지목 필요**.
  - **① 필드/파라미터 이름 매칭:** 필드명을 `personRepositoryV2`로 → 같은 이름 빈 주입(005-1).
  - **② @Qualifier("빈이름"):** 이름 의존 없이 명시적으로 지목(005-2). 더 안전/명확.
- 이런 "같은 타입 다중 등록"은 `@Component`로 불가 → `@Bean`이 필요한 대표 사례.

## 디버깅 정리 (실제 값)
- `PersonRepository.count()`가 자기 버전을 출력하도록 해서 어느 빈이 일하는지 증명.
- 005-1(이름 매칭): 콘솔 `PersonRepository(v2)` → v2 주입 확인.
- 005-2(@Qualifier): 필드명을 일반명으로 바꿔도 콘솔 `PersonRepository(v2)` 유지.
- 응답: `GET /` → `main // 사람 수 : 3명`, `GET /people` → `people // 사람 수 : 3명`.

## 파일
- `src/main/java/com/back/PersonRepository.java` (신규, version 필드)
- `src/main/java/com/back/AppConfig.java` (@Bean 2개)
- `src/main/java/com/back/PersonService.java` (→ @Qualifier 최종형)

## 완료 상태
✅ v2 선택 증명(이름/@Qualifier 둘 다). 커밋 `5단원: 같은 타입 빈 2개·@Qualifier 선택`.
