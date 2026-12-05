# Architecture de DiN Trade

L'architecture détaillée est décrite dans la partie III du [cahier des charges](../cahier-des-charges/). Ce document en résume les points utiles au quotidien.

## Vue d'ensemble

- Microservices Spring Boot 4.x (Java 21), un service par domaine métier.
- Point d'entrée unique : `api-gateway` (Spring Cloud Gateway), qui vérifie les jetons JWT émis par Keycloak.
- Une base PostgreSQL par service ; aucun service ne lit les tables d'un autre.
- Communication synchrone en REST pour les lectures, asynchrone par événements Kafka pour l'enchaînement des étapes (patron outbox).
- Client web Angular 22, conçu pour fonctionner avec une connexion faible (PWA).

![Diagramme de composants](diagrams/cmp_01_composants.png)

## Services du lot 1

| Service | Port | Responsabilité | Données |
|---|---|---|---|
| `api-gateway` | 8080 | Routage, sécurité, CORS | - |
| `company-service` | 8081 | Entreprises, utilisateurs, rôles, vérification (KYB) | PostgreSQL `din_company` |
| `catalog-service` | 8082 | Produits, nomenclatures, matières, fournisseurs | PostgreSQL `din_catalog` |
| `tariff-service` | 8083 | Pays, codes SH, lignes tarifaires, simulation | PostgreSQL `din_tariff` |
| `origin-service` | 8084 | Règles d'origine, analyses, cumul | PostgreSQL `din_origin` |
| `order-service` | 8085 | Clients, devis, proformas, commandes, factures | PostgreSQL `din_order` |
| `document-service` | 8086 | Documents PDF, dossiers de certificat, archivage | PostgreSQL `din_document` |
| `payment-service` | 8087 | Paiements PAPSS et Mobile Money, rapprochement | PostgreSQL `din_payment` |
| `fx-service` | 8088 | Taux de change et conversions | PostgreSQL `din_fx` |
| `notification-service` | 8089 | Notifications e-mail, SMS, WhatsApp | PostgreSQL `din_notification` |

Les services `logistics`, `accounting` et `marketplace` seront ajoutés aux lots 2 et 3.

## Organisation d'un service

```
src/main/java/com/dintrade/<service>/
├── api/              Contrôleurs REST et DTO
├── application/      Cas d'utilisation, orchestration, transactions
├── domain/           Modèle métier et règles de gestion (sans dépendance technique)
└── infrastructure/   Persistance, Kafka, clients HTTP, connecteurs externes
```

## Conventions

- API REST versionnées : `/api/v1/...`, erreurs au format Problem Details (RFC 9457).
- Montants : `NUMERIC(19,4)` en base, classe `Money` en Java, jamais de `double`.
- Migrations de schéma : Flyway (`src/main/resources/db/migration`).
- Événements : enveloppe `DomainEvent` (module `common`), topics `<domaine>.events`.
- Règles de gestion référencées dans le code par leur identifiant (`RG-03`, etc.).

## Diagrammes UML

Tous les diagrammes du cahier des charges sont dans [`diagrams/`](diagrams/).
