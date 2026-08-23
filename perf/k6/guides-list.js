/**
 * GET /api/guides 목록 조회 부하 테스트
 *
 * 측정 대상 하나에만 집중한다. 로그인은 테스트 시작 전 1회만 수행하고
 * 토큰을 공유해, 로그인 비용이 목록 조회 수치에 섞이지 않게 한다.
 *
 * 실행:
 *   k6 run -e TOKEN=$(cat perf/results/token.txt) \
 *          -e VUS=50 -e DURATION=60s \
 *          --summary-export perf/results/<이름>.json \
 *          perf/k6/guides-list.js
 */
import http from 'k6/http';
import { check } from 'k6';
import { Trend, Rate } from 'k6/metrics';

const BASE = __ENV.BASE_URL || 'http://localhost:8080';
const TOKEN = __ENV.TOKEN;
const VUS = parseInt(__ENV.VUS || '50');
const DURATION = __ENV.DURATION || '60s';
const SORT = __ENV.SORT || 'latest';

const listDuration = new Trend('guides_list_duration', true);
const listOk = new Rate('guides_list_ok');

export const options = {
    scenarios: {
        list: {
            executor: 'constant-vus',
            vus: VUS,
            duration: DURATION,
            gracefulStop: '10s',
        },
    },
    // 임계값은 통과/실패 판정용이 아니라 결과 요약에 p95 를 남기기 위한 것.
    thresholds: {
        'guides_list_duration': ['p(95)>=0'],
    },
    discardResponseBodies: false,
};

const params = {
    headers: { Authorization: `Bearer ${TOKEN}` },
    tags: { name: 'GET /api/guides' },
    timeout: '120s',
};

export default function () {
    // 페이지를 0~29 사이에서 돌려 특정 페이지 캐시 효과에 기대지 않게 한다.
    const page = __ITER % 30;
    const res = http.get(`${BASE}/api/guides?page=${page}&size=20&sort=${SORT}`, params);

    listDuration.add(res.timings.duration);
    const ok = check(res, {
        'status 200': (r) => r.status === 200,
        'content 20건': (r) => {
            try { return JSON.parse(r.body).result.content.length === 20; }
            catch (e) { return false; }
        },
    });
    listOk.add(ok);
}
