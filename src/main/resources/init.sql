-- ===========================
-- Crema 프로젝트 초기 데이터 삽입 SQL
-- ===========================

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE notification;
TRUNCATE TABLE candidate;
TRUNCATE TABLE meeting_room;
TRUNCATE TABLE hash_tag;
TRUNCATE TABLE experience_detail;
TRUNCATE TABLE experience_group;
TRUNCATE TABLE review_experience;
TRUNCATE TABLE review;
TRUNCATE TABLE time_unit;
TRUNCATE TABLE reservation;
TRUNCATE TABLE survey_file;
TRUNCATE TABLE survey;
TRUNCATE TABLE time_slot;
TRUNCATE TABLE guide_schedule;
TRUNCATE TABLE guide_chat_topic;
TRUNCATE TABLE guide_job_field;
TRUNCATE TABLE guide;
TRUNCATE TABLE member_chat_topic;
TRUNCATE TABLE chat_topic;
TRUNCATE TABLE member_job_field;
TRUNCATE TABLE member;

-- SET FOREIGN_KEY_CHECKS = 1; -- 데이터 입력 후 재활성화 (파일 말미)

-- Member: ROOKIE 5명, GUIDE 5명
INSERT INTO member (id, nickname, role, point, profile_image_url, description, provider, provider_id, is_deleted, created_at) VALUES
  -- ROOKIE
  ('ROOKIE001', '김신입', 'ROOKIE', 100, 'https://i.pravatar.cc/150?img=1', '백엔드 개발자를 꿈꾸는 신입', 'GOOGLE', 'google_rookie_001', false, NOW()),
  ('ROOKIE002', '박주니어', 'ROOKIE', 150, 'https://i.pravatar.cc/150?img=2', '프론트엔드 지망생', 'KAKAO', 'kakao_rookie_002', false, NOW()),
  ('ROOKIE003', '이취준생', 'ROOKIE', 80, 'https://i.pravatar.cc/150?img=3', '데이터 분석가 지망', 'GOOGLE', 'google_rookie_003', false, NOW()),
  ('ROOKIE004', '최개발자', 'ROOKIE', 200, 'https://i.pravatar.cc/150?img=4', '풀스택 지망생', 'KAKAO', 'kakao_rookie_004', false, NOW()),
  ('ROOKIE005', '정면접러', 'ROOKIE', 50, 'https://i.pravatar.cc/150?img=5', '면접 준비 중', 'GOOGLE', 'google_rookie_005', false, NOW()),
  -- GUIDE
  ('GUIDE001', '김백엔드', 'GUIDE', 500, 'https://i.pravatar.cc/150?img=11', '네이버 백엔드 5년차', 'GOOGLE', 'google_guide_001', false, NOW()),
  ('GUIDE002', '이프론트', 'GUIDE', 450, 'https://i.pravatar.cc/150?img=12', '카카오 프론트 4년차', 'KAKAO', 'kakao_guide_002', false, NOW()),
  ('GUIDE003', '박풀스택', 'GUIDE', 600, 'https://i.pravatar.cc/150?img=13', '토스 7년차', 'GOOGLE', 'google_guide_003', false, NOW()),
  ('GUIDE004', '최데이터', 'GUIDE', 400, 'https://i.pravatar.cc/150?img=14', '삼성 데이터 3년차', 'KAKAO', 'kakao_guide_004', false, NOW()),
  ('GUIDE005', '정시큐리티', 'GUIDE', 550, 'https://i.pravatar.cc/150?img=15', 'LINE 보안 6년차', 'GOOGLE', 'google_guide_005', false, NOW());

