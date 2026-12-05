# Une base de données par service

- Statut : accepté
- Date : décembre 2026

## Contexte

Le partage de tables entre services crée un couplage fort et des migrations risquées.

## Décision

Chaque service possède sa base PostgreSQL. Les références entre services se font par identifiant (UUID), sans clé étrangère inter-bases.

## Conséquences

Autonomie des services ; les jointures entre domaines passent par API ou par des projections alimentées par événements.
