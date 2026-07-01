\# Journal IA — Test Sélection DevOps



\## Prompt 1 — Structure docker-compose.yml

\*\*Prompt utilisé :\*\* "Comment écrire un docker-compose.yml avec Odoo, PostgreSQL et Nginx ?"



\*\*Ce que l'IA a généré :\*\* Structure complète avec services, volumes et networks.



\*\*Ce que j'ai modifié :\*\* Ajout des variables d'environnement depuis .env et configuration des volumes nommés.



\*\*Ce que j'ai appris :\*\* L'importance d'isoler PostgreSQL dans un réseau privé.



\## Prompt 2 — Script de backup

\*\*Prompt utilisé :\*\* "Comment faire un backup PostgreSQL sans arrêter les conteneurs ?"



\*\*Ce que l'IA a généré :\*\* Commande pg\_dump avec docker exec.



\*\*Ce que j'ai modifié :\*\* Ajout du timestamp et archivage tar.gz.



\*\*Ce que j'ai appris :\*\* pg\_dump permet de sauvegarder sans downtime.



\## Prompt 3 — Restauration après crash

\*\*Prompt utilisé :\*\* "Comment restaurer une base PostgreSQL dans Docker ?"



\*\*Ce que l'IA a généré :\*\* Commandes psql pour restore.



\*\*Ce que j'ai modifié :\*\* Adapté pour notre environnement Docker Compose.



\*\*Ce que j'ai appris :\*\* L'importance de tester la restauration avant un vrai incident.



\## Ce que j'ai appris aujourd'hui

La conteneurisation avec Docker permet de déployer des applications complexes

de façon reproductible et de simuler des scénarios de crash/restauration

en environnement local.

