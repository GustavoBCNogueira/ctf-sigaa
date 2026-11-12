#!/bin/bash
set -e

if [ ! -d /var/lib/mysql/mysql ]; then
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql
    mariadbd --user=mysql --skip-networking=0 &
    MYSQL_PID=$!
    sleep 5
    mysql < /docker-entrypoint-initdb.d/init.sql
    mysqladmin shutdown
    wait $MYSQL_PID 2>/dev/null || true
fi

exec /usr/bin/supervisord -n -c /etc/supervisor/supervisord.conf