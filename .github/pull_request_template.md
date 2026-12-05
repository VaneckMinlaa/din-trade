## Objet

Closes #

<!-- Ce que fait la PR, en deux ou trois phrases. -->

## Exigences couvertes

<!-- Exemple : EF-ORI-02, RG-03 -->

## Comment vérifier

<!-- Commandes, requêtes ou écrans permettant à l'autre membre de vérifier. -->

## Définition de « terminé »

- [ ] Exigences (EF-xxx) et règles (RG-xx) citées ci-dessus et dans le code
- [ ] Tests unitaires des règles de gestion
- [ ] Test d'intégration si la persistance ou les événements changent
- [ ] Migration Flyway si le schéma change (jamais de modification d'une migration déjà fusionnée)
- [ ] Contrôle par entreprise (`company_id`) sur toute nouvelle donnée métier (RG-19)
- [ ] Documentation OpenAPI ou ADR à jour si l'API ou l'architecture change
- [ ] CI au vert