-- ===========================
-- Member Job Field
INSERT INTO member_job_field (member_id, job_name) VALUES
  ('ROOKIE001', 'IT_DEVELOPMENT_DATA'),
  ('ROOKIE002', 'IT_DEVELOPMENT_DATA'),
  ('ROOKIE003', 'RESEARCH_RND'),
  ('ROOKIE004', 'IT_DEVELOPMENT_DATA'),
  ('ROOKIE005', 'IT_DEVELOPMENT_DATA'),
  ('GUIDE001', 'IT_DEVELOPMENT_DATA'),
  ('GUIDE002', 'IT_DEVELOPMENT_DATA'),
  ('GUIDE003', 'IT_DEVELOPMENT_DATA'),
  ('GUIDE004', 'RESEARCH_RND'),
  ('GUIDE005', 'IT_DEVELOPMENT_DATA');

-- ===========================
-- Chat Topic (모든 ENUM 값)
INSERT INTO chat_topic (topic_name) VALUES
  ('UNDEFINED'),
  ('RESUME'),
  ('COVER_LETTER'),
  ('PORTFOLIO'),
  ('INTERVIEW'),
  ('PRACTICAL_WORK'),
  ('ORGANIZATION_CULTURE'),
  ('WORK_LIFE_BALANCE'),
  ('RELATIONSHIP'),
  ('PASS_EXPERIENCE'),
  ('INDUSTRY_TREND'),
  ('CAREER_CHANGE'),
  ('JOB_CHANGE');

-- ===========================
-- Member Chat Topic (chat_topic의 auto-increment ID 참조)
-- Topic IDs: 1=UNDEFINED, 2=RESUME, 3=COVER_LETTER, 4=PORTFOLIO, 5=INTERVIEW,
--           6=PRACTICAL_WORK, 7=ORGANIZATION_CULTURE, 8=WORK_LIFE_BALANCE,
--           9=RELATIONSHIP, 10=PASS_EXPERIENCE, 11=INDUSTRY_TREND,
--           12=CAREER_CHANGE, 13=JOB_CHANGE
INSERT INTO member_chat_topic (member_id, chat_topic_id) VALUES
  ('ROOKIE001', 5),  -- INTERVIEW
  ('ROOKIE001', 2),  -- RESUME
  ('ROOKIE001', 10), -- PASS_EXPERIENCE
  ('ROOKIE002', 4),  -- PORTFOLIO
  ('ROOKIE002', 6),  -- PRACTICAL_WORK
  ('ROOKIE003', 13), -- JOB_CHANGE
  ('ROOKIE003', 12), -- CAREER_CHANGE
  ('ROOKIE004', 4),  -- PORTFOLIO
  ('ROOKIE004', 5),  -- INTERVIEW
  ('ROOKIE005', 5),  -- INTERVIEW
  ('ROOKIE005', 10); -- PASS_EXPERIENCE

-- ===========================
-- Guide 정보 (5명)
INSERT INTO guide (member_id, chat_description, is_opened, title, certification_image_url, approved_date, working_start, working_end, job_position, company_name, is_company_name_public, is_current)
VALUES
  ('GUIDE001', '백엔드 개발 커리어의 모든 것을 상담해드립니다.', true, '네이버 백엔드 개발자', 'https://cdn.example.com/cert1.png', NOW(), '2020-03-01', NULL, 'Senior Backend Engineer', '네이버', true, true),
  ('GUIDE002', '프론트엔드 개발자로 성장하는 방법을 알려드립니다.', true, '카카오 프론트엔드', 'https://cdn.example.com/cert2.png', NOW(), '2021-01-15', NULL, 'Frontend Engineer', '카카오', true, true),
  ('GUIDE003', '스타트업부터 대기업까지 다양한 경험을 나눕니다.', true, '토스 풀스택 개발자', 'https://cdn.example.com/cert3.png', NOW(), '2018-06-01', NULL, 'Staff Engineer', '토스', true, true),
  ('GUIDE004', '데이터 엔지니어링과 머신러닝 커리어에 대해 상담합니다.', true, '삼성 데이터 엔지니어', 'https://cdn.example.com/cert4.png', NOW(), '2022-02-01', NULL, 'Data Engineer', '삼성전자', true, true),
  ('GUIDE005', '보안 엔지니어로의 커리어 전환과 클라우드 보안 전문가로 성장하는 법을 알려드립니다.', true, 'LINE 보안 엔지니어', 'https://cdn.example.com/cert5.png', NOW(), '2019-09-01', NULL, 'Security Engineer', 'LINE', true, true);

