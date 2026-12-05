# Infrastructure locale

```bash
cp ../.env.example ../.env
docker compose --env-file ../.env up -d
```

| Service | URL | Identifiants (développement) |
|---|---|---|
| Keycloak | http://localhost:8180 | admin / voir `.env` |
| MinIO | http://localhost:9001 | voir `.env` |
| Mailpit | http://localhost:8025 | aucun |

Le realm `din-trade` est importé au premier démarrage, avec le client `din-web` et un utilisateur de test `demo.export` (mot de passe `demo`).
Ces identifiants ne doivent jamais être utilisés en dehors du poste de développement.

Le dossier `k8s/` accueillera les manifestes Kubernetes (k3s) au lot 1.
