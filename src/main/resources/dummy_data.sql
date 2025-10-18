-- ===========================
-- Crema 프로젝트 더미 데이터 삽입 SQL
-- ===========================
-- 작성일: 2025-10-17
-- 목적: 로컬 개발 및 테스트를 위한 포괄적인 더미 데이터 제공
-- 포함 데이터:
--   - 회원 (ROOKIE 5명, GUIDE 5명)
--   - 가이드 프로필 및 경험 정보
--   - 예약 및 리뷰 데이터
--   - 화상통화 세션 및 참가자
--   - 채팅 로그 및 공유 파일
-- ===========================

SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';

-- ===========================
-- 1. 기존 데이터 삭제 (역순으로 삭제)
-- ===========================
-- 주의: 테이블이 없으면 에러가 발생할 수 있습니다
-- Spring Boot 애플리케이션을 먼저 실행하여 테이블을 생성한 후 이 스크립트를 실행하세요

-- ===========================
-- 2. 회원 데이터 (Member)
-- ===========================
-- ROOKIE 5명, GUIDE 5명 생성
INSERT INTO member (id, nickname, role, point, profile_image_url, description, provider, provider_id, is_deleted, created_at, modified_at) VALUES
-- ROOKIE 회원들
('ROOKIE001', '김신입', 'ROOKIE', 100, 'https://i.pravatar.cc/150?img=1', '백엔드 개발자를 꿈꾸는 신입 개발자입니다. Spring Boot를 공부하고 있습니다.', 'GOOGLE', 'google_rookie_001', false, '2025-01-15 10:00:00', '2025-01-15 10:00:00'),
('ROOKIE002', '박주니어', 'ROOKIE', 150, 'https://i.pravatar.cc/150?img=2', '프론트엔드 개발에 관심이 많은 취준생입니다. React와 TypeScript를 배우고 있어요.', 'KAKAO', 'kakao_rookie_002', false, '2025-02-01 14:30:00', '2025-02-01 14:30:00'),
('ROOKIE003', '이취준생', 'ROOKIE', 80, 'https://i.pravatar.cc/150?img=3', '데이터 분석가로 전향하고 싶은 개발자입니다.', 'GOOGLE', 'google_rookie_003', false, '2025-02-10 09:15:00', '2025-02-10 09:15:00'),
('ROOKIE004', '최개발자', 'ROOKIE', 200, 'https://i.pravatar.cc/150?img=4', '풀스택 개발자를 목표로 하고 있습니다. 포트폴리오 피드백이 필요해요.', 'KAKAO', 'kakao_rookie_004', false, '2025-03-05 16:20:00', '2025-03-05 16:20:00'),
('ROOKIE005', '정면접러', 'ROOKIE', 50, 'https://i.pravatar.cc/150?img=5', '코딩 테스트와 면접 준비 중인 신입 개발자입니다.', 'GOOGLE', 'google_rookie_005', false, '2025-03-20 11:45:00', '2025-03-20 11:45:00'),

-- GUIDE 회원들
('GUIDE001', '김백엔드', 'GUIDE', 500, 'https://i.pravatar.cc/150?img=11', '네이버 백엔드 개발자 5년차. 대용량 트래픽 처리 경험 다수.', 'GOOGLE', 'google_guide_001', false, '2024-06-01 10:00:00', '2024-06-01 10:00:00'),
('GUIDE002', '이프론트', 'GUIDE', 450, 'https://i.pravatar.cc/150?img=12', '카카오 프론트엔드 개발자 4년차. React 생태계 전문가.', 'KAKAO', 'kakao_guide_002', false, '2024-07-15 14:00:00', '2024-07-15 14:00:00'),
('GUIDE003', '박풀스택', 'GUIDE', 600, 'https://i.pravatar.cc/150?img=13', '토스 풀스택 개발자 7년차. 스타트업 창업 경험 있음.', 'GOOGLE', 'google_guide_003', false, '2024-08-01 09:00:00', '2024-08-01 09:00:00'),
('GUIDE004', '최데이터', 'GUIDE', 400, 'https://i.pravatar.cc/150?img=14', '삼성전자 데이터 엔지니어 3년차. ML/AI 프로젝트 다수 참여.', 'KAKAO', 'kakao_guide_004', false, '2024-09-10 15:30:00', '2024-09-10 15:30:00'),
('GUIDE005', '정시큐리티', 'GUIDE', 550, 'https://i.pravatar.cc/150?img=15', 'LINE 보안 엔지니어 6년차. 클라우드 보안 전문가.', 'GOOGLE', 'google_guide_005', false, '2024-10-01 10:30:00', '2024-10-01 10:30:00');

-- ===========================
-- 3. 회원 직무 분야 (Member Job Field)
-- ===========================
-- Note: member_id는 Member 엔티티의 FK이므로 컬럼명이 아닌 실제 member의 id 값 사용
INSERT INTO member_job_field (job_name, member_id, created_at, modified_at) VALUES
-- ROOKIE
('IT_DEVELOPMENT_DATA', 'ROOKIE001', '2025-01-15 10:00:00', '2025-01-15 10:00:00'),
('IT_DEVELOPMENT_DATA', 'ROOKIE002', '2025-02-01 14:30:00', '2025-02-01 14:30:00'),
('RESEARCH_RND', 'ROOKIE003', '2025-02-10 09:15:00', '2025-02-10 09:15:00'),
('IT_DEVELOPMENT_DATA', 'ROOKIE004', '2025-03-05 16:20:00', '2025-03-05 16:20:00'),
('IT_DEVELOPMENT_DATA', 'ROOKIE005', '2025-03-20 11:45:00', '2025-03-20 11:45:00'),
-- GUIDE
('IT_DEVELOPMENT_DATA', 'GUIDE001', '2024-06-01 10:00:00', '2024-06-01 10:00:00'),
('IT_DEVELOPMENT_DATA', 'GUIDE002', '2024-07-15 14:00:00', '2024-07-15 14:00:00'),
('IT_DEVELOPMENT_DATA', 'GUIDE003', '2024-08-01 09:00:00', '2024-08-01 09:00:00'),
('RESEARCH_RND', 'GUIDE004', '2024-09-10 15:30:00', '2024-09-10 15:30:00'),
('IT_DEVELOPMENT_DATA', 'GUIDE005', '2024-10-01 10:30:00', '2024-10-01 10:30:00');

