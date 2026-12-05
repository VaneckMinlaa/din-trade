# DiN Trade

Plateforme de gestion intégrée (ERP) pour les PME africaines qui exportent dans la Zone de libre-échange continentale africaine (ZLECAf) : classification douanière, simulation des droits, vérification des règles d'origine, préparation du certificat d'origine, ventes multidevises et encaissement en monnaies locales.

Projet porté par **Vaneck Minla'a Dongmo Mintidem** et **Nguedia Esther Lucrece**.

## Structure du dépôt

```
din-trade/
├── backend/            Microservices Spring Boot (Maven multi-modules)
│   ├── common/         Bibliothèque partagée (Money, sécurité, événements)
│   ├── api-gateway/    Point d'entrée unique (Spring Cloud Gateway)
│   └── *-service/      Un service par domaine métier
├── frontend/           Application web Angular (PWA)
├── infra/              Docker Compose, PostgreSQL, Keycloak
├── docs/               Cahier des charges, architecture, ADR, diagrammes UML
└── .github/workflows/  Intégration continue
```

## Prérequis

| Outil | Version |
|---|---|
| Java (JDK, pas seulement JRE) | 21 |
| Maven | inutile : le wrapper `./mvnw` télécharge Maven 3.9.11 |
| Node.js | 22.12 ou plus |
| Docker Desktop | récent, avec Docker Compose |
| Git | récent |

## Démarrage rapide

```bash
# 1. Infrastructure locale (PostgreSQL, Kafka, Redis, Keycloak, MinIO, Mailpit)
cp .env.example .env
docker compose -f infra/docker-compose.yml --env-file .env up -d

# 2. Backend
cd backend
./mvnw clean install                        # Windows : mvnw.cmd clean install
./mvnw -pl origin-service spring-boot:run   # exemple : lancer un service

# 3. Frontend
cd frontend
npm ci
npm start                                   # http://localhost:4200
```

Si un port est déjà pris sur le poste (par exemple un PostgreSQL installé localement sur 5432),
changer `POSTGRES_PORT` dans `.env` et lancer les services avec `DB_PORT` à la même valeur.
Le port HTTP d'un service se change avec `SERVER_PORT`.

## Services et ports

| Composant | Port | Rôle |
|---|---|---|
| frontend | 4200 | Application web |
| api-gateway | 8080 | Point d'entrée de l'API |
| company-service | 8081 | Entreprises, utilisateurs, rôles, vérification (KYB) |
| catalog-service | 8082 | Produits, nomenclatures, matières, fournisseurs |
| tariff-service | 8083 | Pays, codes SH, lignes tarifaires, simulation |
| origin-service | 8084 | Règles d'origine, analyses, cumul |
| order-service | 8085 | Clients, devis, proformas, commandes, factures |
| document-service | 8086 | Documents PDF, dossiers de certificat, archivage |
| payment-service | 8087 | Paiements PAPSS et Mobile Money, rapprochement |
| fx-service | 8088 | Taux de change et conversions |
| notification-service | 8089 | Notifications e-mail, SMS, WhatsApp |
| Keycloak | 8180 | Identité (realm `din-trade`) |
| PostgreSQL | 5432 | Une base par service |
| Kafka | 9092 | Bus d'événements |
| Redis | 6379 | Cache |
| MinIO | 9000 / 9001 | Stockage des documents |
| Mailpit | 8025 | Courriels de test |

## Documentation

- [Cahier des charges, analyse et conception](docs/cahier-des-charges/)
- [Architecture](docs/architecture/README.md)
- [Décisions d'architecture (ADR)](docs/adr/)
- [Contribuer](docs/CONTRIBUTING.md)

## Feuille de route

| Lot | Contenu | Période |
|---|---|---|
| 1 | Socle et conformité (MVP) : Côte d'Ivoire, Ghana, Kenya | Janvier à avril 2027 |
| 2 | Exploitation commerciale : paiements réels, comptabilité, logistique, 5 pays de plus | Mai à octobre 2027 |
| 3 | Écosystème : place de marché, financement, API ouvertes, extension continentale | Novembre 2027 à avril 2028 |
