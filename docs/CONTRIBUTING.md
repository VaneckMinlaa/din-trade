# Contribuer à DiN Trade

## Branches

| Branche | Rôle |
|---|---|
| `main` | Code en production, protégé |
| `develop` | Intégration des fonctionnalités terminées |
| `feature/<id>-<sujet>` | Nouvelle fonctionnalité, par exemple `feature/EF-ORI-02-valeur-ajoutee` |
| `fix/<sujet>` | Correction |

Toute modification passe par une demande de fusion (pull request) relue par l'autre membre de l'équipe, avec une intégration continue au vert.

## Messages de commit

Format [Conventional Commits](https://www.conventionalcommits.org/fr/) :

```
feat(origin): calcul de la valeur ajoutée avec cumul (EF-ORI-02, RG-03)
fix(payment): ignorer les notifications en double (RG-15)
docs: mise à jour du cahier des charges
```

Types : `feat`, `fix`, `docs`, `refactor`, `test`, `build`, `ci`, `chore`.

## Définition de « terminé »

- Exigence (EF-xxx) et règles (RG-xx) référencées dans la demande de fusion.
- Tests unitaires des règles de gestion.
- Migration Flyway si le schéma change.
- Documentation mise à jour si l'API change.