-- ===========================
-- 4. 채팅 주제 (Chat Topic)
-- ===========================
-- TopicNameType ENUM에 정의된 모든 주제
INSERT INTO chat_topic (topic_name, created_at, modified_at) VALUES
('UNDEFINED', NOW(), NOW()),
('RESUME', NOW(), NOW()),
('COVER_LETTER', NOW(), NOW()),
('PORTFOLIO', NOW(), NOW()),
('INTERVIEW', NOW(), NOW()),
('PRACTICAL_WORK', NOW(), NOW()),
('ORGANIZATION_CULTURE', NOW(), NOW()),
('WORK_LIFE_BALANCE', NOW(), NOW()),
('RELATIONSHIP', NOW(), NOW()),
('PASS_EXPERIENCE', NOW(), NOW()),
('INDUSTRY_TREND', NOW(), NOW()),
('CAREER_CHANGE', NOW(), NOW()),
('JOB_CHANGE', NOW(), NOW());

-- ===========================
-- 5. 회원-채팅주제 매핑 (Member Chat Topic)
-- ===========================
-- Chat Topic IDs (auto-increment 순서):
-- 1=UNDEFINED, 2=RESUME, 3=COVER_LETTER, 4=PORTFOLIO, 5=INTERVIEW,
-- 6=PRACTICAL_WORK, 7=ORGANIZATION_CULTURE, 8=WORK_LIFE_BALANCE, 9=RELATIONSHIP,
-- 10=PASS_EXPERIENCE, 11=INDUSTRY_TREND, 12=CAREER_CHANGE, 13=JOB_CHANGE
INSERT INTO member_chat_topic (member_id, chat_topic_id, created_at, modified_at) VALUES
-- ROOKIE001: 면접, 이력서, 합격경험
('ROOKIE001', 5, NOW(), NOW()),  -- INTERVIEW
('ROOKIE001', 2, NOW(), NOW()),  -- RESUME
('ROOKIE001', 10, NOW(), NOW()), -- PASS_EXPERIENCE
-- ROOKIE002: 포트폴리오, 실무, 업계트렌드
('ROOKIE002', 4, NOW(), NOW()),  -- PORTFOLIO
('ROOKIE002', 6, NOW(), NOW()),  -- PRACTICAL_WORK
('ROOKIE002', 11, NOW(), NOW()), -- INDUSTRY_TREND
-- ROOKIE003: 이직, 직무전환
('ROOKIE003', 13, NOW(), NOW()), -- JOB_CHANGE
('ROOKIE003', 12, NOW(), NOW()), -- CAREER_CHANGE
-- ROOKIE004: 포트폴리오, 면접, 자소서
('ROOKIE004', 4, NOW(), NOW()),  -- PORTFOLIO
('ROOKIE004', 5, NOW(), NOW()),  -- INTERVIEW
('ROOKIE004', 3, NOW(), NOW()),  -- COVER_LETTER
-- ROOKIE005: 면접, 합격경험
('ROOKIE005', 5, NOW(), NOW()),  -- INTERVIEW
('ROOKIE005', 10, NOW(), NOW()); -- PASS_EXPERIENCE

-- ===========================
-- 6. 가이드 정보 (Guide)
-- ===========================
INSERT INTO guide (member_id, chat_description, is_opened, title, certification_image_url, approved_date, working_start, working_end, working_period, company_name, is_company_name_public, job_position, is_current, created_at, modified_at) VALUES
('GUIDE001', '백엔드 개발 커리어의 모든 것을 상담해드립니다. Spring Boot, MSA, 대용량 트래픽 처리 경험을 공유합니다.',
 true, '네이버 백엔드 개발자의 면접/이직 가이드', 'https://cdn.example.com/cert_naver.png',
 '2024-06-15 10:00:00', '2020-03-01', NULL, NULL, '네이버', true, 'Senior Backend Engineer', true,
 '2024-06-01 10:00:00', '2024-06-01 10:00:00'),

('GUIDE002', '프론트엔드 개발자로 성장하는 방법을 알려드립니다. React, Next.js, TypeScript 기반 실무 경험 공유.',
 true, '카카오 프론트엔드 개발자의 커리어 멘토링', 'https://cdn.example.com/cert_kakao.png',
 '2024-07-20 14:00:00', '2021-01-15', NULL, NULL, '카카오', true, 'Frontend Engineer', true,
 '2024-07-15 14:00:00', '2024-07-15 14:00:00'),

('GUIDE003', '스타트업부터 대기업까지 다양한 경험을 나눕니다. 풀스택 개발과 창업 노하우를 공유합니다.',
 true, '토스 풀스택 개발자 & 전 창업자의 커리어 상담', 'https://cdn.example.com/cert_toss.png',
 '2024-08-05 09:00:00', '2018-06-01', NULL, NULL, '토스', true, 'Staff Engineer', true,
 '2024-08-01 09:00:00', '2024-08-01 09:00:00'),

('GUIDE004', '데이터 엔지니어링과 머신러닝 커리어에 대해 상담합니다. 빅데이터 처리 경험을 공유합니다.',
 true, '삼성전자 데이터 엔지니어의 ML/AI 커리어 가이드', 'https://cdn.example.com/cert_samsung.png',
 '2024-09-15 15:30:00', '2022-02-01', NULL, NULL, '삼성전자', true, 'Data Engineer', true,
 '2024-09-10 15:30:00', '2024-09-10 15:30:00'),

('GUIDE005', '보안 엔지니어로의 커리어 전환과 클라우드 보안 전문가로 성장하는 법을 알려드립니다.',
 true, 'LINE 보안 엔지니어의 클라우드 보안 멘토링', 'https://cdn.example.com/cert_line.png',
 '2024-10-10 10:30:00', '2019-09-01', NULL, NULL, 'LINE', true, 'Security Engineer', true,
 '2024-10-01 10:30:00', '2024-10-01 10:30:00');

