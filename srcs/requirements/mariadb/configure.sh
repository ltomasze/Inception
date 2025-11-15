#!/bin/bash

# Sprawdź, czy baza danych już istnieje
if [ -d "/var/lib/mysql/${MYSQL_DATABASE}" ]; then
  echo "Database already exists."
else
  # Uruchom serwer MariaDB w tle
  mysqld_safe --datadir='/var/lib/mysql' &

  # Poczekaj, aż serwer będzie gotowy na przyjmowanie połączeń
  until mysqladmin ping >/dev/null 2>&1; do
      echo -n "."
      sleep 1
  done

  # Utwórz bazę danych i użytkowników za pomocą poleceń SQL
  mysql -u root <<EOF
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
EOF

  # Zatrzymaj serwer działający w tle
  mysqladmin -u root -p${MYSQL_ROOT_PASSWORD} shutdown
fi

# Uruchom serwer na pierwszym planie (główny proces kontenera)
exec mysqld_safe --datadir='/var/lib/mysql'