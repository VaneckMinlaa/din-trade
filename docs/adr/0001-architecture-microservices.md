# Architecture en microservices par domaine

- Statut : accepté
- Date : décembre 2026

## Contexte

Les domaines (référentiels, origine, commandes, paiements) évoluent à des rythmes différents et les intégrations de paiement sont fragiles.

## Décision

Découper le système en microservices Spring Boot, un par domaine métier. Au lot 1, plusieurs services peuvent être déployés ensemble pour limiter la charge d'exploitation.

## Conséquences

Isolation des pannes et des évolutions ; coût d'exploitation plus élevé, compensé par l'automatisation (Docker, CI).
