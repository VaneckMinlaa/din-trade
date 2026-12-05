package com.dintrade.common.security;

import static org.assertj.core.api.Assertions.assertThat;

import java.time.Instant;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.oauth2.jwt.Jwt;

class KeycloakRealmRoleConverterTest {

    private final KeycloakRealmRoleConverter converter = new KeycloakRealmRoleConverter();

    private static Jwt jwt(Map<String, Object> claims) {
        Jwt.Builder builder = Jwt.withTokenValue("t").header("alg", "none")
            .issuedAt(Instant.now()).expiresAt(Instant.now().plusSeconds(60)).subject("u");
        claims.forEach(builder::claim);
        return builder.build();
    }

    @Test
    void convertitLesRolesDuRealm() {
        Jwt token = jwt(Map.of("realm_access", Map.of("roles", List.of("GERANT", "COMPTABLE"))));
        assertThat(converter.convert(token))
            .extracting(GrantedAuthority::getAuthority)
            .containsExactlyInAnyOrder("ROLE_GERANT", "ROLE_COMPTABLE");
    }

    @Test
    void jetonSansRolesDonneAucuneAutorite() {
        assertThat(converter.convert(jwt(Map.of("scope", "openid")))).isEmpty();
    }
}
