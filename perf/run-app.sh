#!/usr/bin/env bash
# =============================================================================
# 성능 측정용 앱 기동 스크립트
#
#   ./perf/run-app.sh sqllog   -> SQL 로그 ON  (쿼리 개수/내용 확인용)
#   ./perf/run-app.sh perf     -> SQL 로그 OFF (응답시간/처리량 측정용)
#
# 공통 고정 조건 (측정 재현성을 위해 명시적으로 지정)
#   - spring.sql.init.mode=never : init.sql 이 매 기동마다 전 테이블을 TRUNCATE 하므로 반드시 차단
#   - profile=local
#   - JVM 힙 고정 : GC 조건을 회차마다 동일하게
# =============================================================================
set -euo pipefail
cd "$(dirname "$0")/.."

MODE="${1:-perf}"
# JAR 환경변수로 측정 대상 jar 를 바꿀 수 있다 (before/after 비교용)
JAR="${JAR:-build/libs/Crema-0.0.1-SNAPSHOT.jar}"
LOGDIR=perf/results
mkdir -p "$LOGDIR"

COMMON=(
  --spring.profiles.active=local
  --spring.sql.init.mode=never
)

case "$MODE" in
  sqllog)
    EXTRA=( --spring.jpa.show-sql=false
            --logging.level.org.hibernate.SQL=DEBUG )
    LOG="$LOGDIR/app-sqllog.log" ;;
  perf)
    EXTRA=( --spring.jpa.show-sql=false
            --logging.level.org.hibernate.SQL=OFF )
    LOG="$LOGDIR/app-perf.log" ;;
  *) echo "사용법: $0 [sqllog|perf]"; exit 1 ;;
esac

shift || true
echo "[run-app] mode=$MODE  jar=$JAR  log=$LOG"
echo "[run-app] 추가 인자: $*"

exec java -Xms2g -Xmx2g -XX:+UseG1GC \
  -jar "$JAR" \
  "${COMMON[@]}" "${EXTRA[@]}" "$@" > "$LOG" 2>&1
