#!/usr/bin/env bash
# =============================================================================
# 여러 버전을 교차로 번갈아 측정한다.
#
# 왜 필요한가: 앱/DB/부하생성기를 한 노트북에서 돌리다 보니 장시간 측정하면
# 뒤로 갈수록 느려진다. A 를 다 재고 B 를 재면 그 하락분이 B 의 효과로
# 오인된다. 라운드마다 A -> B -> ... 순서로 번갈아 재고 라운드별 중앙값을
# 비교하면 시간에 따른 하락이 모든 버전에 고르게 섞인다.
#
# 사용: ./perf/compare.sh <라운드수> <초> <라벨=jar> [<라벨=jar> ...]
# =============================================================================
set -euo pipefail
cd "$(dirname "$0")/.."
ROUNDS="$1"; DUR="$2"; shift 2
SPECS=("$@")
OUT=perf/results/compare
mkdir -p "$OUT"
: > "$OUT/raw.tsv"

for round in $(seq 1 "$ROUNDS"); do
  for spec in "${SPECS[@]}"; do
    LABEL="${spec%%=*}"; JARP="${spec#*=}"

    pkill -f "perf/jars/" 2>/dev/null || true
    sleep 3
    JAR="$JARP" nohup ./perf/run-app.sh perf > /dev/null 2>&1 &
    for i in $(seq 1 90); do curl -s -m 2 -o /dev/null http://localhost:8080/api/debug/ping 2>/dev/null && break; sleep 1; done

    NICK=$(curl -s -m 15 -X POST http://localhost:8080/api/test/auth/create-rookie \
           | python3 -c "import sys,json;print(json.load(sys.stdin)['result']['nickname'])")
    TOK=$(curl -s -m 15 -X POST http://localhost:8080/api/test/auth/login -H "Content-Type: application/json" \
          -d "{\"nickname\":\"$NICK\"}" | python3 -c "import sys,json;print(json.load(sys.stdin)['result']['accessToken'])")

    # 워밍업 후 냉각 - 매 회차의 출발 조건을 맞춘다
    for i in $(seq 1 20); do curl -s -m 60 -o /dev/null -H "Authorization: Bearer $TOK" \
        "http://localhost:8080/api/guides?page=$i&size=20&sort=latest"; done
    sleep 20

    R=$(k6 run -e TOKEN="$TOK" -e VUS=30 -e DURATION="$DUR" -e SORT=latest \
        --summary-export "$OUT/${LABEL}-r${round}.json" --quiet perf/k6/guides-list.js 2>&1 \
        | grep -E "http_reqs\.|http_req_duration\.")
    RPS=$(echo "$R" | grep "http_reqs" | grep -oE '[0-9.]+/s' | tr -d '/s')
    P95=$(echo "$R" | grep "http_req_duration" | grep -oE 'p\(95\)=[0-9.]+m?s' | sed 's/p(95)=//')
    printf '%s\t%s\t%s\t%s\n' "$round" "$LABEL" "$RPS" "$P95" | tee -a "$OUT/raw.tsv"
  done
done

echo
echo "===== 라운드별 결과 ====="
python3 - "$OUT/raw.tsv" <<'PY'
import sys, statistics, collections, re
rows=[l.split('\t') for l in open(sys.argv[1]).read().strip().split('\n') if l.strip()]
by=collections.OrderedDict()
for r,lab,rps,p95 in rows:
    by.setdefault(lab,{'rps':[], 'p95':[]})
    by[lab]['rps'].append(float(rps))
    m=re.match(r'([0-9.]+)(ms|s)', p95)
    by[lab]['p95'].append(float(m.group(1))*(1000 if m.group(2)=='s' else 1))
print(f"{'버전':<16}{'처리량 중앙값':>16}{'각 라운드':>34}{'p95 중앙값':>14}")
for lab,d in by.items():
    rounds=' '.join(f'{v:.1f}' for v in d['rps'])
    print(f"{lab:<16}{statistics.median(d['rps']):>13.1f} req/s   {rounds:>30}{statistics.median(d['p95']):>11.0f} ms")
PY