-- ===========================
-- Guide Job Field (Guide 당 1개)
INSERT INTO guide_job_field (guide_id, job_name) VALUES
  (1, 'IT_DEVELOPMENT_DATA'),
  (2, 'IT_DEVELOPMENT_DATA'),
  (3, 'IT_DEVELOPMENT_DATA'),
  (4, 'RESEARCH_RND'),
  (5, 'IT_DEVELOPMENT_DATA');

-- ===========================
-- Guide Chat Topic
INSERT INTO guide_chat_topic (guide_id, chat_topic_id) VALUES
  -- GUIDE001: 면접, 이직, 합격경험, 실무
  (1, 5),  -- INTERVIEW
  (1, 13), -- JOB_CHANGE
  (1, 10), -- PASS_EXPERIENCE
  (1, 6),  -- PRACTICAL_WORK
  -- GUIDE002: 포트폴리오, 면접, 실무, 업계트렌드
  (2, 4),  -- PORTFOLIO
  (2, 5),  -- INTERVIEW
  (2, 6),  -- PRACTICAL_WORK
  (2, 11), -- INDUSTRY_TREND
  -- GUIDE003: 이직, 워라밸, 직무전환, 조직문화
  (3, 13), -- JOB_CHANGE
  (3, 8),  -- WORK_LIFE_BALANCE
  (3, 12), -- CAREER_CHANGE
  (3, 7),  -- ORGANIZATION_CULTURE
  -- GUIDE004: 이력서, 면접, 업계트렌드
  (4, 2),  -- RESUME
  (4, 5),  -- INTERVIEW
  (4, 11), -- INDUSTRY_TREND
  -- GUIDE005: 이직, 직무전환, 실무
  (5, 13), -- JOB_CHANGE
  (5, 12), -- CAREER_CHANGE
  (5, 6);  -- PRACTICAL_WORK

-- ===========================
-- Guide Schedule
-- ===========================
INSERT INTO guide_schedule (guide_id, day_of_week) VALUES
  -- GUIDE001: 월, 수, 금
  (1, 'MONDAY'),
  (1, 'WEDNESDAY'),
  (1, 'FRIDAY'),
  -- GUIDE002: 화, 목
  (2, 'TUESDAY'),
  (2, 'THURSDAY'),
  -- GUIDE003: 월, 화, 수
  (3, 'MONDAY'),
  (3, 'TUESDAY'),
  (3, 'WEDNESDAY'),
  -- GUIDE004: 수, 금
  (4, 'WEDNESDAY'),
  (4, 'FRIDAY'),
  -- GUIDE005: 목, 금, 토
  (5, 'THURSDAY'),
  (5, 'FRIDAY'),
  (5, 'SATURDAY');

-- ===========================
-- Time Slot (schedule_id는 auto-increment로 생성됨)
-- ===========================
INSERT INTO time_slot (schedule_id, start_time_option, end_time_option) VALUES
  -- GUIDE001 스케줄 (1,2,3)
  (1, '09:00:00', '12:00:00'),  -- 월요일 오전
  (2, '14:00:00', '18:00:00'),  -- 수요일 오후
  (3, '19:00:00', '22:00:00'),  -- 금요일 저녁
  -- GUIDE002 스케줄 (4,5)
  (4, '14:00:00', '17:00:00'),  -- 화요일 오후
  (5, '19:00:00', '21:00:00'),  -- 목요일 저녁
  -- GUIDE003 스케줄 (6,7,8)
  (6, '10:00:00', '12:00:00'),  -- 월요일 오전
  (7, '15:00:00', '18:00:00'),  -- 화요일 오후
  (8, '20:00:00', '22:00:00'),  -- 수요일 저녁
  -- GUIDE004 스케줄 (9,10)
  (9, '13:00:00', '16:00:00'),  -- 수요일 오후
  (10, '18:00:00', '21:00:00'), -- 금요일 저녁
  -- GUIDE005 스케줄 (11,12,13)
  (11, '15:00:00', '18:00:00'), -- 목요일 오후
  (12, '10:00:00', '12:00:00'), -- 금요일 오전
  (13, '14:00:00', '17:00:00'); -- 토요일 오후

