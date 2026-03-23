package coffeandcommit.crema.global.common.util;

import coffeandcommit.crema.domain.guide.enums.DayType;
import coffeandcommit.crema.domain.guide.enums.TimeType;

import java.time.DayOfWeek;
import java.time.LocalDateTime;

/**
 * 날짜/시간 관련 공통 유틸리티 메서드
 */
public class DateTimeUtil {

    private DateTimeUtil() {}

    /**
     * DayOfWeek → DayType 변환
     */
    public static DayType toDayType(DayOfWeek dayOfWeek) {
        return switch (dayOfWeek) {
            case MONDAY -> DayType.MONDAY;
            case TUESDAY -> DayType.TUESDAY;
            case WEDNESDAY -> DayType.WEDNESDAY;
            case THURSDAY -> DayType.THURSDAY;
            case FRIDAY -> DayType.FRIDAY;
            case SATURDAY -> DayType.SATURDAY;
            case SUNDAY -> DayType.SUNDAY;
        };
    }

    /**
     * LocalDateTime에서 날짜 문자열만 추출 (yyyy-MM-dd)
     */
    public static String toDateString(LocalDateTime dateTime) {
        if (dateTime == null) return null;
        return dateTime.toLocalDate().toString();
    }

    /**
     * LocalDateTime에서 요일 설명 추출 (월, 화, 수 ...)
     */
    public static String toDayOfWeekDescription(LocalDateTime dateTime) {
        if (dateTime == null) return null;
        return toDayType(dateTime.getDayOfWeek()).getDescription();
    }

    /**
     * 시작 시간과 TimeType으로 시간 범위 문자열 생성 (HH:mm~HH:mm)
     */
    public static String toTimeRange(LocalDateTime startTime, TimeType timeType) {
        if (startTime == null || timeType == null) return null;
        LocalDateTime endTime = startTime.plusMinutes(timeType.getMinutes());
        return startTime.toLocalTime() + "~" + endTime.toLocalTime();
    }
}
