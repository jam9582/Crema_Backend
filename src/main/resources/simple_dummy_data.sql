-- ===========================
-- Crema 간단한 더미 데이터
-- ===========================
-- 사용법:
-- 1. DB 삭제 후 재생성: DROP DATABASE IF EXISTS crema; CREATE DATABASE crema CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- 2. Spring Boot 실행하여 테이블 생성
-- 3. 이 파일 실행

SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';

-- ===========================
-- 1. 회원 (Member)
-- ===========================
INSERT INTO member (id, nickname, role, point, profile_image_url, description, provider, provider_id, is_deleted, created_at, modified_at) VALUES
-- ROOKIE 5명
('ROOKIE001', '김신입', 'ROOKIE', 100, 'https://i.pravatar.cc/150?img=1', '백엔드 개발자를 꿈꾸는 신입', 'GOOGLE', 'google_rookie_001', false, NOW(), NOW()),
('ROOKIE002', '박주니어', 'ROOKIE', 150, 'https://i.pravatar.cc/150?img=2', '프론트엔드 지망생', 'KAKAO', 'kakao_rookie_002', false, NOW(), NOW()),
('ROOKIE003', '이취준생', 'ROOKIE', 80, 'https://i.pravatar.cc/150?img=3', '데이터 분석가 지망', 'GOOGLE', 'google_rookie_003', false, NOW(), NOW()),
('ROOKIE004', '최개발자', 'ROOKIE', 200, 'https://i.pravatar.cc/150?img=4', '풀스택 지망생', 'KAKAO', 'kakao_rookie_004', false, NOW(), NOW()),
('ROOKIE005', '정면접러', 'ROOKIE', 50, 'https://i.pravatar.cc/150?img=5', '면접 준비 중', 'GOOGLE', 'google_rookie_005', false, NOW(), NOW()),
-- GUIDE 5명
('GUIDE001', '김백엔드', 'GUIDE', 500, 'https://i.pravatar.cc/150?img=11', '네이버 백엔드 5년차', 'GOOGLE', 'google_guide_001', false, NOW(), NOW()),
('GUIDE002', '이프론트', 'GUIDE', 450, 'https://i.pravatar.cc/150?img=12', '카카오 프론트 4년차', 'KAKAO', 'kakao_guide_002', false, NOW(), NOW()),
('GUIDE003', '박풀스택', 'GUIDE', 600, 'https://i.pravatar.cc/150?img=13', '토스 7년차', 'GOOGLE', 'google_guide_003', false, NOW(), NOW()),
('GUIDE004', '최데이터', 'GUIDE', 400, 'https://i.pravatar.cc/150?img=14', '삼성 데이터 3년차', 'KAKAO', 'kakao_guide_004', false, NOW(), NOW()),
('GUIDE005', '정시큐리티', 'GUIDE', 550, 'https://i.pravatar.cc/150?img=15', 'LINE 보안 6년차', 'GOOGLE', 'google_guide_005', false, NOW(), NOW());

-- ===========================
-- 2. 채팅 주제 (Chat Topic)
-- ===========================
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
-- 3. 회원 직무 분야 (Member Job Field)
-- ===========================
INSERT INTO member_job_field (job_name, member_id, created_at, modified_at) VALUES
('IT_DEVELOPMENT_DATA', 'ROOKIE001', NOW(), NOW()),
('IT_DEVELOPMENT_DATA', 'ROOKIE002', NOW(), NOW()),
('RESEARCH_RND', 'ROOKIE003', NOW(), NOW()),
('IT_DEVELOPMENT_DATA', 'ROOKIE004', NOW(), NOW()),
('IT_DEVELOPMENT_DATA', 'ROOKIE005', NOW(), NOW()),
('IT_DEVELOPMENT_DATA', 'GUIDE001', NOW(), NOW()),
('IT_DEVELOPMENT_DATA', 'GUIDE002', NOW(), NOW()),
('IT_DEVELOPMENT_DATA', 'GUIDE003', NOW(), NOW()),
('RESEARCH_RND', 'GUIDE004', NOW(), NOW()),
('IT_DEVELOPMENT_DATA', 'GUIDE005', NOW(), NOW());

