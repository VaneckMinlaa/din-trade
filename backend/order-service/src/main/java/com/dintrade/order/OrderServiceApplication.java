package com.dintrade.order;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/** Clients, devis, proformas, commandes, factures. */
@SpringBootApplication(scanBasePackages = "com.dintrade")
public class OrderServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(OrderServiceApplication.class, args);
    }
}
