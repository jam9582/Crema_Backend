package coffeandcommit.crema.global.auth.annotation;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * 컨트롤러 메서드 파라미터에 사용하여 인증된 사용자의 memberId를 자동 주입합니다.
 * 인증되지 않은 경우 BaseException(UNAUTHORIZED)을 던집니다.
 */
@Target(ElementType.PARAMETER)
@Retention(RetentionPolicy.RUNTIME)
public @interface LoginMemberId {
}
