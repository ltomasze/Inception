#!/bin/sh
set -e

# load MYSQL_ROOT_PASSWORD from file if provided and not already set
if [ -n "$MYSQL_ROOT_PASSWORD_FILE" ] && [ -f "$MYSQL_ROOT_PASSWORD_FILE" ] && [ -z "${MYSQL_ROOT_PASSWORD:-}" ]; then
  export MYSQL_ROOT_PASSWORD="$(cat "$MYSQL_ROOT_PASSWORD_FILE")"
  unset MYSQL_ROOT_PASSWORD_FILE
fi

# load MYSQL_PASSWORD from file if provided and not already set
if [ -n "$MYSQL_PASSWORD_FILE" ] && [ -f "$MYSQL_PASSWORD_FILE" ] && [ -z "${MYSQL_PASSWORD:-}" ]; then
  export MYSQL_PASSWORD="$(cat "$MYSQL_PASSWORD_FILE")"
  unset MYSQL_PASSWORD_FILE
fi

# allow WP-specific override file (if set and MYSQL_PASSWORD not already set)
if [ -n "$WP_USER_PASSWORD_FILE" ] && [ -f "$WP_USER_PASSWORD_FILE" ] && [ -z "${MYSQL_PASSWORD:-}" ]; then
  export MYSQL_PASSWORD="$(cat "$WP_USER_PASSWORD_FILE")"
  unset WP_USER_PASSWORD_FILE
fi

# delegate to original image entrypoint
exec docker-entrypoint.sh "$@"