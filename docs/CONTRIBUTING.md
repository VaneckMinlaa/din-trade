# Contribuer à DiN Trade

## Organisation du travail

Le travail avance **module par module, à deux** : un module correspond à un jalon GitHub (milestone) de deux semaines. Les issues d'un module sont réparties entre les deux membres ; le module se termine par une issue « Revue et démonstration » commune, avant de passer au suivant.

Ordre retenu : d'abord tout le backend (modules M0 à M9), ensuite le frontend, puis le déploiement.

| Module | Contenu | Période |
|---|---|---|
| M0 | Socle backend : cloisonnement, tests d'intégration, outbox | 20 déc. 2026 au 2 janv. 2027 |
| M1 | Entreprises et utilisateurs (`company-service`) | 3 au 16 janv. |
| M2 | Référentiels : pays, SH, tarifs, change (`tariff-service`, `fx-service`) | 17 au 30 janv. |
| M3 | Catalogue et nomenclatures (`catalog-service`) | 31 janv. au 13 févr. |
| M4 | Règles d'origine (`origin-service`) | 14 au 27 févr. |
| M5 | Simulation tarifaire et clients | 28 févr. au 13 mars |
| M6 | Commandes, proformas et factures (`order-service`) | 14 au 27 mars |
| M7 | Documents et certificat d'origine (`document-service`) | 28 mars au 10 avr. |
| M8 | Paiements (`payment-service`) | 11 au 24 avr. |
| M9 | Notifications, audit et intégration de bout en bout | 25 avr. au 8 mai |

Chaque issue indique sa date de début et son échéance ; l'échéance du module est celle du jalon.

## Branches

| Branche | Rôle |
|---|---|
| `main` | Code livrable, protégé : on y fusionne `develop` par une PR à la fin d'un module |
| `develop` | Branche par défaut, intégration des fonctionnalités terminées, protégée |
| `feature/<n°issue>-<sujet>` | Nouvelle fonctionnalité, par exemple `feature/12-valeur-ajoutee` |
| `fix/<n°issue>-<sujet>` | Correction |

Règles appliquées par GitHub sur `main` et `develop` :

- aucune poussée directe : tout passe par une demande de fusion (pull request) ;
- une approbation de l'autre membre est obligatoire, et les discussions doivent être résolues ;
- les vérifications `backend` et `frontend` de l'intégration continue doivent être au vert ;
- vers `develop` : fusion par **squash** (un commit par PR) ; vers `main` : **merge commit** ;
- la branche est supprimée automatiquement après la fusion.

## Cycle d'une issue

```bash
git switch develop && git pull
git switch -c feature/12-valeur-ajoutee
# ... développement, commits ...
git push -u origin feature/12-valeur-ajoutee
gh pr create --base develop --fill     # le modèle de PR s'affiche ; écrire « Closes #12 »
```

L'autre membre relit, commente puis approuve ; l'auteur fusionne (squash) une fois la CI au vert.

## Messages de commit

Format [Conventional Commits](https://www.conventionalcommits.org/fr/) :

```
feat(origin): calcul de la valeur ajoutée avec cumul (EF-ORI-02, RG-03)
fix(payment): ignorer les notifications en double (RG-15)
docs: mise à jour du cahier des charges
```

Types : `feat`, `fix`, `docs`, `refactor`, `test`, `build`, `ci`, `chore`. Le titre de la PR suit le même format : il devient le message du commit lors du squash.

## Définition de « terminé »

- Exigence (EF-xxx) et règles (RG-xx) référencées dans la demande de fusion.
- Tests unitaires des règles de gestion.
- Migration Flyway si le schéma change (une migration déjà fusionnée n'est jamais modifiée).
- Contrôle par entreprise sur toute nouvelle donnée métier (RG-19).
- Documentation mise à jour si l'API change.
