package coffeandcommit.crema.domain.reservation.repository;

/**
 * 가이드별 완료된 커피챗 수 집계 결과 한 줄.
 *
 * 목록 조회에서 가이드마다 countByGuideAndStatus 를 호출하던 것을
 * guideId IN (...) + GROUP BY 한 방으로 바꾸기 위한 프로젝션이다.
 */
public record GuideCompletedCount(Long guideId, Long count) {
}
