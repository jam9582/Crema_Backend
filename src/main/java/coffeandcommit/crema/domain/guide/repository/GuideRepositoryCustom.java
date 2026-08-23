package coffeandcommit.crema.domain.guide.repository;

import coffeandcommit.crema.domain.globalTag.enums.JobNameType;
import coffeandcommit.crema.domain.globalTag.enums.TopicNameType;
import coffeandcommit.crema.domain.guide.entity.Guide;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface GuideRepositoryCustom {

    /** 최신순(기본 정렬) 목록 조회. */
    Page<Guide> findBySearchConditions(
            List<JobNameType> jobNames,
            List<TopicNameType> chatTopicNames,
            String keyword,
            Pageable pageable
    );

    /** 인기순(리뷰 많은 순) 목록 조회. 정렬과 페이징을 DB 에서 처리한다. */
    Page<Guide> findBySearchConditionsOrderByReviewCount(
            List<JobNameType> jobNames,
            List<TopicNameType> chatTopicNames,
            String keyword,
            Pageable pageable
    );
}