-- ===========================
-- 7. 가이드 직무 분야 (Guide Job Field)
-- ===========================
INSERT INTO guide_job_field (guide_id, job_name, created_at, modified_at) VALUES
(1, 'IT_DEVELOPMENT_DATA', NOW(), NOW()),
(2, 'IT_DEVELOPMENT_DATA', NOW(), NOW()),
(3, 'IT_DEVELOPMENT_DATA', NOW(), NOW()),
(4, 'RESEARCH_RND', NOW(), NOW()),
(5, 'IT_DEVELOPMENT_DATA', NOW(), NOW());

-- ===========================
-- 8. 가이드-채팅주제 매핑 (Guide Chat Topic)
-- ===========================
INSERT INTO guide_chat_topic (guide_id, chat_topic_id, created_at, modified_at) VALUES
-- GUIDE001: 면접, 이직, 합격경험, 실무
(1, 5, NOW(), NOW()),  -- INTERVIEW
(1, 13, NOW(), NOW()), -- JOB_CHANGE
(1, 10, NOW(), NOW()), -- PASS_EXPERIENCE
(1, 6, NOW(), NOW()),  -- PRACTICAL_WORK
-- GUIDE002: 포트폴리오, 면접, 실무, 업계트렌드
(2, 4, NOW(), NOW()),  -- PORTFOLIO
(2, 5, NOW(), NOW()),  -- INTERVIEW
(2, 6, NOW(), NOW()),  -- PRACTICAL_WORK
(2, 11, NOW(), NOW()), -- INDUSTRY_TREND
-- GUIDE003: 이직, 워라밸, 직무전환, 조직문화
(3, 13, NOW(), NOW()), -- JOB_CHANGE
(3, 8, NOW(), NOW()),  -- WORK_LIFE_BALANCE
(3, 12, NOW(), NOW()), -- CAREER_CHANGE
(3, 7, NOW(), NOW()),  -- ORGANIZATION_CULTURE
-- GUIDE004: 이력서, 면접, 업계트렌드
(4, 2, NOW(), NOW()),  -- RESUME
(4, 5, NOW(), NOW()),  -- INTERVIEW
(4, 11, NOW(), NOW()), -- INDUSTRY_TREND
-- GUIDE005: 이직, 직무전환, 실무
(5, 13, NOW(), NOW()), -- JOB_CHANGE
(5, 12, NOW(), NOW()), -- CAREER_CHANGE
(5, 6, NOW(), NOW());  -- PRACTICAL_WORK

-- ===========================
-- 9. 가이드 스케줄 (Guide Schedule)
-- ===========================
INSERT INTO guide_schedule (guide_id, day_of_week, created_at, modified_at) VALUES
-- GUIDE001: 월, 수, 금
(1, 'MONDAY', NOW(), NOW()),
(1, 'WEDNESDAY', NOW(), NOW()),
(1, 'FRIDAY', NOW(), NOW()),
-- GUIDE002: 화, 목
(2, 'TUESDAY', NOW(), NOW()),
(2, 'THURSDAY', NOW(), NOW()),
-- GUIDE003: 월, 화, 수
(3, 'MONDAY', NOW(), NOW()),
(3, 'TUESDAY', NOW(), NOW()),
(3, 'WEDNESDAY', NOW(), NOW()),
-- GUIDE004: 수, 금
(4, 'WEDNESDAY', NOW(), NOW()),
(4, 'FRIDAY', NOW(), NOW()),
-- GUIDE005: 목, 금, 토
(5, 'THURSDAY', NOW(), NOW()),
(5, 'FRIDAY', NOW(), NOW()),
(5, 'SATURDAY', NOW(), NOW());

-- ===========================
-- 10. 타임 슬롯 (Time Slot)
-- ===========================
INSERT INTO time_slot (schedule_id, start_time_option, end_time_option, created_at, modified_at) VALUES
-- GUIDE001 스케줄
(1, 1, '09:00:00', '12:00:00', NOW(), NOW()),  -- 월요일 오전
(2, 1, '14:00:00', '18:00:00', NOW(), NOW()),  -- 월요일 오후
(3, 2, '19:00:00', '22:00:00', NOW(), NOW()),  -- 수요일 저녁
(4, 3, '10:00:00', '13:00:00', NOW(), NOW()),  -- 금요일 오전
-- GUIDE002 스케줄
(5, 4, '14:00:00', '17:00:00', NOW(), NOW()),  -- 화요일 오후
(6, 5, '19:00:00', '21:00:00', NOW(), NOW()),  -- 목요일 저녁
-- GUIDE003 스케줄
(7, 6, '10:00:00', '12:00:00', NOW(), NOW()),  -- 월요일 오전
(8, 7, '15:00:00', '18:00:00', NOW(), NOW()),  -- 화요일 오후
(9, 8, '20:00:00', '22:00:00', NOW(), NOW()),  -- 수요일 저녁
-- GUIDE004 스케줄
(10, 9, '13:00:00', '16:00:00', NOW(), NOW()), -- 수요일 오후
(11, 10, '18:00:00', '21:00:00', NOW(), NOW()), -- 금요일 저녁
-- GUIDE005 스케줄
(12, 11, '15:00:00', '18:00:00', NOW(), NOW()), -- 목요일 오후
(13, 12, '10:00:00', '12:00:00', NOW(), NOW()), -- 금요일 오전
(14, 13, '14:00:00', '17:00:00', NOW(), NOW()); -- 토요일 오후

