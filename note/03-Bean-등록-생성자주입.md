# 3단원 · @Bean 으로 빈 1개 등록 + 생성자 주입으로 공유

## 머릿속 그림
```
        AppConfig(@Configuration)
        └ @Bean personService()  ── 1회 생성 ──▶  [ 스프링 컨테이너 ]
                                                   PersonService (빈 1개)
                                                        ▲        ▲
                                             생성자 주입 │        │ 생성자 주입 (같은 1개)
                                        HomeController          PersonController
```
2단원의 인스턴스 ①② → **하나의 공유 빈**으로 합쳐졌다.

## 핵심 내용
- `@Configuration` : 빈 레시피를 담은 설정 클래스 표시.
- `@Bean` : 메서드가 반환하는 객체를 컨테이너에 등록. 기본 **싱글톤**(1개만 유지).
- 컨트롤러: `new` 제거 → `private final PersonService personService;` (값 없는 final).
- `@RequiredArgsConstructor`(Lombok) : final 필드를 받는 생성자 자동 생성 →
  스프링이 그 생성자에 컨테이너의 빈을 넣어줌 = **생성자 주입(DI)**.
- `spring-boot-starter-actuator` 추가 : `/actuator/beans`로 등록된 빈/관계 확인 가능.

## 디버깅 정리 (실제 값)
- `AppConfig.personService()` 안의 println = **정확히 1회** 출력
  → 컨트롤러 2개가 같은 빈 1개를 공유함을 증명.
  (Windows 콘솔 cp949라 로그엔 `personService �� ������!`로 깨져 보이나 코드 정상.)
- `GET /`       → `main // 사람 수 : 3명`
- `GET /people` → `people // 사람 수 : 3명`
- 기동: `Started BackApplication in ~7.7s`.

## 파일
- `build.gradle.kts` (actuator 추가)
- `src/main/java/com/back/AppConfig.java` (신규)
- `src/main/java/com/back/HomeController.java` / `PersonController.java` (new 제거 → 주입)

## 완료 상태
✅ 빈 1회 생성 증명 + 응답값 검증 통과. 커밋 `3단원: @Bean 등록·생성자 주입`.
