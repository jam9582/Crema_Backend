#!/usr/bin/env bash
# 단일 요청 응답시간 측정 (부하 없이). N회 반복해 중앙값/평균/최대를 낸다.
# popular 처럼 1회가 수 초 걸려 부하 테스트가 불가능한 경로에 쓴다.
set -euo pipefail
cd "$(dirname "$0")/.."
LABEL="$1"; PATH_Q="$2"; N="${3:-10}"
TOKEN=$(cat perf/results/token.txt)
# 워밍업 2회는 통계에서 제외
for i in 1 2; do curl -s -m 900 -o /dev/null -H "Authorization: Bearer $TOKEN" "http://localhost:8080${PATH_Q}"; done
TIMES=()
for i in $(seq 1 "$N"); do
  T=$(curl -s -m 900 -o /dev/null -w '%{time_total}' -H "Authorization: Bearer $TOKEN" "http://localhost:8080${PATH_Q}")
  TIMES+=("$T")
done
printf '%s\n' "${TIMES[@]}" | python3 -c "
import sys, statistics
v=[float(x)*1000 for x in sys.stdin]
v_s=sorted(v)
print(f'$LABEL | n=%d | 중앙값 %.1f ms | 평균 %.1f ms | 최소 %.1f | 최대 %.1f' %
      (len(v), statistics.median(v), statistics.mean(v), v_s[0], v_s[-1]))
"
