#!/bin/bash

# Czekaj, aż baza danych będzie gotowa
until mysql -h mariadb -u ${MYSQL_USER} -p${MYSQL_PASSWORD} -e "SELECT 1;" >/dev/null 2>&1; do
    echo "Waiting for database connection..."
    sleep 1
done

# Jeśli plik konfiguracyjny nie istnieje, stwórz go
if [ ! -f "/var/www/html/wp-config.php" ]; then
    echo "Configuring WordPress: Creating wp-config.php..."
    wp config create --dbname=${MYSQL_DATABASE} \
                     --dbuser=${MYSQL_USER} \
                     --dbpass=${MYSQL_PASSWORD} \
                     --dbhost=mariadb \
                     --allow-root
fi

# Jeśli WordPress nie jest zainstalowany (sprawdzając opcję w bazie), zainstaluj go
if ! wp core is-installed --allow-root; then
    echo "Configuring WordPress: Installing..."
    wp core install --url=${DOMAIN_NAME} \
                    --title="Inception" \
                    --admin_user=${WP_ADMIN_USER} \
                    --admin_password=${WP_ADMIN_PASSWORD} \
                    --admin_email=${WP_ADMIN_EMAIL} \
                    --allow-root

    echo "Configuring WordPress: Creating user..."
    wp user create ${WP_USER} ${WP_USER_EMAIL} --role=author --user_pass=${WP_USER_PASSWORD} --allow-root
else
    echo "WordPress is already installed."
fi

# Uruchom PHP-FPM na pierwszym planie
echo "Starting PHP-FPM..."
exec php-fpm8.2 -F