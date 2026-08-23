package coffeandcommit.crema.domain.guide.repository;

import com.querydsl.core.BooleanBuilder;
import com.querydsl.core.types.Order;
import com.querydsl.core.types.OrderSpecifier;
import com.querydsl.core.types.dsl.ComparableExpressionBase;
import com.querydsl.jpa.JPAExpressions;
import com.querydsl.jpa.impl.JPAQueryFactory;
import coffeandcommit.crema.domain.globalTag.enums.JobNameType;
import coffeandcommit.crema.domain.globalTag.enums.TopicNameType;
import coffeandcommit.crema.domain.guide.entity.Guide;
import coffeandcommit.crema.domain.guide.entity.QGuide;
import coffeandcommit.crema.domain.guide.entity.QGuideJobField;
import coffeandcommit.crema.domain.guide.entity.QHashTag;
import coffeandcommit.crema.domain.guide.entity.QGuideChatTopic;
import coffeandcommit.crema.domain.globalTag.entity.QChatTopic;
import coffeandcommit.crema.domain.review.entity.QReview;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;

@Repository
public class GuideRepositoryImpl implements GuideRepositoryCustom {

    private final JPAQueryFactory queryFactory;

    public GuideRepositoryImpl(JPAQueryFactory queryFactory) {
        this.queryFactory = queryFactory;
    }

    @Override
    public Page<Guide> findBySearchConditions(List<JobNameType> jobNames, List<TopicNameType> chatTopicNames, String keyword, Pageable pageable) {
        QGuide g = QGuide.guide;

        BooleanBuilder where = buildSearchPredicate(g, jobNames, chatTopicNames, keyword);
        var contentQuery = queryFactory
                .select(g)
                .from(g)
                .where(where);

        // 정렬 적용 (허용 필드만) + 기본정렬(단일 키)
        List<OrderSpecifier<?>> orderSpecifiers = toOrderSpecifiers(pageable.getSort(), g);
        if (orderSpecifiers.isEmpty()) {
            contentQuery.orderBy(g.modifiedAt.desc());
        } else {
            for (OrderSpecifier<?> os : orderSpecifiers) {
                contentQuery.orderBy(os);
            }
        }

        List<Guide> content = pageable.isUnpaged()
                ? contentQuery.fetch()
                : contentQuery.offset(pageable.getOffset()).limit(pageable.getPageSize()).fetch();

        Long total = queryFactory
                .select(g.id.count())
                .from(g)
                .where(where)
                .fetchOne();

        return new PageImpl<>(content, pageable, total == null ? 0L : total);
    }

    /**
     * 인기순(리뷰 많은 순) 목록을 DB 에서 정렬·페이징해 가져온다.
     *
     * 기존 구현은 조건에 맞는 가이드를 unpaged 로 전부 읽어와 자바 메모리에서
     * 정렬한 뒤 필요한 페이지만 잘라냈다. 가이드가 9천 명이면 9천 명 전부를
     * DTO 로 변환하면서 지연로딩까지 태우고 20명만 응답했다.
     *
     * 정렬 키인 "리뷰 수"를 LEFT JOIN + COUNT 로 DB 에서 계산하고 그대로
     * ORDER BY 에 쓰면, 실제로 읽어오는 가이드는 한 페이지 분량뿐이다.
     *
     * 동순위 처리: 기존 코드는 modifiedAt 내림차순으로 정렬된 리스트를
     * 자바의 안정 정렬(stable sort)로 다시 정렬했으므로, 리뷰 수가 같으면
     * modifiedAt 내림차순이 유지됐다. 같은 순서를 내려면 두 번째 정렬 키가
     * 필요해 ORDER BY 에 g.modifiedAt DESC 를 명시했다.
     */
    @Override
    public Page<Guide> findBySearchConditionsOrderByReviewCount(
            List<JobNameType> jobNames, List<TopicNameType> chatTopicNames,
            String keyword, Pageable pageable) {

        QGuide g = QGuide.guide;
        QReview r = QReview.review;

        BooleanBuilder where = buildSearchPredicate(g, jobNames, chatTopicNames, keyword);

        var contentQuery = queryFactory
                .select(g)
                .from(g)
                .leftJoin(r).on(r.reservation.guide.eq(g))
                .where(where)
                .groupBy(g.id)
                .orderBy(r.count().desc(), g.modifiedAt.desc());

        List<Guide> content = pageable.isUnpaged()
                ? contentQuery.fetch()
                : contentQuery.offset(pageable.getOffset()).limit(pageable.getPageSize()).fetch();

        Long total = queryFactory
                .select(g.id.count())
                .from(g)
                .where(where)
                .fetchOne();

        return new PageImpl<>(content, pageable, total == null ? 0L : total);
    }

