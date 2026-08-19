# 9단원 · 직접 구현한 클래스면 @Bean보다 @Component가 편하다

## 머릿속 그림
```
MyApplicationRunner  @Component @Order(2) ─┐
MyApplicationRunner2 @Component @Order(2) ─┴─ 컴포넌트 스캔 ─▶ [컨테이너] 러너 2개 → run() ×2

AppConfig: @Bean 러너 메서드 2개 삭제 → @Bean int version() 만 남음
```
등록 위치: AppConfig(@Bean) → 러너 클래스 자신(@Component). 6단원 원칙을 러너에 적용.

## 핵심 내용
- 내가 만든 클래스(러너 구현체)는 `@Component`를 붙여 자동 등록하는 게 간결.
- `@Order`도 클래스 레벨에 직접 부착 가능 → 8단원의 @Bean 위 @Order를 클래스로 이동.
- AppConfig가 홀쭉해짐(값 빈 version만). @Bean은 정말 필요한 것(값/외부)만.
- 원본 강의는 두 러너 모두 @Order(2)로 둠 → 동점이면 실행 순서 미보장(이 단원 초점은 순서 아님).

## 디버깅 정리 (실제 값)
- AppConfig에서 러너 @Bean 삭제 후에도 콘솔:
  ```
  53: MyApplicationRunner is running
  54: MyApplicationRunner2 is running
  ```
  → @Component 자동 등록으로 둘 다 run() 실행 확인.

## 파일
- `AppConfig.java` (@Bean 러너 2개 삭제)
- `MyApplicationRunner.java` / `MyApplicationRunner2.java` (@Component @Order(2) 부착)

## 완료 상태
✅ @Component 자동 등록으로 러너 실행 확인. 커밋 `9단원: 러너 @Component 자동등록`.