-- ===========================
-- 11. 해시태그 (Hash Tag)
-- ===========================
INSERT INTO hash_tag (id, guide_id, hash_tag_name, created_at, modified_at) VALUES
-- GUIDE001
(1, 1, '#백엔드', NOW(), NOW()),
(2, 1, '#SpringBoot', NOW(), NOW()),
(3, 1, '#MSA', NOW(), NOW()),
(4, 1, '#대용량트래픽', NOW(), NOW()),
-- GUIDE002
(5, 2, '#프론트엔드', NOW(), NOW()),
(6, 2, '#React', NOW(), NOW()),
(7, 2, '#TypeScript', NOW(), NOW()),
(8, 2, '#NextJS', NOW(), NOW()),
-- GUIDE003
(9, 3, '#풀스택', NOW(), NOW()),
(10, 3, '#스타트업', NOW(), NOW()),
(11, 3, '#창업', NOW(), NOW()),
(12, 3, '#토스', NOW(), NOW()),
-- GUIDE004
(13, 4, '#데이터엔지니어링', NOW(), NOW()),
(14, 4, '#머신러닝', NOW(), NOW()),
(15, 4, '#빅데이터', NOW(), NOW()),
(16, 4, '#AI', NOW(), NOW()),
-- GUIDE005
(17, 5, '#보안', NOW(), NOW()),
(18, 5, '#클라우드', NOW(), NOW()),
(19, 5, '#DevSecOps', NOW(), NOW()),
(20, 5, '#AWS', NOW(), NOW());

-- ===========================
-- 12. 경험 그룹 (Experience Group)
-- ===========================
INSERT INTO experience_group (id, guide_id, guide_chat_topic_id, experience_title, experience_content, created_at, modified_at) VALUES
-- GUIDE001
(1, 1, 1, '네이버 면접 합격 경험', '3번의 기술면접과 1번의 임원면접을 통과한 경험을 공유합니다.', NOW(), NOW()),
(2, 1, 2, '스타트업에서 네이버로 이직', '연봉 2배 상승과 함께 대기업으로 성공적으로 이직한 노하우', NOW(), NOW()),
(3, 1, 3, '코딩테스트 만점 경험', '백준 플래티넘, 프로그래머스 레벨5 달성 과정', NOW(), NOW()),
-- GUIDE002
(4, 2, 5, '프론트엔드 포트폴리오 작성법', '취업에 성공한 포트폴리오의 핵심 요소', NOW(), NOW()),
(5, 2, 7, '실무 수준 사이드프로젝트', 'GitHub 스타 1000개 받은 오픈소스 프로젝트 경험', NOW(), NOW()),
(6, 2, 8, 'React 생태계 마스터하기', 'React, Next.js, Zustand, React Query 실무 활용법', NOW(), NOW()),
-- GUIDE003
(7, 3, 9, '스타트업 창업 및 Exit 경험', '시리즈A 투자 유치부터 M&A까지의 여정', NOW(), NOW()),
(8, 3, 10, '스타트업 선택 기준', '좋은 스타트업을 구별하는 10가지 기준', NOW(), NOW()),
(9, 3, 11, '커리어 로드맵 설계', '주니어부터 시니어까지 단계별 성장 전략', NOW(), NOW()),
-- GUIDE004
(10, 4, 13, '데이터 엔지니어 면접 준비', 'Spark, Kafka, Airflow 실무 질문 대비', NOW(), NOW()),
(11, 4, 14, 'ML 프로젝트 경험', '추천 시스템 구축으로 매출 30% 증가', NOW(), NOW()),
-- GUIDE005
(12, 5, 16, '클라우드 보안 전문가 되기', 'AWS 보안 자격증 취득 및 실무 경험', NOW(), NOW()),
(13, 5, 17, '보안 엔지니어 커리어 전환', '개발자에서 보안 전문가로의 전환기', NOW(), NOW());

-- ===========================
-- 13. 경험 상세 (Experience Detail)
-- ===========================
INSERT INTO experience_detail (id, guide_id, who, solution, how, created_at, modified_at) VALUES
(1, 1, '백엔드 지망 신입 개발자', 'Spring Boot 실무 역량 향상', '토이 프로젝트로 MSA 아키텍처 구현 및 코드 리뷰', NOW(), NOW()),
(2, 2, '프론트엔드 취준생', 'React 포트폴리오 개선', '컴포넌트 구조 리팩토링 및 성능 최적화 가이드', NOW(), NOW()),
(3, 3, '스타트업 지망생', '좋은 스타트업 선택 방법', '투자 단계, 비즈니스 모델, 팀 문화 분석 방법 공유', NOW(), NOW()),
(4, 4, 'SI 개발자', '데이터 엔지니어 전환', 'Python, SQL 기반 데이터 파이프라인 구축 스터디', NOW(), NOW()),
(5, 5, '백엔드 개발자', '보안 분야 전환', 'OWASP Top 10 학습 및 모의해킹 실습 가이드', NOW(), NOW());

-- ===========================
-- 14. 설문조사 (Survey)
-- ===========================
INSERT INTO survey (id, file_upload_url, message_to_guide, preferred_date, created_at, modified_at) VALUES
(1, 'https://cdn.example.com/surveys/survey_001.pdf', '백엔드 개발자 면접 준비 중입니다. 기술면접 팁을 얻고 싶어요.', '2025-10-20 10:00:00', '2025-10-10 14:00:00', '2025-10-10 14:00:00'),
(2, 'https://cdn.example.com/surveys/survey_002.pdf', '네이버로 이직하고 싶은데 어떻게 준비해야 할까요?', '2025-10-21 15:00:00', '2025-10-11 09:30:00', '2025-10-11 09:30:00'),
(3, 'https://cdn.example.com/surveys/survey_003.pdf', 'React 포트폴리오를 만들고 있는데 피드백 부탁드립니다.', '2025-10-22 19:00:00', '2025-10-12 11:20:00', '2025-10-12 11:20:00'),
(4, 'https://cdn.example.com/surveys/survey_004.pdf', '프론트엔드 사이드 프로젝트 아이디어 조언 구합니다.', '2025-10-23 20:00:00', '2025-10-13 16:45:00', '2025-10-13 16:45:00'),
(5, 'https://cdn.example.com/surveys/survey_005.pdf', '스타트업 창업을 고민 중입니다. 조언 부탁드려요.', '2025-10-24 15:00:00', '2025-10-14 10:10:00', '2025-10-14 10:10:00'),
(6, 'https://cdn.example.com/surveys/survey_006.pdf', '토스 입사 면접 준비 중입니다.', '2025-10-25 10:00:00', '2025-10-15 13:30:00', '2025-10-15 13:30:00'),
(7, 'https://cdn.example.com/surveys/survey_007.pdf', '데이터 엔지니어로 전향하고 싶습니다.', '2025-10-26 13:00:00', '2025-10-16 08:50:00', '2025-10-16 08:50:00'),
(8, 'https://cdn.example.com/surveys/survey_008.pdf', 'ML 프로젝트 경험담을 듣고 싶어요.', '2025-10-27 18:00:00', '2025-10-16 15:20:00', '2025-10-16 15:20:00'),
(9, 'https://cdn.example.com/surveys/survey_009.pdf', '보안 엔지니어 커리어에 대해 궁금합니다.', '2025-10-28 15:00:00', '2025-10-17 09:00:00', '2025-10-17 09:00:00'),
(10, 'https://cdn.example.com/surveys/survey_010.pdf', 'AWS 보안 자격증 공부 조언 부탁드립니다.', '2025-10-29 10:00:00', '2025-10-17 11:30:00', '2025-10-17 11:30:00');

