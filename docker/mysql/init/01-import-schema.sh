#!/bin/sh
set -eu

echo "[mysql-init] importing base schema into ${MYSQL_DATABASE}"
mysql -uroot -p"${MYSQL_ROOT_PASSWORD}" "${MYSQL_DATABASE}" < /project-db/classroombookingdb.sql

echo "[mysql-init] applying incremental migration into ${MYSQL_DATABASE}"
mysql -uroot -p"${MYSQL_ROOT_PASSWORD}" "${MYSQL_DATABASE}" < /project-db/piano_room_booking_incremental_migration.sql

echo "[mysql-init] database initialization completed"
