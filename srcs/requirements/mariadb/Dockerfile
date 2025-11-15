FROM debian:12

RUN apt-get update && apt-get install -y mariadb-server && rm -rf /var/lib/apt/lists/*
# -y (assume yes to all prompts)

EXPOSE 3306

CMD ["mysqld"]