-- ===========================
-- 15. 설문조사 파일 (Survey File)
-- ===========================
INSERT INTO survey_file (id, survey_id, file_key, created_at, modified_at) VALUES
(1, 1, 'surveys/2025/10/rookie001_resume.pdf', NOW(), NOW()),
(2, 1, 'surveys/2025/10/rookie001_portfolio.pdf', NOW(), NOW()),
(3, 2, 'surveys/2025/10/rookie001_project.pdf', NOW(), NOW()),
(4, 3, 'surveys/2025/10/rookie002_portfolio_v1.pdf', NOW(), NOW()),
(5, 4, 'surveys/2025/10/rookie002_project_plan.pdf', NOW(), NOW()),
(6, 5, 'surveys/2025/10/rookie003_business_plan.pdf', NOW(), NOW()),
(7, 6, 'surveys/2025/10/rookie004_resume.pdf', NOW(), NOW()),
(8, 7, 'surveys/2025/10/rookie003_resume.pdf', NOW(), NOW()),
(9, 8, 'surveys/2025/10/rookie003_ml_project.pdf', NOW(), NOW()),
(10, 9, 'surveys/2025/10/rookie005_resume.pdf', NOW(), NOW()),
(11, 10, 'surveys/2025/10/rookie005_study_plan.pdf', NOW(), NOW());

-- ===========================
-- 16. 예약 (Reservation)
-- ===========================
INSERT INTO reservation (id, guide_id, member_id, survey_id, matching_time, status, reserved_at, created_at, modified_at) VALUES
-- 완료된 예약들 (리뷰 작성 가능)
(1, 1, 'ROOKIE001', 1, '2025-10-20 10:00:00', 'COMPLETED', '2025-10-10 14:05:00', '2025-10-10 14:05:00', '2025-10-20 11:00:00'),
(2, 1, 'ROOKIE001', 2, '2025-10-21 15:00:00', 'COMPLETED', '2025-10-11 09:35:00', '2025-10-11 09:35:00', '2025-10-21 16:30:00'),
(3, 2, 'ROOKIE002', 3, '2025-10-22 19:00:00', 'COMPLETED', '2025-10-12 11:25:00', '2025-10-12 11:25:00', '2025-10-22 20:00:00'),
(4, 2, 'ROOKIE002', 4, '2025-10-23 20:00:00', 'COMPLETED', '2025-10-13 16:50:00', '2025-10-13 16:50:00', '2025-10-23 21:00:00'),
(5, 3, 'ROOKIE003', 5, '2025-10-24 15:00:00', 'COMPLETED', '2025-10-14 10:15:00', '2025-10-14 10:15:00', '2025-10-24 16:00:00'),
-- 확정된 예약들 (예정)
(6, 3, 'ROOKIE004', 6, '2025-10-25 10:00:00', 'CONFIRMED', '2025-10-15 13:35:00', '2025-10-15 13:35:00', '2025-10-15 13:35:00'),
(7, 4, 'ROOKIE003', 7, '2025-10-26 13:00:00', 'CONFIRMED', '2025-10-16 08:55:00', '2025-10-16 08:55:00', '2025-10-16 08:55:00'),
(8, 4, 'ROOKIE003', 8, '2025-10-27 18:00:00', 'CONFIRMED', '2025-10-16 15:25:00', '2025-10-16 15:25:00', '2025-10-16 15:25:00'),
-- 대기 중인 예약들
(9, 5, 'ROOKIE005', 9, '2025-10-28 15:00:00', 'PENDING', '2025-10-17 09:05:00', '2025-10-17 09:05:00', '2025-10-17 09:05:00'),
(10, 5, 'ROOKIE005', 10, '2025-10-29 10:00:00', 'PENDING', '2025-10-17 11:35:00', '2025-10-17 11:35:00', '2025-10-17 11:35:00');

-- ===========================
-- 17. 시간 단위 (Time Unit)
-- ===========================
INSERT INTO time_unit (id, reservation_id, time_type, created_at, modified_at) VALUES
(1, 1, 'MINUTE_30', NOW(), NOW()),
(2, 2, 'MINUTE_60', NOW(), NOW()),
(3, 3, 'MINUTE_30', NOW(), NOW()),
(4, 4, 'MINUTE_60', NOW(), NOW()),
(5, 5, 'MINUTE_60', NOW(), NOW()),
(6, 6, 'MINUTE_30', NOW(), NOW()),
(7, 7, 'MINUTE_60', NOW(), NOW()),
(8, 8, 'MINUTE_30', NOW(), NOW()),
(9, 9, 'MINUTE_60', NOW(), NOW()),
(10, 10, 'MINUTE_30', NOW(), NOW());

-- ===========================
-- 18. 후보 시간대 (Candidate)
-- ===========================
INSERT INTO candidate (id, reservation_id, time_id, priority, candidate_date, created_at, modified_at) VALUES
-- Reservation 1의 후보 시간들
(1, 1, 1, 1, '2025-10-20 09:00:00', NOW(), NOW()),
(2, 1, 1, 2, '2025-10-20 10:00:00', NOW(), NOW()),
(3, 1, 2, 3, '2025-10-20 14:00:00', NOW(), NOW()),
-- Reservation 2의 후보 시간들
(4, 2, 2, 1, '2025-10-21 14:00:00', NOW(), NOW()),
(5, 2, 2, 2, '2025-10-21 15:00:00', NOW(), NOW()),
-- Reservation 3의 후보 시간들
(6, 3, 5, 1, '2025-10-22 19:00:00', NOW(), NOW()),
(7, 3, 5, 2, '2025-10-22 20:00:00', NOW(), NOW()),
-- Reservation 6의 후보 시간들
(8, 6, 7, 1, '2025-10-25 10:00:00', NOW(), NOW()),
(9, 6, 7, 2, '2025-10-25 11:00:00', NOW(), NOW());

