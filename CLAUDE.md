# CLAUDE.md — 프로젝트 진행 규약 (세션 간 유지)

## 학습 주제
Spring Boot의 **컨트롤러 · 빈(Bean) · AOP · 프록시 · @Transactional**.
성장형 학습 프로젝트. **사용자가 학습 주체**, Claude는 강사/보조. 모든 진행은 **한국어**.

## 학습 자료
- 주 자료: https://www.slog.gg/p/14164 (한국어, 장희성, 37강)
- 참조 코드: `jhs512/p-14164-1` — **커밋 001~037 = 1~37강과 1:1 대응** (베이스 `p-13963-1`)
- 레퍼런스 클론(강별 정답 diff 참고용): 세션 스크래치패드 `scratchpad/ref-repo`
  (초기화되면 재클론: `git clone https://github.com/jhs512/p-14164-1.git`)
- ⚠️ slog.gg/github 직접 WebFetch는 context-mode 리다이렉트로 막힘 → GitHub raw/API는 `ctx_execute`의 fetch로 가져올 것.

## 진행 방식 — 매 사이클 3단계 (순서 고정) · 시각화 주도, 빠른 진행
사용자는 그림+코드 매핑으로 빠르게 이해하고, **타이핑·git은 Claude에 위임**한다.
1. **구체적 시각화:** 이번 단원의 구조·흐름·관계를 **다이어그램으로 먼저** 보여준다.
   인라인 렌더링 도구(`mcp__visualize__show_widget`) 사용. 첫 호출 전 `read_me` 먼저.
2. **코드 매핑 설명:** 그림의 각 요소 → 실제 코드/실행값을 매핑해 한 흐름으로 설명(파일별 나열 금지).
3. **자동 반영 + 커밋:** Claude가 **코드를 직접 작성** → **빌드/실행으로 검증** → **note 기록** → **커밋+push 자동**.
   사용자는 타이핑하지 않는다(원하는 파일만 요청 시 넘겨줌).

## 핵심 원칙
- 한 사이클 = 개념/기능 **하나** + **통과 조건**(빌드/실행/테스트 성공).
- **작은 수직 슬라이스**로 진행. 한 번에 다 주지 않는다.
- 이미 아는 내용 **반복 설명 금지**. 아는 지점부터 이어간다.
- **깨진 코드 금지:** 커밋 전 Claude가 먼저 빌드/실행으로 검증. 검증용 임시코드는 반드시 원복.
- 실제 실행값(로그·쿼리 파라미터·변수·객체·분기결과)으로 "무슨 값이 어떻게 처리됐는지" 확인.
- 사이클 완료: 코드 반영 → 검증 통과 → `note/` 기록 → 커밋+push → 다음. 실패 시 함께 진단.

## 기록 규칙 (note/ 폴더)
- 단원마다 `note/NN-제목.md`: **머릿속 그림 요약 · 핵심 내용 · 디버깅 정리(실제 값) · 완료 상태.**
- 전체 개요/진도: `note/README.md` 진도표로 유지.

## Git 자동화
- 사용자는 git을 신경 쓰지 않는다. 단원 검증 통과 시 Claude가 직접 커밋+push.
- 원격: `https://github.com/jomin4/prgrms-Sprngboot_bean_aop` (Public, `origin`, `main`).
  규칙: 레포명 `prgrms-{폴더명}`. gh 계정 `jomin4` 인증됨.
- 커밋 메시지: **의미 있는 한국어**, 형식 `N단원: 제목` (묶음은 `A~B단원: 제목`).
- 헬퍼: `./scripts/save-lesson.sh <N> "<제목>"` → `N단원: 제목` 커밋 + push.

## 기술 스택
Spring Boot 4.0.6, Java 25(Temurin 25.0.3 설치됨), Gradle Kotlin DSL(wrapper).
의존성: JPA / WebMVC / Lombok / H2 / DevTools. 패키지 `com.back`, 메인 `BackApplication`.
Spring Boot 4 새 명명(`spring-boot-starter-webmvc`, `spring-boot-h2console`) 사용.

## 진행 상태
- 1단원(프로젝트 세팅): ✅ 완료. 스캐폴드 + 원격 + 자동화 세팅 완료.
- 2단원(컨트롤러 2개 + PersonService, new 직접 생성): ✅ 완료(검증/커밋됨).
- 3단원(@Bean 빈 1개 등록 + 생성자 주입 공유, actuator 추가): ✅ 완료(빈 1회 생성 증명).
- 4단원(@Service=@Component + 컴포넌트 스캔 자동 등록, AppConfig @Bean 삭제): ✅ 완료.
- 5단원(같은 타입 빈 2개 @Bean 등록, 이름/@Qualifier로 v2 선택 주입): ✅ 완료(v2 출력 증명).
- 6단원(@Repository 자동등록 + @Bean은 값(int 55)만, 의존성 그래프): ✅ 완료(v55 주입 증명).
- 7단원(ApplicationRunner 구현체 @Bean 2개, 시작 시 run() 자동 2회): ✅ 완료(Started 직후 실행 확인).
- 8단원(@Order(1)/@Order(2)로 러너 실행 순서 뒤집기): ✅ 완료(Runner2 먼저 출력 증명).
- 9단원(러너 클래스에 @Component @Order 직접 부착, AppConfig @Bean 러너 삭제): ✅ 완료.
- 10단원(러너 클래스 삭제→AppConfig @Bean 익명클래스/람다, work1·work2 도우미): ✅ 완료.
- **1부(빈 등록, 1~10단원) 완료.**
- **다음: 11단원 — self 변수를 만들려면 필드주입 + @Lazy가 필요하다 (2부 프록시 시작).**
- 상세 진도표는 `note/README.md` 참조.
