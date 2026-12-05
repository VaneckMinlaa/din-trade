# Keycloak pour l'identité

- Statut : accepté
- Date : décembre 2026

## Contexte

Il faut gérer l'authentification, les rôles et la double authentification sans développer ces fonctions.

## Décision

Utiliser Keycloak (OpenID Connect, code avec PKCE). La passerelle et chaque service valident les jetons JWT.

## Conséquences

Solution standard et libre ; un composant supplémentaire à exploiter.