-- ===========================
-- 19. 미팅룸 (Meeting Room)
-- ===========================
INSERT INTO meeting_room (id, reservation_id, start_time, end_time, room_url, created_at, modified_at) VALUES
(1, 1, '2025-10-20 10:00:00', '2025-10-20 10:30:00', 'https://meet.crema.com/room/abc123def456', NOW(), NOW()),
(2, 2, '2025-10-21 15:00:00', '2025-10-21 16:00:00', 'https://meet.crema.com/room/ghi789jkl012', NOW(), NOW()),
(3, 3, '2025-10-22 19:00:00', '2025-10-22 19:30:00', 'https://meet.crema.com/room/mno345pqr678', NOW(), NOW()),
(4, 4, '2025-10-23 20:00:00', '2025-10-23 21:00:00', 'https://meet.crema.com/room/stu901vwx234', NOW(), NOW()),
(5, 5, '2025-10-24 15:00:00', '2025-10-24 16:00:00', 'https://meet.crema.com/room/yza567bcd890', NOW(), NOW());

-- ===========================
-- 20. 비디오 세션 (Video Session)
-- ===========================
INSERT INTO video_session (id, session_name, session_id, session_token, reservation_id, ended_at, is_active, created_at, modified_at) VALUES
(1, 'Session_Rookie001_Guide001_20251020', 'ses_abc123def456', 'tok_abc123def456ghi789', 1, '2025-10-20 10:30:00', false, '2025-10-20 09:55:00', '2025-10-20 10:30:00'),
(2, 'Session_Rookie001_Guide001_20251021', 'ses_ghi789jkl012', 'tok_ghi789jkl012mno345', 2, '2025-10-21 16:00:00', false, '2025-10-21 14:55:00', '2025-10-21 16:00:00'),
(3, 'Session_Rookie002_Guide002_20251022', 'ses_mno345pqr678', 'tok_mno345pqr678stu901', 3, '2025-10-22 19:30:00', false, '2025-10-22 18:55:00', '2025-10-22 19:30:00'),
(4, 'Session_Rookie002_Guide002_20251023', 'ses_stu901vwx234', 'tok_stu901vwx234yza567', 4, '2025-10-23 21:00:00', false, '2025-10-23 19:55:00', '2025-10-23 21:00:00'),
(5, 'Session_Rookie003_Guide003_20251024', 'ses_yza567bcd890', 'tok_yza567bcd890efg123', 5, '2025-10-24 16:00:00', false, '2025-10-24 14:55:00', '2025-10-24 16:00:00');

-- ===========================
-- 21. 참가자 (Participants)
-- ===========================
INSERT INTO participants (id, video_session_id, member_id, connection_id, token, username, joined_at, left_at, is_connected, created_at, modified_at) VALUES
-- Session 1 참가자
(1, 1, 'ROOKIE001', 'con_rookie001_001', 'tok_rookie001_001', '김신입', '2025-10-20 10:00:00', '2025-10-20 10:30:00', false, '2025-10-20 10:00:00', '2025-10-20 10:30:00'),
(2, 1, 'GUIDE001', 'con_guide001_001', 'tok_guide001_001', '김백엔드', '2025-10-20 09:59:00', '2025-10-20 10:30:00', false, '2025-10-20 09:59:00', '2025-10-20 10:30:00'),
-- Session 2 참가자
(3, 2, 'ROOKIE001', 'con_rookie001_002', 'tok_rookie001_002', '김신입', '2025-10-21 15:00:00', '2025-10-21 16:00:00', false, '2025-10-21 15:00:00', '2025-10-21 16:00:00'),
(4, 2, 'GUIDE001', 'con_guide001_002', 'tok_guide001_002', '김백엔드', '2025-10-21 14:58:00', '2025-10-21 16:00:00', false, '2025-10-21 14:58:00', '2025-10-21 16:00:00'),
-- Session 3 참가자
(5, 3, 'ROOKIE002', 'con_rookie002_001', 'tok_rookie002_001', '박주니어', '2025-10-22 19:00:00', '2025-10-22 19:30:00', false, '2025-10-22 19:00:00', '2025-10-22 19:30:00'),
(6, 3, 'GUIDE002', 'con_guide002_001', 'tok_guide002_001', '이프론트', '2025-10-22 18:59:00', '2025-10-22 19:30:00', false, '2025-10-22 18:59:00', '2025-10-22 19:30:00'),
-- Session 4 참가자
(7, 4, 'ROOKIE002', 'con_rookie002_002', 'tok_rookie002_002', '박주니어', '2025-10-23 20:00:00', '2025-10-23 21:00:00', false, '2025-10-23 20:00:00', '2025-10-23 21:00:00'),
(8, 4, 'GUIDE002', 'con_guide002_002', 'tok_guide002_002', '이프론트', '2025-10-23 19:58:00', '2025-10-23 21:00:00', false, '2025-10-23 19:58:00', '2025-10-23 21:00:00'),
-- Session 5 참가자
(9, 5, 'ROOKIE003', 'con_rookie003_001', 'tok_rookie003_001', '이취준생', '2025-10-24 15:00:00', '2025-10-24 16:00:00', false, '2025-10-24 15:00:00', '2025-10-24 16:00:00'),
(10, 5, 'GUIDE003', 'con_guide003_001', 'tok_guide003_001', '박풀스택', '2025-10-24 14:58:00', '2025-10-24 16:00:00', false, '2025-10-24 14:58:00', '2025-10-24 16:00:00');

