package coffeandcommit.crema;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.TestPropertySource;

/**
 * 컨텍스트 기동 확인 테스트.
 *
 * spring.sql.init.mode 를 never 로 덮어쓴 이유:
 *   local 프로필은 기동 시 init.sql 을 실행하는데, 그 스크립트 첫머리가
 *   전 테이블 TRUNCATE 다. 테스트 설정이 따로 없어 이 테스트가 로컬 개발
 *   DB 를 통째로 비워버린다. 컨텍스트가 뜨는지만 보면 되므로 초기화는 끈다.
 */
@SpringBootTest
@TestPropertySource(properties = "spring.sql.init.mode=never")
class CremaApplicationTests {

    @Test
    void contextLoads() {
    }

}
