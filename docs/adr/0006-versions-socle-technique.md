# Versions du socle technique

- Statut : accepté
- Date : décembre 2026

## Contexte

Le chapitre 30 du cahier des charges cite Spring Boot 3. Au démarrage du projet, Spring Boot 4 et Spring Cloud 2025.1 sont les versions maintenues, et Angular 22 est la version courante du client web.

## Décision

- Backend : Java 21, Spring Boot 4.0.x, Spring Cloud 2025.1.x (compatibles entre elles).
- Frontend : Angular 22, TypeScript 6.
- Construction reproductible : Maven Wrapper (`backend/mvnw`, Maven 3.9.11) et `package-lock.json` installé par `npm ci`.

## Conséquences

Le socle reste couvert par les correctifs de sécurité pendant les trois lots. Le chapitre 30 du cahier des charges est à mettre à jour (Spring Boot 4 au lieu de 3). Les noms de starters de Spring Boot 4 diffèrent de ceux de la version 3 (`spring-boot-starter-webmvc`, `spring-boot-starter-flyway`, etc.) : la documentation en ligne de la version 3 ne s'applique pas toujours telle quelle.
