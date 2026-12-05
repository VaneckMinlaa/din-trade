package com.dintrade.origin;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/** Règles d'origine, analyses, cumul. */
@SpringBootApplication(scanBasePackages = "com.dintrade")
public class OriginServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(OriginServiceApplication.class, args);
    }
}
