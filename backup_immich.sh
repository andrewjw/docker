#!/bin/bash

set -e

source /volume1/homes/andrew/docker/secrets/immich

docker exec immich_postgres pg_dump -U $DB_USERNAME $DB_DATABASE_NAME > /volume1/backups/immich_backup.sql

gzip -f /volume1/backups/immich_backup.sql

chmod a+r /volume1/backups/immich_backup.sql.gz
