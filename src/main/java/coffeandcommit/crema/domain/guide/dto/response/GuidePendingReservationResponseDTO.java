package coffeandcommit.crema.domain.guide.dto.response;

import coffeandcommit.crema.domain.guide.entity.TimeUnit;
import coffeandcommit.crema.domain.guide.enums.TimeType;
import coffeandcommit.crema.domain.reservation.entity.Reservation;
import coffeandcommit.crema.domain.reservation.entity.Survey;
import coffeandcommit.crema.domain.reservation.enums.Status;
import coffeandcommit.crema.global.common.util.DateTimeUtil;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class GuidePendingReservationResponseDTO {

    private Long reservationId;       // 예약 ID (PK)
    private MemberInfo member;        // 멘티 정보
    private String createdAt;         // 신청 완료된 시각 (ISO String)
    private String preferredDateOnly;     // 희망 날짜 (yyyy-MM-dd)
    private String preferredDayOfWeek;  // 요일 (예: 월요일)
    private String preferredTimeRange;     // 희망 시간 범위 (HH:mm~HH:mm)
    private Status status;            // 예약 상태 (PENDING/CONFIRMED/COMPLETED/CANCELLED)

    public static GuidePendingReservationResponseDTO from(Reservation reservation) {
        String createdAt = reservation.getCreatedAt() != null
                ? reservation.getCreatedAt().toString()
                : null;

        Survey survey = reservation.getSurvey();
        LocalDateTime preferredDateTime = (survey != null) ? survey.getPreferredDate() : null;

        TimeUnit timeUnit = reservation.getTimeUnit();
        TimeType timeType = (timeUnit != null) ? timeUnit.getTimeType() : null;

        return GuidePendingReservationResponseDTO.builder()
                .reservationId(reservation.getId())
                .member(MemberInfo.from(reservation.getMember()))
                .createdAt(createdAt)
                .preferredDateOnly(DateTimeUtil.toDateString(preferredDateTime))
                .preferredDayOfWeek(DateTimeUtil.toDayOfWeekDescription(preferredDateTime))
                .preferredTimeRange(DateTimeUtil.toTimeRange(preferredDateTime, timeType))
                .status(reservation.getStatus())
                .build();
    }
}
