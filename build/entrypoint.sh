#!/bin/bash
set -e

# inicializa o banco na primeira execução
if [ ! -d /var/lib/mysql/mysql ]; then
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql
    service mariadb start
    sleep 3
    mysql < /docker-entrypoint-initdb.d/init.sql
    mysqladmin shutdown
fi

# sobe todos os serviços via supervisord (substitui o systemd, que não
# funciona em container não privilegiado)
exec /usr/bin/supervisord -n -c /etc/supervisor/conf.d/supervisord.conf