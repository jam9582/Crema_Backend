-- =============================================================================
-- Crema 성능 측정용 더미 데이터 시딩
--
-- 실행:  mysql -h127.0.0.1 -P3306 -ucrema -p<PW> crema < perf/seed/seed.sql
-- 되돌리기: perf/seed/cleanup.sql
--
-- 설계 의도
--  1) 멱등성 - 재실행해도 중복되지 않도록 시작 시 기존 시드를 먼저 삭제한다.
--     시드 데이터는 member.id 가 'perf-' 로 시작하는 것으로 식별한다.
--  2) 편중 분포 - 리뷰/예약을 가이드에 균등 배분하면 병목이 드러나지 않는다.
--     실제 서비스처럼 상위 소수 가이드에 몰리도록 u^2 분포를 사용한다.
--  3) 재현성 - RAND() 대신 행 번호 기반 결정적 해시를 써서 매번 같은 데이터가 나온다.
--
-- 생성 규모
--   member            100,000  (guide 10,000 + rookie 90,000)
--   guide              10,000
--   guide_job_field    10,000   (가이드당 1 - UNIQUE(guide_id) 제약)
--   guide_chat_topic   30,000   (가이드당 3)
--   hash_tag           30,000   (가이드당 3)
--   experience_group   30,000   (guide_chat_topic 당 1 - UNIQUE 제약)
--   survey            500,000
--   reservation       500,000   (가이드별 편중)
--   review            200,000
--   review_experience 400,000   (리뷰당 2)
-- =============================================================================

SET SESSION sql_mode = '';
SET SESSION unique_checks = 0;
SET SESSION foreign_key_checks = 0;
SET autocommit = 1;

-- -----------------------------------------------------------------------------
-- 0. 기존 시드 제거 (멱등성)
-- -----------------------------------------------------------------------------
SELECT '0. 기존 시드 제거' AS step;

DELETE re FROM review_experience re
  JOIN review r ON r.id = re.review_id
  JOIN reservation rv ON rv.id = r.reservation_id
  WHERE rv.member_id LIKE 'perf-%';
DELETE r FROM review r
  JOIN reservation rv ON rv.id = r.reservation_id
  WHERE rv.member_id LIKE 'perf-%';
DELETE FROM reservation WHERE member_id LIKE 'perf-%';
DELETE FROM survey WHERE file_upload_url = 'perf-seed';
DELETE eg FROM experience_group eg
  JOIN guide g ON g.id = eg.guide_id WHERE g.member_id LIKE 'perf-%';
DELETE h FROM hash_tag h
  JOIN guide g ON g.id = h.guide_id WHERE g.member_id LIKE 'perf-%';
DELETE gct FROM guide_chat_topic gct
  JOIN guide g ON g.id = gct.guide_id WHERE g.member_id LIKE 'perf-%';
DELETE gjf FROM guide_job_field gjf
  JOIN guide g ON g.id = gjf.guide_id WHERE g.member_id LIKE 'perf-%';
DELETE FROM guide WHERE member_id LIKE 'perf-%';
DELETE FROM member_chat_topic WHERE member_id LIKE 'perf-%';
DELETE FROM member_job_field WHERE member_id LIKE 'perf-%';
DELETE FROM member WHERE id LIKE 'perf-%';

-- -----------------------------------------------------------------------------
-- 1. 숫자 시퀀스 테이블 (1 ~ 1,000,000)
--    재귀 CTE 는 cte_max_recursion_depth 제한이 있어 크로스 조인 방식을 쓴다.
-- -----------------------------------------------------------------------------
SELECT '1. 시퀀스 테이블 생성' AS step;

DROP TABLE IF EXISTS perf_digit;
CREATE TABLE perf_digit (d TINYINT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
INSERT INTO perf_digit (d) VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);

