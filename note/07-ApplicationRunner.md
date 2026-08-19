# 7단원 · ApplicationRunner (시작 시 run() 자동 실행)

## 머릿속 그림 (기동 타임라인)
```
① 기동 시작 → ② 빈 등록 완료 → (Started 로그) → ③ 등록된 ApplicationRunner.run() 자동 실행 → ④ ready
                                                     └ runner 2개 → 콘솔 "MyApplicationRunner is running" × 2
```

## 핵심 내용
- `ApplicationRunner` 구현체의 `run(ApplicationArguments args)` 는 스프링부트가 자동 호출.
- 호출 시점: **`Started ...` 로그 직후**(callRunners 단계), 앱이 완전히 ready 되기 직전.
- 용도: 초기 데이터 삽입, 외부 연결 테스트, 상태 점검 등 시작 시 1회 작업.
- 여러 개 등록 가능 → 등록된 개수만큼 run() 실행(순서는 8단원 @Order로 제어).
- 여기선 개념용으로 @Bean 2개 등록(9·10단원에서 @Component/람다로 개선 예정).

## 디버깅 정리 (실제 값) — 예상 교정 포인트
- 처음엔 "Started 직전"으로 생각했으나, 실제 로그는:
  ```
  52: Started BackApplication in 8.66 seconds ...
  53: MyApplicationRunner is running
  54: MyApplicationRunner is running
  ```
  → run()은 **Started 로그 다음**에 실행됨(최신 스프링부트: logStarted → callRunners 순서). 출력 2회.

## 파일
- `src/main/java/com/back/MyApplicationRunner.java` (신규, implements ApplicationRunner)
- `src/main/java/com/back/AppConfig.java` (@Bean ApplicationRunner 2개 추가)

## 완료 상태
✅ run() 자동 2회 실행 + 실행 시점(Started 직후) 확인. 커밋 `7단원: ApplicationRunner 자동 실행`.