    /**
     * 목록 조회의 검색 조건(공개 여부 + 직무/주제/키워드 필터)을 조립한다.
     * 최신순과 인기순이 같은 조건을 써야 하므로 한 곳에 모아둔다.
     */
    private BooleanBuilder buildSearchPredicate(QGuide g,
                                                List<JobNameType> jobNames,
                                                List<TopicNameType> chatTopicNames,
                                                String keyword) {
        QGuideJobField gjf = QGuideJobField.guideJobField;
        QHashTag ht = QHashTag.hashTag;
        QGuideChatTopic gct = QGuideChatTopic.guideChatTopic;
        QChatTopic ct = QChatTopic.chatTopic;

        BooleanBuilder where = new BooleanBuilder();
        where.and(g.isOpened.isTrue());

        // 직무 필터: EXISTS 사용으로 메인 쿼리 조인 최소화
        if (jobNames != null && !jobNames.isEmpty()) {
            where.and(
                    JPAExpressions.selectOne()
                            .from(gjf)
                            .where(gjf.guide.eq(g)
                                    .and(gjf.jobName.in(jobNames)))
                            .exists()
            );
        }

        // 주제 필터: EXISTS로 행 증식 방지
        if (chatTopicNames != null && !chatTopicNames.isEmpty()) {
            where.and(
                    JPAExpressions.selectOne()
                            .from(gct)
                            .join(gct.chatTopic, ct)
                            .where(gct.guide.eq(g)
                                    .and(ct.topicName.in(chatTopicNames)))
                            .exists()
            );
        }

        // 키워드: 접두어 + EXISTS (태그)
        // 주의: MySQL 인덱스 활용을 위해 컬럼에 lower() 미사용 (DB 콜레이션으로 대/소문자 처리)
        // 안전성: LIKE 메타문자(% _ \\)는 이스케이프하여 와일드카드 인젝션 방지
        if (keyword != null && !keyword.isBlank()) {
            String input = keyword.trim();
            String escaped = input
                    .replace("\\", "\\\\")
                    .replace("%", "\\%")
                    .replace("_", "\\_");
            String likePrefix = escaped + "%";
            where.and(
                    g.title.like(likePrefix, '\\')
                            .or(
                                    JPAExpressions.selectOne()
                                            .from(ht)
                                            .where(ht.guide.eq(g)
                                                    .and(ht.hashTagName.like(likePrefix, '\\')))
                                            .exists()
                            )
            );
        }
        return where;
    }

    // 허용된 정렬 키만 매핑
    private List<OrderSpecifier<?>> toOrderSpecifiers(Sort sort, QGuide g) {
        List<OrderSpecifier<?>> orders = new ArrayList<>();
        if (sort == null) return orders;

        for (Sort.Order o : sort) {
            ComparableExpressionBase<?> expr = switch (o.getProperty()) {
                case "modifiedAt" -> g.modifiedAt;
                case "createdAt" -> g.createdAt;
                case "title" -> g.title;
                default -> null;
            };
            if (expr != null) {
                orders.add(new OrderSpecifier<>(o.isAscending() ? Order.ASC : Order.DESC, expr));
            }
        }
        return orders;
    }
}

