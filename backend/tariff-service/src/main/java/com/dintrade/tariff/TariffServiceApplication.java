package com.dintrade.tariff;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/** Pays, codes SH, lignes tarifaires, simulation. */
@SpringBootApplication(scanBasePackages = "com.dintrade")
public class TariffServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(TariffServiceApplication.class, args);
    }
}