-- ===========================
-- 4. 회원-채팅주제 매핑
-- ===========================
INSERT INTO member_chat_topic (member_id, chat_topic_id, created_at, modified_at) VALUES
('ROOKIE001', 5, NOW(), NOW()),  -- INTERVIEW
('ROOKIE001', 2, NOW(), NOW()),  -- RESUME
('ROOKIE002', 4, NOW(), NOW()),  -- PORTFOLIO
('ROOKIE002', 6, NOW(), NOW()),  -- PRACTICAL_WORK
('ROOKIE003', 13, NOW(), NOW()), -- JOB_CHANGE
('ROOKIE004', 4, NOW(), NOW()),  -- PORTFOLIO
('ROOKIE005', 5, NOW(), NOW());  -- INTERVIEW

-- ===========================
-- 5. 가이드 정보
-- ===========================
INSERT INTO guide (member_id, chat_description, is_opened, title, certification_image_url, approved_date, working_start, company_name, is_company_name_public, job_position, is_current, created_at, modified_at) VALUES
('GUIDE001', '백엔드 개발 커리어 상담', true, '네이버 백엔드 개발자', 'https://cdn.example.com/cert1.png', NOW(), '2020-03-01', '네이버', true, 'Senior Backend', true, NOW(), NOW()),
('GUIDE002', '프론트엔드 개발 멘토링', true, '카카오 프론트엔드', 'https://cdn.example.com/cert2.png', NOW(), '2021-01-15', '카카오', true, 'Frontend Engineer', true, NOW(), NOW()),
('GUIDE003', '풀스택 & 창업 상담', true, '토스 풀스택 개발자', 'https://cdn.example.com/cert3.png', NOW(), '2018-06-01', '토스', true, 'Staff Engineer', true, NOW(), NOW()),
('GUIDE004', '데이터 엔지니어링', true, '삼성 데이터 엔지니어', 'https://cdn.example.com/cert4.png', NOW(), '2022-02-01', '삼성전자', true, 'Data Engineer', true, NOW(), NOW()),
('GUIDE005', '클라우드 보안', true, 'LINE 보안 엔지니어', 'https://cdn.example.com/cert5.png', NOW(), '2019-09-01', 'LINE', true, 'Security Engineer', true, NOW(), NOW());

-- ===========================
-- 6. 가이드 직무 분야
-- ===========================
INSERT INTO guide_job_field (guide_id, job_name, created_at, modified_at) VALUES
(1, 'IT_DEVELOPMENT_DATA', NOW(), NOW()),
(2, 'IT_DEVELOPMENT_DATA', NOW(), NOW()),
(3, 'IT_DEVELOPMENT_DATA', NOW(), NOW()),
(4, 'RESEARCH_RND', NOW(), NOW()),
(5, 'IT_DEVELOPMENT_DATA', NOW(), NOW());

-- ===========================
-- 7. 가이드-채팅주제 매핑
-- ===========================
INSERT INTO guide_chat_topic (guide_id, chat_topic_id, created_at, modified_at) VALUES
(1, 5, NOW(), NOW()),  -- INTERVIEW
(1, 13, NOW(), NOW()), -- JOB_CHANGE
(2, 4, NOW(), NOW()),  -- PORTFOLIO
(2, 5, NOW(), NOW()),  -- INTERVIEW
(3, 13, NOW(), NOW()), -- JOB_CHANGE
(3, 8, NOW(), NOW()),  -- WORK_LIFE_BALANCE
(4, 2, NOW(), NOW()),  -- RESUME
(4, 5, NOW(), NOW()),  -- INTERVIEW
(5, 13, NOW(), NOW()), -- JOB_CHANGE
(5, 12, NOW(), NOW()); -- CAREER_CHANGE

-- ===========================
-- 8. 가이드 스케줄
-- ===========================
INSERT INTO guide_schedule (guide_id, day_of_week, created_at, modified_at) VALUES
(1, 'MONDAY', NOW(), NOW()),
(1, 'WEDNESDAY', NOW(), NOW()),
(2, 'TUESDAY', NOW(), NOW()),
(2, 'THURSDAY', NOW(), NOW()),
(3, 'MONDAY', NOW(), NOW()),
(3, 'FRIDAY', NOW(), NOW()),
(4, 'WEDNESDAY', NOW(), NOW()),
(5, 'THURSDAY', NOW(), NOW());

SET FOREIGN_KEY_CHECKS = 1;

SELECT 'Simple dummy data inserted successfully!' AS STATUS;
