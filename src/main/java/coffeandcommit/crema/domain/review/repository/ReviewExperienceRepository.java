package coffeandcommit.crema.domain.review.repository;

import coffeandcommit.crema.domain.guide.entity.ExperienceGroup;
import coffeandcommit.crema.domain.guide.entity.Guide;
import coffeandcommit.crema.domain.review.entity.ReviewExperience;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Collection;
import java.util.List;

@Repository
public interface ReviewExperienceRepository extends JpaRepository<ReviewExperience, Long> {
    @Query("""
            SELECT COUNT(re)
            FROM ReviewExperience re
            WHERE re.experienceGroup.guide = :guide
              AND re.isThumbsUp = true
    """)
    Long countThumbsUpByGuide(@Param("guide") Guide guide);

    /**
     * 여러 가이드의 '도움 됐어요' 수를 한 번에 집계한다.
     *
     * 주의: 0건인 가이드는 GROUP BY 결과에 없다. 호출부에서 0 으로 채운다.
     */
    @Query("""
            SELECT new coffeandcommit.crema.domain.review.repository.GuideThumbsUpCount(
                       re.experienceGroup.guide.id, COUNT(re))
            FROM ReviewExperience re
            WHERE re.experienceGroup.guide.id IN :guideIds
              AND re.isThumbsUp = true
            GROUP BY re.experienceGroup.guide.id
    """)
    List<GuideThumbsUpCount> countThumbsUpByGuideIds(@Param("guideIds") Collection<Long> guideIds);

    Long countByExperienceGroup(ExperienceGroup experienceGroup);

    Long countByExperienceGroupAndIsThumbsUpTrue(ExperienceGroup experienceGroup);
}
