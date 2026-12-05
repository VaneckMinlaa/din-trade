package com.dintrade.notification;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/** Notifications e-mail, SMS, WhatsApp. */
@SpringBootApplication(scanBasePackages = "com.dintrade")
public class NotificationServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(NotificationServiceApplication.class, args);
    }
}
