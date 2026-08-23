#!/usr/bin/env bash
# =============================================================================
# 한 버전(jar)에 대한 측정 일습을 돌린다.
#   ./perf/battery.sh <라벨> <jar경로> [추가 앱 인자...]
#
# 측정 항목
#   1) 요청당 쿼리 수      (MySQL Com_select 델타)
#   2) 단일 요청 응답시간   (부하 없음, 중앙값)
#   3) 부하 시 처리량/p95   (k6, VU30 60s)
#   4) 응답 본문 스냅샷     (개선 전후 동일성 비교용)
# =============================================================================
set -euo pipefail
cd "$(dirname "$0")/.."
LABEL="$1"; JARPATH="$2"; shift 2
OUT="perf/results/$LABEL"
mkdir -p "$OUT/golden"

pkill -f "Crema-0.0.1-SNAPSHOT.jar" 2>/dev/null || true
pkill -f "perf/jars/" 2>/dev/null || true
sleep 4

JAR="$JARPATH" nohup ./perf/run-app.sh perf "$@" > /dev/null 2>&1 &
for i in $(seq 1 90); do curl -s -m 2 -o /dev/null http://localhost:8080/api/debug/ping 2>/dev/null && break; sleep 1; done

# 매 기동마다 테스트 계정을 새로 만들어 토큰을 받는다 (계정 상태 의존 제거)
NICK=$(curl -s -m 15 -X POST http://localhost:8080/api/test/auth/create-rookie \
       | python3 -c "import sys,json;print(json.load(sys.stdin)['result']['nickname'])")
curl -s -m 15 -X POST http://localhost:8080/api/test/auth/login -H "Content-Type: application/json" \
     -d "{\"nickname\":\"$NICK\"}" \
     | python3 -c "import sys,json;print(json.load(sys.stdin)['result']['accessToken'])" > perf/results/token.txt

echo "===== [$LABEL] 1) 요청당 쿼리 수 ====="
./perf/measure-queries.sh "size=20  latest"  "/api/guides?page=0&size=20&sort=latest"   | tee -a "$OUT/queries.txt"
./perf/measure-queries.sh "size=100 latest"  "/api/guides?page=0&size=100&sort=latest"  | tee -a "$OUT/queries.txt"
./perf/measure-queries.sh "size=20  popular" "/api/guides?page=0&size=20&sort=popular"  | tee -a "$OUT/queries.txt"

echo "===== [$LABEL] 2) 단일 요청 응답시간 ====="
./perf/bench-single.sh "size=20  latest " "/api/guides?page=0&size=20&sort=latest"  15 | tee -a "$OUT/single.txt"
./perf/bench-single.sh "size=100 latest " "/api/guides?page=0&size=100&sort=latest" 10 | tee -a "$OUT/single.txt"
./perf/bench-single.sh "size=20  popular" "/api/guides?page=0&size=20&sort=popular"  5 | tee -a "$OUT/single.txt"

echo "===== [$LABEL] 3) 응답 스냅샷 ====="
TOK=$(cat perf/results/token.txt)
snap() { curl -s -m 900 -H "Authorization: Bearer $TOK" "http://localhost:8080$2" \
         | python3 -m json.tool --sort-keys > "$OUT/golden/$1.json"; }
snap latest-p0-s20   "/api/guides?page=0&size=20&sort=latest"
snap latest-p5-s20   "/api/guides?page=5&size=20&sort=latest"
snap latest-p0-s100  "/api/guides?page=0&size=100&sort=latest"
snap popular-p0-s20  "/api/guides?page=0&size=20&sort=popular"
snap popular-p3-s20  "/api/guides?page=3&size=20&sort=popular"
snap filter-job      "/api/guides?page=0&size=20&sort=latest&jobNames=IT_DEVELOPMENT_DATA"
snap filter-topic    "/api/guides?page=0&size=20&sort=latest&chatTopicNames=INTERVIEW"
snap keyword         "/api/guides?page=0&size=20&sort=latest&keyword=%EC%9D%B4%EC%A7%81"
snap filter-combo    "/api/guides?page=0&size=20&sort=latest&jobNames=DESIGN&chatTopicNames=RESUME"
snap empty-result    "/api/guides?page=0&size=20&sort=latest&keyword=zzzz-no-such-guide"
echo "스냅샷 10건 저장"

echo "===== [$LABEL] 4) 부하 테스트 (VU30, 60s, latest) ====="
k6 run -e TOKEN="$TOK" -e VUS=30 -e DURATION=60s -e SORT=latest \
  --summary-export "$OUT/k6-latest-vu30.json" --quiet perf/k6/guides-list.js 2>&1 \
  | grep -E "http_reqs|http_req_duration|http_req_failed|checks_succeeded" | tee -a "$OUT/load.txt"
