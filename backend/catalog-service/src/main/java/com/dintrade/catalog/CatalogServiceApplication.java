package com.dintrade.catalog;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/** Produits, nomenclatures, matières, fournisseurs. */
@SpringBootApplication(scanBasePackages = "com.dintrade")
public class CatalogServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(CatalogServiceApplication.class, args);
    }
}
