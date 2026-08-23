#!/usr/bin/env bash
# =============================================================================
# 요청 1건이 MySQL 에 실제로 던지는 쿼리 수를 측정한다.
#
# 방식: MySQL 의 SHOW GLOBAL STATUS 카운터(Com_select) 를 요청 전후로 읽어 차이를 낸다.
#       Hibernate 로그를 파싱하는 방식은 람다 내부/지연로딩을 놓치기 쉬우므로
#       DB 가 실제로 받은 쿼리를 세는 이 방식을 택했다.
#
# 사용: ./perf/measure-queries.sh "<라벨>" "<경로+쿼리스트링>"
# =============================================================================
set -euo pipefail
cd "$(dirname "$0")/.."
set -a; source .env; set +a

LABEL="$1"
PATH_Q="$2"
TOKEN=$(cat perf/results/token.txt)

q() { mysql -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USERNAME" -p"$DB_PASSWORD" "$DB_NAME" -N -B \
      -e "SHOW GLOBAL STATUS LIKE 'Com_select'" 2>/dev/null | awk '{print $2}'; }

# 워밍업 1회 (JIT/커넥션/캐시 조건을 회차마다 동일하게)
curl -s -m 300 -o /dev/null -H "Authorization: Bearer $TOKEN" "http://localhost:8080${PATH_Q}"

BEFORE=$(q)
OUT=$(curl -s -m 300 -w '\n%{http_code} %{time_total} %{size_download}' \
      -H "Authorization: Bearer $TOKEN" "http://localhost:8080${PATH_Q}")
AFTER=$(q)

META=$(echo "$OUT" | tail -1)
CODE=$(echo "$META" | awk '{print $1}')
TIME=$(echo "$META" | awk '{print $2}')
SIZE=$(echo "$META" | awk '{print $3}')
DELTA=$(( AFTER - BEFORE ))

printf '%-34s | HTTP %-3s | %8.3f s | %9s B | 쿼리 %6d 회\n' \
       "$LABEL" "$CODE" "$TIME" "$SIZE" "$DELTA"
