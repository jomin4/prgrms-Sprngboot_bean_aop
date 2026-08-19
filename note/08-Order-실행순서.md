# 8단원 · @Order로 ApplicationRunner 실행 순서 제어

## 머릿속 그림
```
선언 순서                     @Order 오름차순 정렬        실행 순서(콘솔)
myApplicationRunner  @Order(2) ───────────────▶ ① MyApplicationRunner2 is running  (@Order 1)
myApplicationRunner2 @Order(1)                   ② MyApplicationRunner  is running  (@Order 2)
```
선언 순서와 무관하게 @Order 작은 값이 먼저.

## 핵심 내용
- `@Order(n)` : 빈/러너 실행(정렬) 우선순위. **작은 숫자 = 먼저**.
- 여러 ApplicationRunner는 실행 전 @Order로 오름차순 정렬 후 순차 실행.
- @Order 없으면 기본은 등록 순서(불확실할 수 있음) → 순서가 중요하면 명시.
- 어느 러너가 도는지 구분하려 `MyApplicationRunner2`(다른 출력문) 추가.

## 디버깅 정리 (실제 값)
- 선언: myApplicationRunner(@Order2) → myApplicationRunner2(@Order1).
- 콘솔 실제 순서:
  ```
  53: MyApplicationRunner2 is running   (@Order 1, 먼저)
  54: MyApplicationRunner  is running   (@Order 2, 나중)
  ```
  → 선언 역순으로 실행됨 = @Order 작동 증명.

## 파일
- `src/main/java/com/back/MyApplicationRunner2.java` (신규)
- `src/main/java/com/back/AppConfig.java` (@Order(2)/@Order(1) 부여, Runner2 반환)

## 완료 상태
✅ @Order로 실행 순서 뒤집힘 확인. 커밋 `8단원: @Order 실행 순서 제어`.
