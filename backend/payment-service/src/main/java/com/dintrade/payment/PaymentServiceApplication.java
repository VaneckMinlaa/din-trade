package com.dintrade.payment;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/** Paiements PAPSS et Mobile Money, rapprochement. */
@SpringBootApplication(scanBasePackages = "com.dintrade")
public class PaymentServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(PaymentServiceApplication.class, args);
    }
}
