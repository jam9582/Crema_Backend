#!/usr/bin/env python3
"""
측정 결과를 SVG 막대 그래프로 그린다.

외부 라이브러리를 쓰지 않는 이유: 이 저장소에 파이썬 의존성을 새로 추가하지
않으려는 것. SVG 는 깃허브 마크다운에서 그대로 렌더링되고 확대해도 깨지지 않는다.

입력은 이 파일 아래쪽 CHARTS 에 하드코딩한다. 값은 전부 실측치이며
출처(어느 측정 회차인지)를 주석으로 남긴다.
"""
import html
from pathlib import Path

W, BAR_H, GAP, PAD_L, PAD_T, PAD_B = 720, 30, 14, 210, 56, 44

# 라이트/다크 양쪽에서 읽히는 색
C_BEFORE = "#d1495b"
C_AFTER = "#2a9d8f"
C_MID = "#6c8ebf"


def bar_chart(title, unit, rows, note=""):
    """rows: [(라벨, 값, 색)]  값이 클수록 막대가 길다."""
    n = len(rows)
    h = PAD_T + n * (BAR_H + GAP) + PAD_B
    plot_w = W - PAD_L - 130
    vmax = max(v for _, v, _ in rows) or 1

    out = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{h}" '
        f'viewBox="0 0 {W} {h}" font-family="-apple-system,BlinkMacSystemFont,Segoe UI,sans-serif">',
        '<style>'
        '.t{font-size:15px;font-weight:600;fill:#111}'
        '.s{font-size:11px;fill:#666}'
        '.l{font-size:12px;fill:#333}'
        '.v{font-size:12px;font-weight:600;fill:#111}'
        '@media (prefers-color-scheme:dark){'
        '.t{fill:#f0f0f0}.s{fill:#aaa}.l{fill:#ddd}.v{fill:#fff}}'
        '</style>',
        f'<text x="12" y="24" class="t">{html.escape(title)}</text>',
        f'<text x="12" y="42" class="s">{html.escape(unit)}</text>',
    ]
    y = PAD_T
    for label, val, color in rows:
        bw = max(2, plot_w * val / vmax)
        out.append(f'<text x="{PAD_L-10}" y="{y+BAR_H*0.68}" class="l" text-anchor="end">{html.escape(label)}</text>')
        out.append(f'<rect x="{PAD_L}" y="{y}" width="{bw:.1f}" height="{BAR_H}" rx="4" fill="{color}"/>')
        txt = f'{val:,.0f}' if val >= 100 else f'{val:,.1f}'
        out.append(f'<text x="{PAD_L+bw+8:.1f}" y="{y+BAR_H*0.68}" class="v">{txt}</text>')
        y += BAR_H + GAP
    if note:
        out.append(f'<text x="12" y="{h-14}" class="s">{html.escape(note)}</text>')
    out.append('</svg>')
    return '\n'.join(out)


CHARTS = [
    # ---- 요청당 쿼리 수 ----
    # 출처: perf/measure-queries.sh (MySQL Com_select 카운터 델타).
    #      결정적 값이라 회차 간 변동이 없다.
    ("queries-latest.svg", bar_chart(
        "요청당 MySQL 쿼리 수 — GET /api/guides?sort=latest&size=20",
        "낮을수록 좋음 · MySQL Com_select 카운터 실측 · 가이드 9,005명 / 리뷰 20만 건",
        [("원본", 166, C_BEFORE),
         ("① 통계 집계 일괄화", 89, C_MID),
         ("② + 인기순 DB 정렬", 89, C_MID),
         ("③ + batch_fetch_size", 51, C_AFTER)],
        "②는 인기순 경로만 바꾼 변경이라 최신순 쿼리 수는 그대로다")),

    ("queries-popular.svg", bar_chart(
        "요청당 MySQL 쿼리 수 — GET /api/guides?sort=popular&size=20",
        "낮을수록 좋음 · 응답은 20건인데 원본은 공개 가이드 9,005명 전원을 읽었다",
        [("원본", 72046, C_BEFORE),
         ("① 통계 집계 일괄화", 36029, C_MID),
         ("② + 인기순 DB 정렬", 89, C_AFTER),
         ("③ + batch_fetch_size", 51, C_AFTER)],
        "72,046 = 8 x 9,005 + 6")),

    # ---- 단일 요청 응답시간 ----
    # 출처: perf/bench-single.sh 를 원본/최종 번갈아 2라운드 돌린 값의 중앙값.
    #      장비가 시간이 갈수록 느려지므로 한 라운드 안에서 짝지어 비교했다.
    ("latency-single.svg", bar_chart(
        "단일 요청 응답시간 (부하 없음)",
        "낮을수록 좋음 · 원본/최종을 번갈아 2라운드 측정한 중앙값 · 단위 ms",
        [("popular        원본", 6300, C_BEFORE),
         ("popular        최종", 403, C_AFTER),
         ("latest s=100   원본", 266, C_BEFORE),
         ("latest s=100   최종", 169, C_AFTER),
         ("latest s=20    원본", 125, C_BEFORE),
         ("latest s=20    최종", 89, C_AFTER)],
        "popular 는 약 15배 단축")),

    # ---- 부하 시 처리량 ----
    # 출처: perf/compare.sh 5라운드 교차 측정의 라운드별 중앙값.
    #      변동이 커서 방향성 참고용이다. 각 라운드 값은 04-결과.md 에 전부 적었다.
    ("throughput.svg", bar_chart(
        "부하 시 처리량 — VU 30, 45초, latest size=20",
        "높을수록 좋음 · 원본/최종 교차 5라운드의 중앙값 · 변동이 커서 방향성 참고용",
        [("원본", 46.9, C_BEFORE),
         ("최종", 76.5, C_AFTER)],
        "라운드별 값 원본 75.6/40.6/53.5/46.9/39.4 · 최종 35.7/88.4/76.5/78.1/60.8")),

    ("p95.svg", bar_chart(
        "부하 시 p95 응답시간 — VU 30, 45초",
        "낮을수록 좋음 · 원본/최종 교차 5라운드의 중앙값 · 단위 ms",
        [("원본", 1130, C_BEFORE),
         ("최종", 785, C_AFTER)],
        "실패율은 양쪽 모두 0%")),
]


def main():
    out_dir = Path(__file__).resolve().parent.parent / "docs" / "performance" / "charts"
    out_dir.mkdir(parents=True, exist_ok=True)
    for name, svg in CHARTS:
        (out_dir / name).write_text(svg, encoding="utf-8")
        print(f"  {out_dir / name}")


if __name__ == "__main__":
    main()
