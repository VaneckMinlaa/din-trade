#!/bin/sh
# Une base par microservice (chapitre 23 du cahier des charges), plus celle de Keycloak.
# Exécuté une seule fois, au premier démarrage du conteneur (volume vide).
set -eu

for db in din_company din_catalog din_tariff din_origin din_order din_document \
          din_payment din_fx din_notification keycloak; do
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
    -c "CREATE DATABASE $db OWNER \"$POSTGRES_USER\";"
done