-- ===========================
-- Survey
-- ===========================
INSERT INTO survey (file_upload_url, message_to_guide, preferred_date, created_at, modified_at) VALUES
  ('https://cdn.example.com/survey1.pdf', '백엔드 면접 준비 조언 부탁드립니다.', '2025-10-20 10:00:00', NOW(), NOW()),
  ('https://cdn.example.com/survey2.pdf', '네이버로 이직 준비 중입니다.', '2025-10-21 15:00:00', NOW(), NOW()),
  ('https://cdn.example.com/survey3.pdf', 'React 포트폴리오 피드백 부탁드립니다.', '2025-10-22 19:00:00', NOW(), NOW()),
  ('https://cdn.example.com/survey4.pdf', '프론트엔드 사이드 프로젝트 조언 구합니다.', '2025-10-23 20:00:00', NOW(), NOW()),
  ('https://cdn.example.com/survey5.pdf', '스타트업 창업 고민 중입니다.', '2025-10-24 15:00:00', NOW(), NOW());


-- ===========================
-- Survey File
-- ===========================
INSERT INTO survey_file (survey_id, file_Key) VALUES
  (1, 'surveys/2025/10/rookie001_resume.pdf'),
  (1, 'surveys/2025/10/rookie001_portfolio.pdf'),
  (2, 'surveys/2025/10/rookie001_project.pdf'),
  (3, 'surveys/2025/10/rookie002_portfolio.pdf'),
  (4, 'surveys/2025/10/rookie002_project.pdf'),
  (5, 'surveys/2025/10/rookie003_business_plan.pdf');

-- ===========================
-- Reservation
-- ===========================
INSERT INTO reservation (guide_id, member_id, survey_id, matching_time, status, reserved_at) VALUES
  -- 완료된 예약
  (1, 'ROOKIE001', 1, '2025-10-20 10:00:00', 'COMPLETED', NOW()),
  (1, 'ROOKIE001', 2, '2025-10-21 15:00:00', 'COMPLETED', NOW()),
  (2, 'ROOKIE002', 3, '2025-10-22 19:00:00', 'COMPLETED', NOW()),
  -- 확정된 예약 (예정)
  (2, 'ROOKIE002', 4, '2025-10-23 20:00:00', 'CONFIRMED', NOW()),
  (3, 'ROOKIE003', 5, '2025-10-24 15:00:00', 'CONFIRMED', NOW());

-- ===========================
-- Time Unit
-- ===========================
INSERT INTO time_unit (reservation_id, time_type) VALUES
  (1, 'MINUTE_30'),
  (2, 'MINUTE_60'),
  (3, 'MINUTE_30'),
  (4, 'MINUTE_60'),
  (5, 'MINUTE_60');

-- ===========================
-- Review (COMPLETED 예약만 리뷰 작성 가능)
-- ===========================
INSERT INTO review (reservation_id, comment, star_review) VALUES
  (1, '면접 준비에 정말 큰 도움이 되었습니다!', 5.0),
  (2, '이직 준비 로드맵을 체계적으로 알려주셔서 감사합니다.', 4.5),
  (3, '포트폴리오에 대한 구체적인 피드백이 정말 도움 됐어요.', 5.0);

