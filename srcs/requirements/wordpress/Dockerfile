FROM debian:12

# Instalujemy pakiety, w tym `mariadb-client` do testowania połączenia
RUN apt-get update && \
    apt-get install -y php8.2-fpm php-mysql wget mariadb-client && \
    rm -rf /var/lib/apt/lists/*

# Kopiujemy plik konfiguracyjny PHP-FPM
COPY ./www.conf /etc/php/8.2/fpm/pool.d/www.conf

# Pobieramy WordPress CLI
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

WORKDIR /var/www/html

RUN wp core download --allow-root
    
COPY ./configure.sh /usr/local/bin/configure.sh
RUN chmod +x /usr/local/bin/configure.sh

EXPOSE 9000

# Uruchamiamy nasz skrypt jako komendę startową
CMD ["/usr/local/bin/configure.sh"]