-- ===========================
-- 22. 세션 채팅 로그 (Session Chat Log)
-- ===========================
INSERT INTO session_chat_log (session_chat_log_id, video_session_id, session_id, chat_messages, total_messages, session_start_time, session_end_time, saved_by, version, created_at, modified_at) VALUES
(1, 1, 'ses_abc123def456',
 '[{"sender":"김신입","message":"안녕하세요! 오늘 잘 부탁드립니다.","timestamp":"2025-10-20T10:00:15"},{"sender":"김백엔드","message":"안녕하세요! 준비한 질문 있으시면 편하게 말씀해주세요.","timestamp":"2025-10-20T10:00:30"},{"sender":"김신입","message":"네이버 백엔드 개발자 면접은 어떤 질문들이 나오나요?","timestamp":"2025-10-20T10:01:00"},{"sender":"김백엔드","message":"자료구조, 알고리즘, Spring 프레임워크 깊이있는 질문이 많이 나옵니다.","timestamp":"2025-10-20T10:01:45"}]',
 4, '2025-10-20 10:00:00', '2025-10-20 10:30:00', '김백엔드', 1, NOW(), NOW()),

(2, 2, 'ses_ghi789jkl012',
 '[{"sender":"김신입","message":"이직 준비 시 가장 중요한 게 뭔가요?","timestamp":"2025-10-21T15:00:15"},{"sender":"김백엔드","message":"포트폴리오와 실무 경험을 잘 정리하는 게 중요합니다.","timestamp":"2025-10-21T15:00:45"},{"sender":"김신입","message":"GitHub 활동도 많이 보나요?","timestamp":"2025-10-21T15:05:00"},{"sender":"김백엔드","message":"네, 코드 퀄리티를 확인하는 좋은 지표입니다.","timestamp":"2025-10-21T15:05:30"}]',
 4, '2025-10-21 15:00:00', '2025-10-21 16:00:00', '김백엔드', 1, NOW(), NOW()),

(3, 3, 'ses_mno345pqr678',
 '[{"sender":"박주니어","message":"포트폴리오 피드백 부탁드립니다.","timestamp":"2025-10-22T19:00:20"},{"sender":"이프론트","message":"전체적으로 잘 만드셨네요. 몇 가지 개선점을 말씀드릴게요.","timestamp":"2025-10-22T19:01:00"},{"sender":"이프론트","message":"컴포넌트 재사용성을 더 높여보시면 좋을 것 같아요.","timestamp":"2025-10-22T19:05:00"},{"sender":"박주니어","message":"감사합니다! 참고하겠습니다.","timestamp":"2025-10-22T19:06:00"}]',
 4, '2025-10-22 19:00:00', '2025-10-22 19:30:00', '이프론트', 1, NOW(), NOW());

-- ===========================
-- 23. 비디오콜 공유 파일 (Video Call Shared File)
-- ===========================
INSERT INTO video_call_shared_file (id, video_session_id, image_key, file_name, file_size, content_type, uploaded_by_user_id, uploaded_by_name, uploaded_at, created_at, modified_at) VALUES
(1, 1, 'video_sessions/1/interview_questions.pdf', '면접_예상_질문.pdf', 245678, 'application/pdf', 'GUIDE001', '김백엔드', '2025-10-20 10:15:00', NOW(), NOW()),
(2, 2, 'video_sessions/2/resume_template.pdf', '이력서_템플릿.pdf', 156789, 'application/pdf', 'GUIDE001', '김백엔드', '2025-10-21 15:20:00', NOW(), NOW()),
(3, 2, 'video_sessions/2/career_roadmap.png', '커리어_로드맵.png', 534210, 'image/png', 'GUIDE001', '김백엔드', '2025-10-21 15:35:00', NOW(), NOW()),
(4, 3, 'video_sessions/3/component_structure.png', '컴포넌트_구조도.png', 678901, 'image/png', 'GUIDE002', '이프론트', '2025-10-22 19:10:00', NOW(), NOW()),
(5, 4, 'video_sessions/4/project_ideas.pdf', '프로젝트_아이디어.pdf', 198765, 'application/pdf', 'GUIDE002', '이프론트', '2025-10-23 20:15:00', NOW(), NOW()),
(6, 5, 'video_sessions/5/startup_checklist.pdf', '스타트업_체크리스트.pdf', 287654, 'application/pdf', 'GUIDE003', '박풀스택', '2025-10-24 15:25:00', NOW(), NOW());

-- ===========================
-- 24. 리뷰 (Review)
-- ===========================
INSERT INTO review (id, reservation_id, comment, star_review, created_at, modified_at) VALUES
(1, 1, '면접 준비에 정말 큰 도움이 되었습니다! 구체적인 질문 예시와 답변 방법을 알려주셔서 감사합니다.', 5.0, '2025-10-20 12:00:00', '2025-10-20 12:00:00'),
(2, 2, '이직 준비 로드맵을 체계적으로 알려주셔서 방향을 잡을 수 있었어요. 포트폴리오 정리 팁도 유익했습니다.', 4.5, '2025-10-21 17:30:00', '2025-10-21 17:30:00'),
(3, 3, '포트폴리오에 대한 구체적인 피드백이 정말 도움 됐어요. 개선할 점을 명확히 알게 되었습니다.', 5.0, '2025-10-22 21:00:00', '2025-10-22 21:00:00'),
(4, 4, '사이드 프로젝트 아이디어와 기술 스택 선정에 대해 많은 조언을 얻었습니다. 감사합니다!', 4.5, '2025-10-23 22:15:00', '2025-10-23 22:15:00'),
(5, 5, '스타트업 선택 기준과 창업에 대한 현실적인 조언이 인상깊었습니다. 진로 결정에 큰 도움이 됐어요.', 5.0, '2025-10-24 18:00:00', '2025-10-24 18:00:00');

