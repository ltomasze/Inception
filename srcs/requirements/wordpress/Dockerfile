FROM debian:12

RUN apt-get update && \
    apt-get install -y php8.2-fpm php-mysql wget && \
    rm -rf /var/lib/apt/lists/*

COPY ./www.conf /etc/php/8.2/fpm/pool.d/www.conf

WORKDIR /var/www/html

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

RUN wp core download --allow-root

EXPOSE 9000

CMD ["php-fpm8.2", "-F"]