DROP TABLE IF EXISTS perf_seq;
CREATE TABLE perf_seq (n INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
INSERT INTO perf_seq (n)
SELECT 1 + a.d + b.d*10 + c.d*100 + e.d*1000 + f.d*10000 + g.d*100000
FROM perf_digit a, perf_digit b, perf_digit c,
     perf_digit e, perf_digit f, perf_digit g;

-- -----------------------------------------------------------------------------
-- 2. member 100,000 (앞 10,000 = GUIDE, 나머지 = ROOKIE)
-- -----------------------------------------------------------------------------
SELECT '2. member 10만 건' AS step;

INSERT INTO member (id, created_at, modified_at, description, email, is_deleted,
                    nickname, point, profile_image_url, provider, provider_id, role)
SELECT CONCAT('perf-', LPAD(n, 7, '0')),
       NOW(6) - INTERVAL n MINUTE,
       NOW(6) - INTERVAL n MINUTE,
       CONCAT('성능 테스트용 회원 소개 ', n),
       CONCAT('perf', n, '@example.com'),
       b'0',
       CONCAT('perfuser', LPAD(n, 7, '0')),
       0,
       NULL,
       'kakao',
       CONCAT('perf-provider-', n),
       IF(n <= 10000, 'GUIDE', 'ROOKIE')
FROM perf_seq WHERE n <= 100000;

-- -----------------------------------------------------------------------------
-- 3. guide 10,000
--    title/company 를 다양하게 만들어 keyword 접두어 검색이 의미를 갖게 한다.
--    is_opened 는 약 90% true (목록 조회 필터 조건)
-- -----------------------------------------------------------------------------
SELECT '3. guide 1만 건' AS step;

INSERT INTO guide (created_at, modified_at, approved_date, certification_image_url,
                   chat_description, company_name, is_company_name_public, is_current,
                   is_opened, job_position, title, working_end, working_period,
                   working_start, member_id)
SELECT NOW(6) - INTERVAL n MINUTE,
       NOW(6) - INTERVAL n MINUTE,
       NOW(6) - INTERVAL n MINUTE,
       NULL,
       CONCAT('커피챗 소개글입니다. 가이드 번호 ', n, ' 의 상세 설명이 여기에 들어갑니다.'),
       ELT(1 + (n % 8), '네이버','카카오','토스','당근','배민','쿠팡','라인','엔씨'),
       b'1',
       b'1',
       IF(n % 10 = 0, b'0', b'1'),
       ELT(1 + (n % 5), '백엔드 개발자','프론트엔드 개발자','데이터 엔지니어','PM','디자이너'),
       CONCAT(ELT(1 + (n % 6), '이직','신입','포트폴리오','면접','커리어','실무'),
              ' 고민 상담해드립니다 #', n),
       NULL,
       CONCAT(1 + (n % 15), '년'),
       NULL,
       CONCAT('perf-', LPAD(n, 7, '0'))
FROM perf_seq WHERE n <= 10000;

-- 시드 가이드의 id 범위를 변수에 저장 (AUTO_INCREMENT 이라 1부터가 아님)
SET @g_min := (SELECT MIN(id) FROM guide WHERE member_id LIKE 'perf-%');
SET @g_cnt := 10000;

-- -----------------------------------------------------------------------------
-- 4. guide_job_field  (가이드당 1건 - UNIQUE(guide_id))
-- -----------------------------------------------------------------------------
SELECT '4. guide_job_field' AS step;

INSERT INTO guide_job_field (created_at, modified_at, job_name, guide_id)
SELECT NOW(6), NOW(6),
       ELT(1 + (n % 6), 'IT_DEVELOPMENT_DATA','DESIGN','MARKETING_PR',
                        'PLANNING_STRATEGY','MANAGEMENT_SUPPORT','RESEARCH_RND'),
       @g_min + n - 1
FROM perf_seq WHERE n <= @g_cnt;

-- -----------------------------------------------------------------------------
-- 5. guide_chat_topic (가이드당 3건) — chat_topic 은 기존 13건 재사용
-- -----------------------------------------------------------------------------
SELECT '5. guide_chat_topic' AS step;

INSERT INTO guide_chat_topic (created_at, modified_at, chat_topic_id, guide_id)
SELECT NOW(6), NOW(6),
       ct.id,
       @g_min + s.n - 1
FROM perf_seq s
JOIN (SELECT 1 AS k UNION ALL SELECT 2 UNION ALL SELECT 3) t
JOIN (SELECT id, ROW_NUMBER() OVER (ORDER BY id) AS rn FROM chat_topic) ct
  ON ct.rn = 1 + ((s.n * 3 + t.k) % 13)
WHERE s.n <= @g_cnt;

-- -----------------------------------------------------------------------------
-- 6. hash_tag (가이드당 3건)
-- -----------------------------------------------------------------------------
SELECT '6. hash_tag' AS step;

INSERT INTO hash_tag (created_at, modified_at, hash_tag_name, guide_id)
SELECT NOW(6), NOW(6),
       CONCAT(ELT(1 + ((s.n + t.k) % 10),
               '이직준비','신입공채','포트폴리오','코딩테스트','면접후기',
               '연봉협상','사이드프로젝트','스타트업','대기업','직무전환'),
              t.k),
       @g_min + s.n - 1
FROM perf_seq s
JOIN (SELECT 1 AS k UNION ALL SELECT 2 UNION ALL SELECT 3) t
WHERE s.n <= @g_cnt;

-- -----------------------------------------------------------------------------
-- 7. experience_group (guide_chat_topic 당 1건 - UNIQUE 제약)
-- -----------------------------------------------------------------------------
SELECT '7. experience_group' AS step;

INSERT INTO experience_group (created_at, modified_at, experience_content,
                              experience_title, guide_id, guide_chat_topic_id)
SELECT NOW(6), NOW(6),
       CONCAT('경험 상세 내용 ', gct.id),
       CONCAT('경험 제목 ', gct.id),
       gct.guide_id,
       gct.id
FROM guide_chat_topic gct
JOIN guide g ON g.id = gct.guide_id
WHERE g.member_id LIKE 'perf-%';

-- -----------------------------------------------------------------------------
-- 8. survey 500,000  (reservation.survey_id 가 NOT NULL + UNIQUE 라 1:1 필요)
-- -----------------------------------------------------------------------------
SELECT '8. survey 50만 건' AS step;

INSERT INTO survey (created_at, modified_at, file_upload_url, message_to_guide, preferred_date)
SELECT NOW(6) - INTERVAL n MINUTE,
       NOW(6) - INTERVAL n MINUTE,
       'perf-seed',
       CONCAT('사전 질문 ', n),
       NOW(6) + INTERVAL (n % 30) DAY
FROM perf_seq WHERE n <= 500000;

SET @s_min := (SELECT MIN(id) FROM survey WHERE file_upload_url = 'perf-seed');

-- -----------------------------------------------------------------------------
-- 9. reservation 500,000
--    가이드 배정을 u^2 분포로 편중시킨다.
--      u  = 결정적 해시로 만든 [0,1) 균등값
--      u^2 -> 낮은 인덱스(=상위 가이드)에 몰림
--    status 는 COMPLETED 50% / CONFIRMED 20% / PENDING 20% / CANCELLED 10%
-- -----------------------------------------------------------------------------
SELECT '9. reservation 50만 건' AS step;

INSERT INTO reservation (created_at, modified_at, matching_time, reserved_at, status,
                         guide_id, member_id, survey_id, video_session_id)
SELECT NOW(6) - INTERVAL n MINUTE,
       NOW(6) - INTERVAL n MINUTE,
       NOW(6) - INTERVAL n MINUTE,
       NOW(6) - INTERVAL n MINUTE,
       ELT(1 + IF(n % 10 < 5, 0, IF(n % 10 < 7, 1, IF(n % 10 < 9, 2, 3))),
           'COMPLETED','CONFIRMED','PENDING','CANCELLED'),
       @g_min + FLOOR(POW(((n * 2654435761) % 1000003) / 1000003.0, 2) * @g_cnt),
       CONCAT('perf-', LPAD(10000 + 1 + (n % 90000), 7, '0')),
       @s_min + n - 1,
       NULL
FROM perf_seq WHERE n <= 500000;

-- -----------------------------------------------------------------------------
-- 10. review 200,000  (COMPLETED 예약 중 앞쪽 20만 건)
-- -----------------------------------------------------------------------------
SELECT '10. review 20만 건' AS step;

INSERT INTO review (created_at, modified_at, comment, star_review, reservation_id)
SELECT NOW(6), NOW(6),
       CONCAT('리뷰 내용 ', rv.id),
       ROUND(1 + (rv.id % 9) * 0.5, 1),
       rv.id
FROM (
    SELECT id FROM reservation
    WHERE member_id LIKE 'perf-%' AND status = 'COMPLETED'
    ORDER BY id LIMIT 200000
) rv;

-- -----------------------------------------------------------------------------
-- 11. review_experience 400,000 (리뷰당 2건, 같은 가이드의 experience_group 참조)
-- -----------------------------------------------------------------------------
SELECT '11. review_experience 40만 건' AS step;

INSERT INTO review_experience (created_at, modified_at, is_thumbs_up,
                               experience_group_id, review_id)
SELECT NOW(6), NOW(6),
       IF((r.id + eg.rn) % 3 = 0, b'0', b'1'),
       eg.id,
       r.id
FROM review r
JOIN reservation rv ON rv.id = r.reservation_id
JOIN (
    SELECT id, guide_id,
           ROW_NUMBER() OVER (PARTITION BY guide_id ORDER BY id) AS rn
    FROM experience_group
) eg ON eg.guide_id = rv.guide_id AND eg.rn <= 2
WHERE rv.member_id LIKE 'perf-%';

-- -----------------------------------------------------------------------------
-- 12. 정리 및 통계 갱신
-- -----------------------------------------------------------------------------
SELECT '12. 정리' AS step;

DROP TABLE IF EXISTS perf_seq;
DROP TABLE IF EXISTS perf_digit;

SET SESSION foreign_key_checks = 1;
SET SESSION unique_checks = 1;

ANALYZE TABLE guide, member, reservation, review, review_experience,
              hash_tag, guide_chat_topic, guide_job_field, experience_group, survey;

SELECT '=== 시딩 완료 ===' AS done;