-- ===========================
-- Experience Group
-- ===========================
INSERT INTO experience_group (guide_id, guide_chat_topic_id, experience_title, experience_content) VALUES
  (1, 1, '네이버 면접 합격 경험', '3번의 기술면접과 1번의 임원면접 통과'),
  (1, 2, '스타트업에서 네이버로 이직', '연봉 2배 상승 경험'),
  (2, 5, '프론트엔드 포트폴리오 작성법', '취업에 성공한 포트폴리오의 핵심'),
  (2, 6, 'React 생태계 마스터하기', 'React, Next.js 실무 활용법'),
  (3, 9, '스타트업 창업 및 Exit 경험', '시리즈A 투자부터 M&A까지');

-- ===========================
-- Experience Detail
-- ===========================
INSERT INTO experience_detail (guide_id, who, solution, how) VALUES
  (1, '백엔드 지망 신입 개발자', 'Spring Boot 실무 역량 향상', '토이 프로젝트로 MSA 아키텍처 구현'),
  (2, '프론트엔드 취준생', 'React 포트폴리오 개선', '컴포넌트 구조 리팩토링 및 성능 최적화'),
  (3, '스타트업 지망생', '좋은 스타트업 선택 방법', '투자 단계, 비즈니스 모델 분석');

-- ===========================
-- Review Experience
-- ===========================
INSERT INTO review_experience (review_id, experience_group_id, is_thumbs_up) VALUES
  (1, 1, true),  -- Review 1 -> 네이버 면접 합격 경험
  (2, 2, true),  -- Review 2 -> 스타트업에서 네이버로 이직
  (3, 3, true),  -- Review 3 -> 프론트엔드 포트폴리오 작성법
  (3, 4, true);  -- Review 3 -> React 생태계 마스터하기

-- ===========================
-- Hash Tag
-- ===========================
INSERT INTO hash_tag (guide_id, hash_tag_name) VALUES
  -- GUIDE001
  (1, '#백엔드'),
  (1, '#SpringBoot'),
  (1, '#MSA'),
  (1, '#네이버'),
  -- GUIDE002
  (2, '#프론트엔드'),
  (2, '#React'),
  (2, '#TypeScript'),
  (2, '#카카오'),
  -- GUIDE003
  (3, '#풀스택'),
  (3, '#스타트업'),
  (3, '#창업'),
  (3, '#토스'),
  -- GUIDE004
  (4, '#데이터엔지니어링'),
  (4, '#머신러닝'),
  (4, '#삼성'),
  -- GUIDE005
  (5, '#보안'),
  (5, '#클라우드'),
  (5, '#AWS');

-- ===========================
-- Meeting Room
-- ===========================
INSERT INTO meeting_room (reservation_id, start_time, end_time, room_url) VALUES
  (1, '2025-10-20 10:00:00', '2025-10-20 10:30:00', 'https://meet.crema.com/room/abc123'),
  (2, '2025-10-21 15:00:00', '2025-10-21 16:00:00', 'https://meet.crema.com/room/def456'),
  (3, '2025-10-22 19:00:00', '2025-10-22 19:30:00', 'https://meet.crema.com/room/ghi789');

-- ===========================
-- Candidate
-- ===========================
INSERT INTO candidate (reservation_id, time_id, priority, candidate_date) VALUES
  (1, 1, 1, '2025-10-20 09:00:00'),
  (1, 1, 2, '2025-10-20 10:00:00'),
  (2, 2, 1, '2025-10-21 14:00:00'),
  (2, 2, 2, '2025-10-21 15:00:00');

-- ===========================
-- Notification
-- ===========================
INSERT INTO notification (member_id, reservation_id, message, is_read, created_at) VALUES
  ('ROOKIE001', 1, '예약이 확정되었습니다.', true, NOW()),
  ('ROOKIE001', 1, '커피챗이 완료되었습니다. 리뷰를 작성해주세요!', true, NOW()),
  ('ROOKIE001', 2, '예약이 확정되었습니다.', true, NOW()),
  ('GUIDE001', 1, '새로운 커피챗 예약이 들어왔습니다.', true, NOW()),
  ('GUIDE001', 1, '김신입 님이 리뷰를 작성했습니다.', true, NOW());

-- FK 재활성화
SET FOREIGN_KEY_CHECKS = 1;
