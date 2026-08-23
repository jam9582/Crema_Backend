-- =============================================================================
-- 성능 측정용 시드 데이터 전체 삭제
-- 실행: mysql -h127.0.0.1 -P3306 -ucrema -p<PW> crema < perf/seed/cleanup.sql
--
-- 식별 기준: member.id 가 'perf-' 로 시작 / survey.file_upload_url = 'perf-seed'
-- 원래 있던 개발용 데이터(가이드 5건 등)는 건드리지 않는다.
-- =============================================================================
SET SESSION foreign_key_checks = 0;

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

DROP TABLE IF EXISTS perf_seq;
DROP TABLE IF EXISTS perf_digit;

SET SESSION foreign_key_checks = 1;
SELECT '=== 시드 삭제 완료 ===' AS done;
