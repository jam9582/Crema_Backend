package coffeandcommit.crema.domain.review.repository;

import coffeandcommit.crema.domain.guide.entity.Guide;
import coffeandcommit.crema.domain.reservation.entity.Reservation;
import coffeandcommit.crema.domain.review.entity.Review;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.util.Collection;
import java.util.List;
import java.util.Optional;

@Repository
public interface ReviewRepository extends JpaRepository<Review, Long> {
    boolean existsByReservation(Reservation reservation);

    @Query("""
        select distinct r from Review r
        join fetch r.reservation res
        left join fetch r.experienceEvaluations re
        left join fetch re.experienceGroup eg
        where r.id = :id
    """)
    Optional<Review> findByIdWithExperiences(@Param("id") Long id);

    List<Review> findByReservationIdIn(Collection<Long> reservationIds);

    @Query("SELECT COALESCE(AVG(r.starReview), 0.0) FROM Review r WHERE r.reservation.guide.id = :guideId")
    Double getAverageScoreByGuideId(@Param("guideId") Long guideId);

    @Query("""
            SELECT COUNT(r)
            FROM Review r
            WHERE r.reservation.guide.id = :guideId
    """)
    Long countByGuideId(@Param("guideId") Long guideId);


    @Query("""
            SELECT COUNT(r)
            FROM Review r
            WHERE r.reservation.guide = :guide
    """)
    Long countByGuide(@Param("guide") Guide guide);

    @Query("SELECT AVG(r.starReview) FROM Review r WHERE r.reservation.guide = :guide")
    BigDecimal calculateAverageStarByGuide(@Param("guide") Guide guide);

    /**
     * 여러 가이드의 리뷰 수와 평균 별점을 한 번에 집계한다.
     *
     * 기존에는 가이드마다 countByGuide(1회) + calculateAverageStarByGuide(1회) 를 호출해
     * 페이지 크기 20 이면 리뷰 관련 쿼리만 40회가 나갔다.
     * 두 집계 모두 Review 대상이므로 하나의 GROUP BY 로 합친다.
     *
     * 주의: 리뷰가 0건인 가이드는 GROUP BY 결과에 없다. 호출부에서 0 / null 로 채운다.
     *
     * AVG 결과는 Double 로 받는다. CAST(.. AS BigDecimal) 을 쓰면 Hibernate 가
     * 소수 2자리로 먼저 반올림해 이중 반올림이 발생한다 (GuideReviewStats 주석 참고).
     */
    @Query("""
            SELECT new coffeandcommit.crema.domain.review.repository.GuideReviewStats(
                       r.reservation.guide.id, COUNT(r), AVG(r.starReview))
            FROM Review r
            WHERE r.reservation.guide.id IN :guideIds
            GROUP BY r.reservation.guide.id
    """)
    List<GuideReviewStats> findReviewStatsByGuideIds(@Param("guideIds") Collection<Long> guideIds);

    @EntityGraph(attributePaths = {
            "reservation",
            "reservation.member"
    })
    Page<Review> findByReservation_GuideOrderByCreatedAtDesc(Guide targetGuide, Pageable pageable);

    @Query("""
        select distinct r from Review r
        left join fetch r.experienceEvaluations re
        left join fetch re.experienceGroup eg
        where r.id in :ids
    """)
    List<Review> findAllWithExperiencesByIdIn(@Param("ids") Collection<Long> ids);
}
