package coffeandcommit.crema.domain.review.repository;

/**
 * 가이드별 '도움 됐어요' 수 집계 결과 한 줄.
 */
public record GuideThumbsUpCount(Long guideId, Long count) {
}
