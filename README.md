\# Test Sélection DevOps — RIF SAS



\## Prérequis

\- Docker v24+

\- Docker Compose v2+

\- Git v2+

\- 4 Go RAM minimum



\## Démarrage rapide



```bash

git clone <votre-repo>

cd test-selection-devops/apps

cp .env.example .env

\# Remplir les valeurs dans .env

docker compose up -d

```



\## Accès

\- Odoo : http://localhost:8069

\- Via Nginx : http://erp.local



\## Sauvegarde

```bash

docker exec apps-db-1 pg\_dump -U odoo odoo > backup.sql

docker cp apps-odoo-1:/var/lib/odoo backup\_filestore

```



\## Restauration

Voir docs/restauration.md

