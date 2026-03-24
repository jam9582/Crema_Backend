# Crema Backend 리팩토링 로그

> 최종 업데이트: 2026-03-24

## 리팩토링 진행 상태

| # | 카테고리 | 항목 | 우선순위 | 상태 |
|---|---------|------|---------|------|
| 1 | 응답 통일 | Response / ApiResponse 이중 래퍼 통합 | HIGH | ✅ 완료 |
| 2 | 인증 중복 | 컨트롤러 인증 체크 중복 제거 (30+ 곳) | HIGH | ✅ 완료 |
| 3 | 코드 중복 | 날짜/시간 변환 유틸리티 클래스 추출 | HIGH | ✅ 완료 |
| 4 | 코드 중복 | ChatTopic 조회/생성 패턴 공통 메서드 추출 | HIGH | ✅ 완료 |
| 5 | 코드 중복 | 예약 매핑 로직 중복 제거 (GuideMeService) | HIGH | ✅ 완료 |
| 6 | 긴 메서드 | GuideMeService 헬퍼 메서드 추출 (732→593줄) | HIGH | ✅ 완료 |
| 7 | 긴 메서드 | GuideService 헬퍼 메서드 추출 | HIGH | ✅ 완료 |
| 8 | 긴 메서드 | ReservationService.createReservation() — 단계별 구분 명확, 현상 유지 | HIGH | ⏭️ 스킵 |
| 9 | 네이밍 | DTO 네이밍 — 의미적 구분 존재, 현상 유지 | MEDIUM | ⏭️ 스킵 |
| 10 | 네이밍 | 메서드명 — register(프로필)/create(리소스) 구분 유지 | MEDIUM | ⏭️ 스킵 |
| 11 | 예외 처리 | RuntimeException → BaseException 통일 (VideoCall) | HIGH | ✅ 완료 |
| 12 | 예외 처리 | IllegalArgumentException — 엔티티 guard, 서비스에서 catch 처리 중 | MEDIUM | ⏭️ 스킵 |
| 13 | 예외 처리 | 미완성 에러 코드 주석 정리 (INVALID_SURVEY 이미 사용 중) | MEDIUM | ✅ 완료 |
| 14 | 아키텍처 | 컨트롤러 validation — 최소한의 null 체크, 현상 유지 | MEDIUM | ⏭️ 스킵 |
| 15 | 아키텍처 | 파일 업로드 — 트랜잭션 일관성상 서비스에 유지 적절 | MEDIUM | ⏭️ 스킵 |
| 16 | 데드 코드 | Survey 엔티티 중복 제거 — domain/survey/ 패키지 삭제 | LOW | ✅ 완료 |
| 17 | 보안 | DebugController/TestAuthController — @Profile({"local","dev"})로 차단 확인 | CRITICAL | ✅ 완료 |
| 18 | 보안 | CORS 설정 — allowedOriginPatterns 적절, 검증 완료 | CRITICAL | ✅ 완료 |
| 19 | 엔티티 | Reservation 상태 전이 — decideReservation에서 PENDING→CONFIRMED/CANCELLED만 허용 | MEDIUM | ⏭️ 스킵 |
| 20 | 설정 | 매직 넘버 — 문맥상 명확, ErrorStatus 메시지로 설명됨 | LOW | ⏭️ 스킵 |

---

## 상세 내역

### 1. Response / ApiResponse 이중 래퍼 통합
- **현황**: `Response<T>`와 `ApiResponse<T>` 두 개의 응답 래퍼가 혼용
  - Guide, Reservation API → `Response<T>`
  - Member, VideoCall API → `ApiResponse<T>`
- **목표**: 하나의 응답 래퍼로 통일
- **관련 파일**:
  - `global/common/response/Response.java`
  - `global/common/exception/response/ApiResponse.java`
  - 모든 Controller 파일

### 2. 컨트롤러 인증 체크 중복 제거
- **현황**: `if(userDetails == null) throw new BaseException(ErrorStatus.UNAUTHORIZED)` 패턴이 30곳 이상 반복
- **목표**: AOP 또는 커스텀 어노테이션으로 공통화
- **관련 파일**:
  - `guide/controller/GuideController.java`
  - `guide/controller/GuideMeController.java`
  - `reservation/controller/ReservationController.java`
  - `member/controller/MemberController.java`

