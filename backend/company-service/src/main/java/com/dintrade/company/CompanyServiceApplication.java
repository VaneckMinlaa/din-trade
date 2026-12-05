package com.dintrade.company;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/** Entreprises, utilisateurs, rôles, vérification (KYB). */
@SpringBootApplication(scanBasePackages = "com.dintrade")
public class CompanyServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(CompanyServiceApplication.class, args);
    }
}
