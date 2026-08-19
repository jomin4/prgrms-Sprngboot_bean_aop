# 10단원 · ApplicationRunner는 @Bean+람다 조합이 편하다

## 머릿속 그림
```
클래스 파일(9단원) 삭제 → AppConfig 안 @Bean 으로 인라인
  ① 익명 클래스: new ApplicationRunner(){ run(){...} }      ┐
  ② 람다(권장):  args -> { work1(); work2(); }             ┴─ 같은 ApplicationRunner 빈
                                     (run() 하나뿐 = 함수형 인터페이스)
```

## 핵심 내용
- `ApplicationRunner`는 추상 메서드가 `run()` 하나뿐 → **함수형 인터페이스(SAM)**.
- 함수형 인터페이스는 별도 클래스 파일 없이 익명 클래스/람다로 값처럼 작성 가능.
- 람다가 가장 간결. 람다 본문에서 같은 클래스의 도우미(`work1()/work2()`) 호출 가능.
- 트레이드오프: 로직이 크면 별도 @Component 클래스가, 짧으면 @Bean+람다가 유리.
- ⭐ 씨앗: `work1()/work2()`는 11~16단원 `this` vs `self`(프록시/@Lazy) 설명의 주인공.

## 디버깅 정리 (실제 값)
- 콘솔:
  ```
  53: work1
  54: work2
  55: myApplicationRunner is running
  ```
  → 람다 러너(work1/work2) + 익명클래스 러너 모두 실행. @Order 없어 선후 미보장.

## 파일
- `MyApplicationRunner.java`, `MyApplicationRunner2.java` 삭제
- `AppConfig.java` (@Bean 익명클래스 러너 + @Bean 람다 러너 + work1/work2)

## 완료 상태
✅ 익명/람다 러너 실행 확인. 커밋 `10단원: ApplicationRunner @Bean+람다`.
1부(빈 등록, 1~10단원) 완료.
