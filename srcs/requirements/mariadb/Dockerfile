#FROM debian:bookworm-slim
#RUN apt-get update && apt-get install -y ca-certificates && rm -rf /var/lib/apt/lists/*
#CMD ["sleep", "infinity"]

FROM mariadb:10.11

# copy wrapper that loads secrets-from-files into env vars and delegates to upstream entrypoint
COPY docker-entrypoint-wrapper.sh /usr/local/bin/docker-entrypoint-wrapper.sh
RUN chmod +x /usr/local/bin/docker-entrypoint-wrapper.sh

ENTRYPOINT ["docker-entrypoint-wrapper.sh"]
CMD ["mysqld"]