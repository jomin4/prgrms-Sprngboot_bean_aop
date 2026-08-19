# 4단원 · @Service(=@Component)로 간편 빈 등록

## 머릿속 그림
```
@Service (PersonService 클래스에 부착)
     │  @ComponentScan 이 com.back 훑다가 발견 → 자동 등록
     ▼
[ 스프링 컨테이너 ]  PersonService (빈 1개 · 공유)
     ▲          ▲
     │ 생성자 주입 │  (컨트롤러 코드는 3단원 그대로)
HomeController   PersonController
```
빈 등록 주체: 3단원 `AppConfig의 @Bean 메서드` → 4단원 `클래스의 @Service + 컴포넌트 스캔`.

## 핵심 내용
- `@Component` : 클래스에 붙이면 컴포넌트 스캔이 자동으로 빈 등록. 손으로 @Bean 안 써도 됨.
- `@Service`/`@Repository`/`@Controller` : `@Component`의 특수형(별칭). 기능 동일 + 역할 의미 부여.
  - `@Service`=서비스 계층, `@Repository`=저장소, `@Controller`=웹.
- `@ComponentScan` 은 `@SpringBootApplication` 안에 포함 → `com.back` 하위를 스캔.
- **언제 무엇?** 내가 만든 단순 클래스 → `@Component`(간편). 외부 라이브러리/복잡한 생성/조건부 → `@Bean`.
- 주입받는 쪽(컨트롤러)은 등록 방식이 바뀌어도 코드 변화 없음.

## 디버깅 정리 (실제 값)
- 기동 성공 + `No qualifying bean` 류 에러 없음 → @Service 등록 성공의 증거.
  (@Service 없으면 컨트롤러가 주입받을 빈이 없어 기동 실패.)
- `GET /`       → `main // 사람 수 : 3명`
- `GET /people` → `people // 사람 수 : 3명`
- 기동: `Started BackApplication in ~8.6s`.

## 파일
- `src/main/java/com/back/PersonService.java` (@Service 추가)
- `src/main/java/com/back/AppConfig.java` (@Bean 메서드 삭제 → 빈 껍데기 @Configuration)

## 완료 상태
✅ 기동/응답값 검증 통과. 커밋 `4단원: @Component 자동 빈등록`.
