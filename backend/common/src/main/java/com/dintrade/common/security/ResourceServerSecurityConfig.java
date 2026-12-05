package com.dintrade.common.security;

import java.util.ArrayList;
import java.util.List;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.oauth2.server.resource.authentication.JwtAuthenticationConverter;
import org.springframework.security.web.SecurityFilterChain;

/**
 * Configuration commune des microservices : API sans état, protégée par des jetons JWT
 * émis par Keycloak. Les sondes de santé et les métriques restent accessibles
 * (elles ne sont pas routées par la passerelle).
 * <p>
 * Un service peut ouvrir d'autres chemins avec la propriété {@code din.security.public-paths}
 * (par exemple les notifications signées des prestataires de paiement, RG-14). Un chemin
 * ouvert doit alors être protégé autrement, par exemple par la vérification d'une signature.
 */
@Configuration
public class ResourceServerSecurityConfig {

    private static final String[] ALWAYS_PUBLIC = {
        "/actuator/health/**", "/actuator/info", "/actuator/prometheus"
    };

    @Bean
    SecurityFilterChain resourceServerFilterChain(
            HttpSecurity http,
            @Value("${din.security.public-paths:}") List<String> extraPublicPaths) throws Exception {
        List<String> publicPaths = new ArrayList<>(List.of(ALWAYS_PUBLIC));
        extraPublicPaths.stream().filter(p -> !p.isBlank()).forEach(publicPaths::add);

        http
            .csrf(csrf -> csrf.disable())
            .sessionManagement(s -> s.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            .authorizeHttpRequests(auth -> auth
                .requestMatchers(publicPaths.toArray(String[]::new)).permitAll()
                .anyRequest().authenticated())
            .oauth2ResourceServer(oauth2 -> oauth2.jwt(jwt ->
                jwt.jwtAuthenticationConverter(keycloakJwtAuthenticationConverter())));
        return http.build();
    }

    /** Les rôles du realm Keycloak deviennent des autorités {@code ROLE_<ROLE>} (matrice des droits, chapitre 26). */
    @Bean
    JwtAuthenticationConverter keycloakJwtAuthenticationConverter() {
        JwtAuthenticationConverter converter = new JwtAuthenticationConverter();
        converter.setJwtGrantedAuthoritiesConverter(new KeycloakRealmRoleConverter());
        return converter;
    }
}
