FROM debian:12

RUN apt-get update && \
    apt-get install -y php8.2-fpm php-mysql wget && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

EXPOSE 9000

CMD ["php-fpm8.2", "-F"]