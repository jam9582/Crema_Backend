#!/usr/bin/env bash
# 시딩 실행 래퍼. .env 에서 DB 접속정보를 읽는다.
set -euo pipefail
cd "$(dirname "$0")/../.."
set -a; source .env; set +a
ACTION="${1:-seed}"
FILE="perf/seed/${ACTION}.sql"
[ -f "$FILE" ] || { echo "없는 스크립트: $FILE (seed | cleanup)"; exit 1; }
echo "[$(date '+%H:%M:%S')] $FILE 실행 -> ${DB_NAME}@${DB_HOST}:${DB_PORT}"
time mysql -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USERNAME" -p"$DB_PASSWORD" "$DB_NAME" < "$FILE"
echo "[$(date '+%H:%M:%S')] 완료"
