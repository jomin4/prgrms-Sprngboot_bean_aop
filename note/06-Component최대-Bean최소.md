# 6단원 · @Component 최대한, @Bean 최소한 (의존성 그래프)

## 머릿속 그림 (의존성/주입 그래프)
```
version(@Bean·55) ─▶ PersonRepository(@Repository) ─▶ PersonService(@Service) ─▶ 컨트롤러 2개(@Controller)
   보라=값 1개(최소)         └────────── 초록 = @Component 계열 자동 등록(최대) ──────────┘
```
왼→오 = 주입 흐름. 클래스는 전부 자동(@Component 계열), 딱 하나 '값(int 55)'만 @Bean.

## 핵심 내용
- 원칙: **내가 만든 클래스 → @Component 계열(자동)**, **클래스가 아닌 값/설정 → @Bean(최소)**.
- `PersonRepository` : `@Repository`(=@Component 특수형)로 자동 등록. 5단원 @Bean 2개 폐기.
- `AppConfig` : `@Bean int version() { return 55; }` 하나만. int 값은 스캔 불가 → @Bean이 정당.
- `@RequiredArgsConstructor`가 만든 `PersonRepository(int version)` 생성자에 version 빈(55) 주입.
- 같은 타입 후보가 1개로 줄어 `PersonService`의 `@Qualifier` 제거 → 단순 @RequiredArgsConstructor 복귀.

## 디버깅 정리 (실제 값)
- 콘솔: `PersonRepository(v55)` × 2 (GET / , GET /people 각 1회) → version 55 주입 증명.
- 응답: `main // 사람 수 : 3명`, `people // 사람 수 : 3명`.

## 파일
- `PersonRepository.java` (@Repository 추가)
- `AppConfig.java` (@Bean int version()=55 만 남김)
- `PersonService.java` (@Qualifier 제거, @RequiredArgsConstructor)

## 완료 상태
✅ v55 주입 증명. 커밋 `6단원: @Component 최대·@Bean 최소`.