### 3. 날짜/시간 변환 유틸리티 추출
- **현황**: 날짜 파싱, 요일 변환, 시간 범위 포맷 로직이 3개 서비스에 중복
- **목표**: `DateTimeConverterUtil` 유틸리티 클래스 생성
- **관련 파일**:
  - `guide/service/GuideService.java` (238-257)
  - `guide/service/GuideMeService.java` (580-595, 660-671)
  - `reservation/service/ReservationService.java` (290-304)

### 4. ChatTopic 조회/생성 패턴 공통화
- **현황**: `findByTopicName().orElseGet(() -> save(new ChatTopic(...)))` 패턴 3곳 반복
- **목표**: `getOrCreateChatTopic()` 메서드 추출
- **관련 파일**:
  - `guide/service/GuideMeService.java` (148-151, 438-441)
  - `member/service/MemberCoffeeChatService.java` (169-176)

### 5. 예약 매핑 로직 중복 제거
- **현황**: `getPendingReservations()`와 `getAllReservations()`에 거의 동일한 매핑 로직
- **목표**: 공통 매핑 메서드 추출
- **관련 파일**:
  - `guide/service/GuideMeService.java` (560-608, 637-683)

### 6-8. 긴 메서드 분리
- GuideMeService (732줄) - registerGuideExperience 등 분리
- GuideService.getGuides() (74줄) - 필터/정렬/페이징 분리
- ReservationService.createReservation() (91줄) - 검증/파일/생성 분리

### 9-10. 네이밍 통일
- DTO: `*ResponseDTO` 패턴으로 통일 (MemberInfo → MemberInfoResponseDTO 등)
- 메서드: create/register/set → 의미에 맞게 통일

### 11-13. 예외 처리 통일
- VideoCallController: RuntimeException → BaseException
- Member 엔티티: IllegalArgumentException → 도메인 예외
- ReservationService: TODO 주석 에러코드 구현

### 14-15. 아키텍처 개선
- 컨트롤러 내 DTO 생성 로직 서비스로 이동
- 파일 업로드 로직 분리

### 16. 데드 코드 정리
- `domain/survey/entity/Survey.java` vs `domain/reservation/entity/Survey.java` 중복 확인

### 17-18. 보안 점검
- DebugController, TestAuthController @Profile 확인
- SecurityConfig CORS 설정 검증

### 19. 엔티티 개선
- Reservation 상태 전이 로직 (PENDING → CONFIRMED/CANCELLED만 허용 등)

### 20. 설정 개선
- 페이지 크기(20), 주제 제한(5), 해시태그 제한(5), 경험 제한(6) 등 상수화

---

## 완료된 리팩토링

### #1 Response / ApiResponse 이중 래퍼 통합 (2026-03-23)
- `Response<T>` 클래스 삭제 (`global/common/response/Response.java`)
- 4개 컨트롤러를 `ApiResponse<T>`로 통일:
  - `GuideController.java` (13개 엔드포인트)
  - `GuideMeController.java` (18개 엔드포인트)
  - `ReservationController.java` (6개 엔드포인트)
  - `ReviewController.java` (2개 엔드포인트)
- `ApiResponse`에 `onSuccess(String message, T result)` 편의 메서드 추가
- JSON 응답 필드가 `data` → `result`로 변경됨 (프론트엔드 수정 필요)

### #2 컨트롤러 인증 체크 중복 제거 (2026-03-23)
- `@LoginMemberId` 커스텀 어노테이션 + `LoginMemberIdResolver` 생성
- `WebMvcConfig`에 리졸버 등록
- 9개 컨트롤러에서 40곳의 `if(userDetails == null) throw` 패턴 제거:
  - GuideController, GuideMeController, ReservationController, ReviewController
  - VideoCallController, VideoCallFileController, AuthController
  - MemberController, MemberCoffeeChatController
