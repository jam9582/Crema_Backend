# Crema 백엔드 데이터베이스 설정 가이드

## 목차
1. [로컬 환경 설정](#로컬-환경-설정)
2. [더미 데이터 적용 방법](#더미-데이터-적용-방법)
3. [데이터 검증](#데이터-검증)
4. [문제 해결](#문제-해결)

---

## 로컬 환경 설정

### 1. MySQL 설치 확인
먼저 MySQL이 설치되어 있는지 확인합니다.

```bash
mysql --version
```

설치되어 있지 않다면:
- **macOS**: `brew install mysql`
- **Windows**: [MySQL 공식 사이트](https://dev.mysql.com/downloads/mysql/)에서 다운로드
- **Linux**: `sudo apt-get install mysql-server` (Ubuntu/Debian)

### 2. MySQL 서버 시작

```bash
# macOS (Homebrew)
brew services start mysql

# Linux
sudo service mysql start

# Windows
# 서비스 앱에서 MySQL 서비스 시작
```

### 3. MySQL 접속

```bash
mysql -u root -p
```

비밀번호를 입력하여 접속합니다.

### 4. 데이터베이스 생성

```sql
-- Crema 데이터베이스 생성
CREATE DATABASE IF NOT EXISTS crema
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- 데이터베이스 목록 확인
SHOW DATABASES;

-- Crema 데이터베이스 사용
USE crema;
```

### 5. 사용자 생성 및 권한 부여 (선택사항)

개발 환경에서는 별도의 사용자를 만드는 것이 좋습니다.

```sql
-- 사용자 생성 (예: crema_user)
CREATE USER IF NOT EXISTS 'crema_user'@'localhost' IDENTIFIED BY 'crema_password';

-- 권한 부여
GRANT ALL PRIVILEGES ON crema.* TO 'crema_user'@'localhost';

-- 권한 적용
FLUSH PRIVILEGES;

-- 사용자 확인
SELECT user, host FROM mysql.user WHERE user = 'crema_user';
```

---

## 더미 데이터 적용 방법

### 방법 1: MySQL 명령줄에서 직접 실행 (권장)

#### 1-1. MySQL에 접속한 상태에서

```bash
# 먼저 MySQL 접속
mysql -u root -p

# 또는 생성한 사용자로 접속
mysql -u crema_user -p
```

#### 1-2. 데이터베이스 선택

```sql
USE crema;
```

#### 1-3. SQL 파일 실행

```sql
-- 프로젝트 루트 경로에서 (절대 경로)
SOURCE /Users/jam/Code/Crema_Backend/src/main/resources/dummy-data.sql;

-- 또는 상대 경로로
SOURCE src/main/resources/dummy-data.sql;
```

### 방법 2: 터미널에서 한 번에 실행

프로젝트 루트 디렉토리에서:

```bash
# root 사용자로 실행
mysql -u root -p crema < src/main/resources/dummy-data.sql

# 또는 생성한 사용자로 실행
mysql -u crema_user -p crema < src/main/resources/dummy-data.sql
```

### 방법 3: MySQL Workbench 사용 (GUI)

1. MySQL Workbench 실행
2. 로컬 MySQL 연결
3. `File` > `Open SQL Script` 선택
4. `src/main/resources/dummy-data.sql` 파일 선택
5. 상단의 번개 아이콘(Execute) 클릭

### 방법 4: IntelliJ IDEA / DataGrip 사용

1. Database 탭 열기 (View > Tool Windows > Database)
2. MySQL 데이터소스 추가
3. `crema` 데이터베이스 선택
4. `dummy-data.sql` 파일 우클릭 > `Run 'dummy-data.sql'`

---

## 데이터 검증

더미 데이터가 올바르게 입력되었는지 확인합니다.

### 기본 검증 쿼리

```sql
USE crema;

-- 1. 전체 회원 수 확인
SELECT COUNT(*) as total_members FROM member;
-- 예상 결과: 10명 (ROOKIE 5명, GUIDE 5명)

-- 2. 가이드 수 확인
SELECT COUNT(*) as total_guides FROM guide;
-- 예상 결과: 5명

-- 3. 예약 수 확인
SELECT COUNT(*) as total_reservations FROM reservation;
-- 예상 결과: 5개

-- 4. 채팅 토픽 수 확인
SELECT COUNT(*) as total_topics FROM chat_topic;
-- 예상 결과: 12개

-- 5. 가이드 채팅 토픽 매핑 수 확인
SELECT COUNT(*) as total_guide_chat_topics FROM guide_chat_topic;
-- 예상 결과: 12개
```

### 상세 검증 쿼리

```sql
-- 회원별 예약 현황
SELECT
    m.nickname as 회원명,
    m.role as 역할,
    COUNT(r.id) as 예약수
FROM member m
LEFT JOIN reservation r ON m.id = r.member_id
GROUP BY m.id, m.nickname, m.role
ORDER BY 예약수 DESC;

-- 가이드별 통계
SELECT
    g.title as 가이드제목,
    m.nickname as 가이드명,
    g.company_name as 회사,
    COUNT(r.id) as 총예약수,
    ROUND(AVG(rev.star_review), 2) as 평균평점,
    COUNT(rev.id) as 리뷰수
FROM guide g
JOIN member m ON g.member_id = m.id
LEFT JOIN reservation r ON g.id = r.guide_id
LEFT JOIN review rev ON r.id = rev.reservation_id
GROUP BY g.id, g.title, m.nickname, g.company_name
ORDER BY 총예약수 DESC;

-- 예약 상태별 현황
SELECT
    status as 상태,
    COUNT(*) as 개수
FROM reservation
GROUP BY status
ORDER BY 개수 DESC;

-- 채팅 주제별 가이드 수
SELECT
    ct.topic_name as 주제,
    COUNT(DISTINCT gct.guide_id) as 가이드수
FROM chat_topic ct
LEFT JOIN guide_chat_topic gct ON ct.id = gct.chat_topic_id
GROUP BY ct.id, ct.topic_name
ORDER BY 가이드수 DESC;
```

### 테이블 목록 확인

```sql
-- 모든 테이블 목록
SHOW TABLES;

-- 특정 테이블의 구조 확인
DESC member;
DESC guide;
DESC reservation;
```

---

## Spring Boot 애플리케이션 연동

### application.yml 설정 예시

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/crema?useSSL=false&serverTimezone=Asia/Seoul&characterEncoding=UTF-8
    username: root  # 또는 crema_user
    password: your_password  # 실제 비밀번호로 변경
    driver-class-name: com.mysql.cj.jdbc.Driver

  jpa:
    hibernate:
      ddl-auto: update  # 개발: update, 프로덕션: validate
    show-sql: true
    properties:
      hibernate:
        format_sql: true
        dialect: org.hibernate.dialect.MySQL8Dialect

  sql:
    init:
      mode: never  # 더미 데이터는 수동으로 적용하므로 never 설정
```

### 환경 변수 설정 (.env 파일)

```bash
# Database Configuration
DB_HOST=localhost
DB_PORT=3306
DB_NAME=crema
DB_USERNAME=root
DB_PASSWORD=your_password
```

---

## 문제 해결

### 1. "Access denied for user" 오류

```sql
-- MySQL 접속 후
ALTER USER 'root'@'localhost' IDENTIFIED BY 'new_password';
FLUSH PRIVILEGES;
```

### 2. "Unknown database 'crema'" 오류

```sql
-- 데이터베이스가 없는 경우
CREATE DATABASE crema CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 3. Foreign Key 제약 조건 오류

더미 데이터 SQL 파일은 이미 외래키 체크를 비활성화/재활성화하도록 구성되어 있습니다.
하지만 문제가 발생하면:

```sql
SET FOREIGN_KEY_CHECKS = 0;
-- SQL 실행
SET FOREIGN_KEY_CHECKS = 1;
```

### 4. 기존 데이터 완전 삭제 후 재적용

```sql
-- 주의: 모든 데이터가 삭제됩니다!
USE crema;

SET FOREIGN_KEY_CHECKS = 0;

-- 모든 테이블 삭제
DROP TABLE IF EXISTS video_call_shared_file;
DROP TABLE IF EXISTS session_chat_log;
DROP TABLE IF EXISTS participants;
DROP TABLE IF EXISTS video_session;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS candidate;
DROP TABLE IF EXISTS meeting_room;
DROP TABLE IF EXISTS hash_tag;
DROP TABLE IF EXISTS experience_detail;
DROP TABLE IF EXISTS experience_group;
DROP TABLE IF EXISTS review_experience;
DROP TABLE IF EXISTS review;
DROP TABLE IF EXISTS time_unit;
DROP TABLE IF EXISTS reservation;
DROP TABLE IF EXISTS survey_file;
DROP TABLE IF EXISTS survey;
DROP TABLE IF EXISTS time_slot;
DROP TABLE IF EXISTS guide_schedule;
DROP TABLE IF EXISTS guide_chat_topic;
DROP TABLE IF EXISTS guide_job_field;
DROP TABLE IF EXISTS guide;
DROP TABLE IF EXISTS member_chat_topic;
DROP TABLE IF EXISTS chat_topic;
DROP TABLE IF EXISTS member_job_field;
DROP TABLE IF EXISTS member;

SET FOREIGN_KEY_CHECKS = 1;

-- 이후 Spring Boot 애플리케이션 실행 시 테이블이 자동 생성됩니다 (ddl-auto: update)
-- 또는 더미 데이터 SQL 파일을 다시 실행합니다.
```

### 5. 테이블은 있는데 데이터만 삭제하고 싶은 경우

```sql
-- dummy-data.sql 파일은 INSERT IGNORE를 사용하여 중복을 방지합니다.
-- 데이터를 완전히 삭제하고 다시 넣으려면 테이블을 먼저 비우세요.

-- 모든 데이터 삭제 (외래키 순서 주의)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE reservation;
TRUNCATE TABLE survey;
TRUNCATE TABLE guide_chat_topic;
TRUNCATE TABLE guide_job_field;
TRUNCATE TABLE guide;
TRUNCATE TABLE member_chat_topic;
TRUNCATE TABLE member_job_field;
TRUNCATE TABLE member;
TRUNCATE TABLE chat_topic;
SET FOREIGN_KEY_CHECKS = 1;

-- 그 다음 다시 실행
SOURCE src/main/resources/dummy-data.sql;
```

---

## 데이터 구성 요약

더미 데이터에는 다음 내용이 포함되어 있습니다:

### 회원 (Member)
- **ROOKIE**: 5명
  - 신입개발자김철수, 취준생박영희, 연구원이민수, 프론트지망생, 데이터분석지망
- **GUIDE**: 5명
  - 시니어개발자최강@Naver, 프론트마스터@Kakao, 풀스택개발자@스타트업, 연구원박사님@KAIST, 데이터엔지니어@Coupang

### 직무 분야 (JobField)
- IT_DEVELOPMENT_DATA: 8명
- RESEARCH_RND: 2명

### 채팅 주제 (ChatTopic)
- 12개의 주제: 이력서, 자소서, 포트폴리오, 면접, 실무, 조직문화, 워라밸, 인간관계, 합격 경험, 업계 트렌드, 직무 전환, 이직

### 예약 및 커피챗
- **총 5개 예약**
  - COMPLETED: 1개
  - CONFIRMED: 2개
  - PENDING: 2개

### 설문 (Survey)
- 5개의 설문 데이터 (각 예약마다 1개씩)

---

## 추가 리소스

- [MySQL 공식 문서](https://dev.mysql.com/doc/)
- [Spring Data JPA 문서](https://spring.io/projects/spring-data-jpa)
- [Hibernate 공식 문서](https://hibernate.org/orm/documentation/)

---

## 참고사항

1. **개발 환경에서만 사용**: 이 더미 데이터는 로컬 개발 및 테스트 용도로만 사용하세요.
2. **프로덕션 환경 주의**: 실제 서비스 환경에서는 절대 사용하지 마세요.
3. **데이터 백업**: 중요한 데이터가 있다면 먼저 백업하세요.
4. **외부 이미지 URL**: 더미 데이터의 이미지 URL은 예시입니다. 실제 서비스에서는 유효한 URL로 교체하세요.

---

**작성일**: 2025-10-17
**버전**: 1.0.0
**문의**: 문제가 발생하면 개발팀에 문의하세요.
