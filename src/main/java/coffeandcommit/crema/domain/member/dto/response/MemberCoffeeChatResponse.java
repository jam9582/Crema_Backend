package coffeandcommit.crema.domain.member.dto.response;

import coffeandcommit.crema.domain.guide.enums.TimeType;
import coffeandcommit.crema.domain.reservation.entity.Reservation;
import coffeandcommit.crema.domain.reservation.enums.Status;
import coffeandcommit.crema.domain.review.dto.response.GuideInfo;
import coffeandcommit.crema.global.common.util.DateTimeUtil;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Schema(description = "멤버 커피챗 예약 응답")
public class MemberCoffeeChatResponse {

    @Schema(description = "예약 ID", example = "1")
    private Long reservationId;

    @Schema(description = "가이드 정보")
    private GuideInfo guide;

    @Schema(description = "신청일자 (ISO String)", example = "2025-08-15T14:01:00")
    private String createdAt;

    @Schema(description = "희망 날짜 (yyyy-MM-dd)", example = "2025-08-26")
    private String preferredDateOnly;

    @Schema(description = "희망 요일", example = "화")
    private String preferredDayOfWeek;

    @Schema(description = "희망 시간 범위 (HH:mm~HH:mm)", example = "19:00~19:30")
    private String preferredTimeRange;

    @Schema(description = "예약 상태", example = "PENDING")
    private Status status;

    @Schema(description = "화상채팅방 세션 ID", example = "session_reservation_1_2025-08-26T19:00:00")
    private String videoSessionId;

    @Schema(description = "시간 타입", example = "MINUTE_30")
    private String timeType;

    public static MemberCoffeeChatResponse from(Reservation reservation) {
        GuideInfo guideInfo = GuideInfo.from(reservation.getGuide());

        String createdAt = reservation.getCreatedAt() != null
                ? reservation.getCreatedAt().toString()
                : null;

        String timeTypeName = null;
        TimeType timeType = null;
        if (reservation.getTimeUnit() != null && reservation.getTimeUnit().getTimeType() != null) {
            timeType = reservation.getTimeUnit().getTimeType();
            timeTypeName = timeType.name();
        }

        LocalDateTime preferredDateTime = null;
        if (reservation.getSurvey() != null) {
            preferredDateTime = reservation.getSurvey().getPreferredDate();
        }

        return MemberCoffeeChatResponse.builder()
                .reservationId(reservation.getId())
                .guide(guideInfo)
                .createdAt(createdAt)
                .preferredDateOnly(DateTimeUtil.toDateString(preferredDateTime))
                .preferredDayOfWeek(DateTimeUtil.toDayOfWeekDescription(preferredDateTime))
                .preferredTimeRange(DateTimeUtil.toTimeRange(preferredDateTime, timeType))
                .status(reservation.getStatus())
                .timeType(timeTypeName)
                .build();
    }
}
