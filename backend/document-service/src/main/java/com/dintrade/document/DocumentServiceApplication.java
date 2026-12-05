package com.dintrade.document;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/** Documents PDF, dossiers de certificat, archivage. */
@SpringBootApplication(scanBasePackages = "com.dintrade")
public class DocumentServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(DocumentServiceApplication.class, args);
    }
}
