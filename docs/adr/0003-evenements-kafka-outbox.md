# Événements Kafka et patron outbox

- Statut : accepté
- Date : décembre 2026

## Contexte

Les étapes d'une commande (confirmation, documents, paiement, comptabilité) doivent s'enchaîner de façon fiable.

## Décision

Publier des événements métier sur Kafka. Chaque événement est d'abord écrit dans une table `outbox_event` dans la même transaction que la donnée, puis publié par un processus séparé.

## Conséquences

Aucun événement perdu ; consommateurs obligatoirement idempotents.
