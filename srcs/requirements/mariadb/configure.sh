#!/bin/bash

if [ -d "/var/lib/mysql/${MYSQL_DATABASE}" ]; then
  echo "Database already exists."
else
  # Run the MariaDB server in the background
  mysqld_safe --datadir='/var/lib/mysql' &

  # Wait until the server is ready to accept connections
  until mysqladmin ping >/dev/null 2>&1; do
      echo -n "."
      sleep 1
  done

  # Create the database and users using SQL commands
  mysql -u root <<EOF
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
EOF

  # Stop the server running in the background
  mysqladmin -u root -p${MYSQL_ROOT_PASSWORD} shutdown
fi

# Run the server in the foreground (main container process)
exec mysqld_safe --datadir='/var/lib/mysql'