-- ===========================
-- 25. 리뷰 경험 평가 (Review Experience)
-- ===========================
INSERT INTO review_experience (id, review_id, experience_group_id, is_thumbs_up, created_at, modified_at) VALUES
-- Review 1 (Reservation 1) - GUIDE001의 경험들
(1, 1, 1, true, NOW(), NOW()),   -- 네이버 면접 합격 경험
(2, 1, 3, true, NOW(), NOW()),   -- 코딩테스트 만점 경험
-- Review 2 (Reservation 2) - GUIDE001의 경험들
(3, 2, 2, true, NOW(), NOW()),   -- 스타트업에서 네이버로 이직
(4, 2, 1, true, NOW(), NOW()),   -- 네이버 면접 합격 경험
-- Review 3 (Reservation 3) - GUIDE002의 경험들
(5, 3, 4, true, NOW(), NOW()),   -- 프론트엔드 포트폴리오 작성법
(6, 3, 6, true, NOW(), NOW()),   -- React 생태계 마스터하기
-- Review 4 (Reservation 4) - GUIDE002의 경험들
(7, 4, 5, true, NOW(), NOW()),   -- 실무 수준 사이드프로젝트
(8, 4, 6, true, NOW(), NOW()),   -- React 생태계 마스터하기
-- Review 5 (Reservation 5) - GUIDE003의 경험들
(9, 5, 7, true, NOW(), NOW()),   -- 스타트업 창업 및 Exit 경험
(10, 5, 8, true, NOW(), NOW());  -- 스타트업 선택 기준

-- ===========================
-- 26. 알림 (Notification)
-- ===========================
INSERT INTO notification (id, member_id, reservation_id, message, is_read, created_at, modified_at) VALUES
-- ROOKIE001 알림들
(1, 'ROOKIE001', 1, '예약이 확정되었습니다. 2025-10-20 10:00에 김백엔드 가이드님과의 커피챗이 시작됩니다.', true, '2025-10-10 14:10:00', '2025-10-10 14:10:00'),
(2, 'ROOKIE001', 1, '커피챗이 완료되었습니다. 리뷰를 작성해주세요!', true, '2025-10-20 10:35:00', '2025-10-20 10:35:00'),
(3, 'ROOKIE001', 2, '예약이 확정되었습니다. 2025-10-21 15:00에 김백엔드 가이드님과의 커피챗이 시작됩니다.', true, '2025-10-11 09:40:00', '2025-10-11 09:40:00'),
(4, 'ROOKIE001', 2, '커피챗이 완료되었습니다. 리뷰를 작성해주세요!', true, '2025-10-21 16:05:00', '2025-10-21 16:05:00'),

-- ROOKIE002 알림들
(5, 'ROOKIE002', 3, '예약이 확정되었습니다. 2025-10-22 19:00에 이프론트 가이드님과의 커피챗이 시작됩니다.', true, '2025-10-12 11:30:00', '2025-10-12 11:30:00'),
(6, 'ROOKIE002', 3, '커피챗이 완료되었습니다. 리뷰를 작성해주세요!', true, '2025-10-22 19:35:00', '2025-10-22 19:35:00'),
(7, 'ROOKIE002', 4, '예약이 확정되었습니다. 2025-10-23 20:00에 이프론트 가이드님과의 커피챗이 시작됩니다.', true, '2025-10-13 16:55:00', '2025-10-13 16:55:00'),

-- ROOKIE003 알림들
(8, 'ROOKIE003', 5, '예약이 확정되었습니다. 2025-10-24 15:00에 박풀스택 가이드님과의 커피챗이 시작됩니다.', true, '2025-10-14 10:20:00', '2025-10-14 10:20:00'),
(9, 'ROOKIE003', 7, '예약이 확정되었습니다. 2025-10-26 13:00에 최데이터 가이드님과의 커피챗이 시작됩니다.', false, '2025-10-16 09:00:00', '2025-10-16 09:00:00'),
(10, 'ROOKIE003', 8, '예약이 확정되었습니다. 2025-10-27 18:00에 최데이터 가이드님과의 커피챗이 시작됩니다.', false, '2025-10-16 15:30:00', '2025-10-16 15:30:00'),

-- GUIDE 알림들
(11, 'GUIDE001', 1, '새로운 커피챗 예약이 들어왔습니다. 김신입 님과의 일정을 확인해주세요.', true, '2025-10-10 14:06:00', '2025-10-10 14:06:00'),
(12, 'GUIDE001', 1, '김신입 님이 리뷰를 작성했습니다.', true, '2025-10-20 12:01:00', '2025-10-20 12:01:00'),
(13, 'GUIDE002', 3, '새로운 커피챗 예약이 들어왔습니다. 박주니어 님과의 일정을 확인해주세요.', true, '2025-10-12 11:26:00', '2025-10-12 11:26:00'),
(14, 'GUIDE002', 3, '박주니어 님이 리뷰를 작성했습니다.', true, '2025-10-22 21:01:00', '2025-10-22 21:01:00'),
(15, 'GUIDE003', 5, '새로운 커피챗 예약이 들어왔습니다. 이취준생 님과의 일정을 확인해주세요.', true, '2025-10-14 10:16:00', '2025-10-14 10:16:00');

-- ===========================
-- 데이터 입력 완료
-- ===========================
SET FOREIGN_KEY_CHECKS = 1;

-- ===========================
-- 데이터 검증 쿼리
-- ===========================
-- 다음 쿼리들로 데이터가 올바르게 입력되었는지 확인할 수 있습니다.

-- SELECT COUNT(*) as total_members FROM member;
-- SELECT COUNT(*) as total_guides FROM guide;
-- SELECT COUNT(*) as total_reservations FROM reservation;
-- SELECT COUNT(*) as total_reviews FROM review;
-- SELECT COUNT(*) as total_video_sessions FROM video_session;

-- SELECT
--     m.nickname as member_name,
--     m.role,
--     COUNT(r.id) as total_reservations
-- FROM member m
-- LEFT JOIN reservation r ON m.id = r.member_id
-- GROUP BY m.id, m.nickname, m.role
-- ORDER BY total_reservations DESC;

-- SELECT
--     g.title as guide_title,
--     m.nickname as guide_name,
--     COUNT(r.id) as total_reservations,
--     AVG(rev.star_review) as avg_rating
-- FROM guide g
-- JOIN member m ON g.member_id = m.id
-- LEFT JOIN reservation r ON g.id = r.guide_id
-- LEFT JOIN review rev ON r.id = rev.reservation_id
-- GROUP BY g.id, g.title, m.nickname
-- ORDER BY total_reservations DESC;
