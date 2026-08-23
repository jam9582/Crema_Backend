package coffeandcommit.crema.domain.review.repository;

/**
 * 가이드별 리뷰 집계 결과 한 줄 (리뷰 수 + 평균 별점).
 *
 * 기존에는 countByGuide / calculateAverageStarByGuide 를 가이드마다 각각 호출했다.
 * 둘 다 Review 를 대상으로 하므로 하나의 GROUP BY 쿼리로 합칠 수 있다.
 *
 * averageStar 가 BigDecimal 이 아니라 Double 인 이유:
 *   HQL 의 AVG() 는 Double 로 추론된다. 이를 BigDecimal 생성자에 맞추려고
 *   CAST(AVG(..) AS BigDecimal) 을 썼더니 Hibernate 가 소수 2자리로 먼저
 *   반올림해버려(3.045 -> 3.05), 이후 1자리 반올림에서 3.0 이 아니라 3.1 이 나왔다.
 *   이중 반올림을 피하려고 AVG 결과를 Double 그대로 받고,
 *   호출부에서 BigDecimal.valueOf(double) 로 감싸 1자리 반올림을 한 번만 한다.
 */
public record GuideReviewStats(Long guideId, Long reviewCount, Double averageStar) {
}
