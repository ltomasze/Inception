FROM debian:12

# Install packages, including `mariadb-client` to test the connection
RUN apt-get update && \
    apt-get install -y php8.2-fpm php-mysql wget mariadb-client && \
    rm -rf /var/lib/apt/lists/*

# Copy the PHP-FPM configuration file
COPY ./www.conf /etc/php/8.2/fpm/pool.d/www.conf

# Download WordPress CLI
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

WORKDIR /var/www/html

RUN wp core download --allow-root
    
COPY ./configure.sh /usr/local/bin/configure.sh
RUN chmod +x /usr/local/bin/configure.sh

EXPOSE 9000

# Run our script as the startup command
CMD ["/usr/local/bin/configure.sh"]