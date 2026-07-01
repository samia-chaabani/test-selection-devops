\# Runbook de Restauration — Odoo



\## Scénario : Perte totale des données



\### Étape 1 — Arrêter la stack

```bash

docker compose down -v

```



\### Étape 2 — Redémarrer la base de données

```bash

docker compose up -d db

```



\### Étape 3 — Restaurer la base de données

```bash

docker exec apps-db-1 psql -U odoo -c "CREATE DATABASE odoo;"

docker exec -i apps-db-1 psql -U odoo odoo < backup\_test.sql

```



\### Étape 4 — Restaurer le filestore

```bash

docker cp backup\_filestore apps-odoo-1:/var/lib/odoo

```



\### Étape 5 — Démarrer la stack complète

```bash

docker compose up -d

```



\### Étape 6 — Vérification

\- Ouvrir http://localhost:8069

\- Login : admin / admin

\- Vérifier que le module Ventes est présent ✅