- `@AuthenticationPrincipal` + null 체크 3줄 → `@LoginMemberId String memberId` 1줄로 축소
- VideoCallController의 `RuntimeException` → `BaseException` 변경 (보안 개선 포함)

### #13, #16-18 예외주석 정리, 데드코드 삭제, 보안 검증 (2026-03-24)
- #13: `ReservationService`의 미완성 에러코드 주석 제거 (INVALID_SURVEY 이미 사용 중)
- #16: `domain/survey/` 패키지 삭제 — `@Entity` 주석 처리된 미사용 Survey 클래스
- #17: DebugController/TestAuthController `@Profile({"local","dev"})` 적용 확인
- #18: CORS `allowedOriginPatterns` + `allowCredentials(true)` 적절 구성 확인

### #11 RuntimeException → BaseException 통일 (2026-03-24)
- 프로덕션 코드의 RuntimeException 7곳을 BaseException으로 변환
  - `VideoCallService.java` — 참가자 조회, 세션 나가기, 세션 종료 (3곳)
  - `BasicVideoCallService.java` — 회원 조회, OpenVidu 연결, 화면공유 시작/중지 (4곳)
  - `OpenViduRetryHelper.java` — 재시도 실패, 인터럽트 (2곳)
- 새 ErrorStatus 추가: SESSION_LEAVE_FAILED, SESSION_CLOSE_FAILED, SCREEN_SHARE_START/STOP_FAILED, OPENVIDU_RETRY_FAILED
- 테스트 서비스(BasicVideoCallTestService)는 대상 제외

### #6-7 긴 메서드 분리 — 헬퍼 메서드 추출 (2026-03-24)
- **GuideMeService** (732→593줄):
  - `findGuideByMemberId(String)` 헬퍼로 16곳의 가이드 조회 보일러플레이트 제거
  - `buildCoffeeChatResponse(Guide)` 헬퍼로 `getMyCoffeeChat`/`registerGuideCoffeeChat` 응답 빌드 중복 제거
- **GuideService**:
  - `findGuideById(Long)` + `findAndValidateGuide(Long, String)` 헬퍼로 12곳의 조회+접근검증 보일러플레이트 제거
- **#8 ReservationService.createReservation**: 91줄이나 단계별로 명확히 구분되어 있어 추가 분리 불필요

### #5 예약 매핑 로직 중복 제거 (2026-03-24)
- `GuidePendingReservationResponseDTO`에 `from(Reservation)` 팩토리 메서드 추가
  - Survey/TimeUnit null 안전 처리 + DateTimeUtil 변환 로직 DTO로 이동
- `GuideMeService.getPendingReservations()` — 20줄 → 메서드 레퍼런스 1줄
- `GuideMeService.getAllReservations()` — 20줄 → 메서드 레퍼런스 1줄
- GuideMeService에서 불필요 import 제거 (TimeType, Survey, DateTimeUtil, LocalDateTime)

### #4 ChatTopic 조회/생성 패턴 공통화 (2026-03-23)
- `ChatTopicService` 생성 (`globalTag/service/ChatTopicService.java`)
  - `getOrCreate(TopicNameType)` 메서드: DB에 없으면 생성, 있으면 반환
- 3곳의 중복 패턴 제거:
  - `GuideMeService.java` - 주제 등록 시 (line 148-151)
  - `GuideMeService.java` - 경험 등록 시 (line 438-441)
  - `MemberCoffeeChatService.java` - `findOrCreateChatTopic()` private 메서드 삭제
- `MemberCoffeeChatService`에서 불필요해진 `ChatTopicRepository` 의존성 제거

### #3 날짜/시간 변환 유틸리티 추출 (2026-03-23)
- `DateTimeUtil` 유틸리티 클래스 생성 (`global/common/util/DateTimeUtil.java`)
  - `toDayType()`, `toDateString()`, `toDayOfWeekDescription()`, `toTimeRange()` 메서드
- 4개 파일에서 중복 `convertToDayType()` 메서드 및 인라인 날짜 변환 제거:
  - `GuideMeService.java` - 2곳
  - `GuideService.java` - 1곳
  - `ReservationService.java` - 1곳
  - `MemberCoffeeChatResponse.java` - 1곳
