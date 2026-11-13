#!/bin/bash
set -e

echo ">>> Subindo MariaDB temporariamente para aplicar init.sql..."
mariadbd --user=mysql --skip-networking=0 &
MYSQL_PID=$!

echo ">>> Aguardando MariaDB responder..."
until mysqladmin ping --silent 2>/dev/null; do
    sleep 1
done

echo ">>> Executando init.sql..."
mysql < /docker-entrypoint-initdb.d/init.sql
echo ">>> init.sql executado com sucesso."

mysqladmin shutdown
wait $MYSQL_PID 2>/dev/null || true

echo ">>> Subindo supervisord..."
exec /usr/bin/supervisord -n -c /etc/supervisor/supervisord.conf