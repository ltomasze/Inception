FROM debian:12

RUN apt-get update && apt-get install -y mariadb-server && rm -rf /var/lib/apt/lists/*
# -y (assume yes to all prompts)
COPY ./configure.sh /usr/local/bin/configure.sh
RUN chmod +x /usr/local/bin/configure.sh
EXPOSE 3306

CMD ["/usr/local/bin/configure.sh"]