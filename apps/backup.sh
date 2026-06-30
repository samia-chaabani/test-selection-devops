#!/bin/sh

# Variables
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/tmp/backup"
DB_NAME="odoo"
DB_USER="odoo"
CONTAINER_DB="apps-db-1"
CONTAINER_ODOO="apps-odoo-1"

# Créer dossier backup
mkdir -p $BACKUP_DIR

# Log début
echo "[$DATE] Debut du backup..." >> $BACKUP_DIR/backup.log

# 1. Backup PostgreSQL
docker exec $CONTAINER_DB pg_dump -U $DB_USER $DB_NAME > $BACKUP_DIR/db_$DATE.sql
echo "[$DATE] Base de donnees sauvegardee" >> $BACKUP_DIR/backup.log

# 2. Backup filestore
docker cp $CONTAINER_ODOO:/var/lib/odoo $BACKUP_DIR/filestore_$DATE
echo "[$DATE] Filestore sauvegarde" >> $BACKUP_DIR/backup.log

# 3. Archive finale
tar czf $BACKUP_DIR/backup_$DATE.tar.gz -C $BACKUP_DIR db_$DATE.sql filestore_$DATE
echo "[$DATE] Archive creee: backup_$DATE.tar.gz" >> $BACKUP_DIR/backup.log