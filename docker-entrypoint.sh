#!/bin/bash
set -euo pipefail

db_name="${POSTGRES_DB:-pollai}"
db_user="${POSTGRES_USER:-pollai}"
db_password="${POSTGRES_PASSWORD:-${SPRING_DATASOURCE_PASSWORD:-pollai}}"

service postgresql start
runuser -u postgres -- psql -v ON_ERROR_STOP=1 \
  -v db_name="$db_name" -v db_user="$db_user" -v db_password="$db_password" <<SQL
SELECT format('CREATE ROLE %I LOGIN PASSWORD %L', :'db_user', :'db_password')
WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = :'db_user') \gexec
SELECT format('CREATE DATABASE %I OWNER %I', :'db_name', :'db_user')
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = :'db_name') \gexec
SQL

export SPRING_DATASOURCE_USERNAME="$db_user"
export SPRING_DATASOURCE_PASSWORD="$db_password"
export SPRING_DATASOURCE_URL="${SPRING_DATASOURCE_URL:-jdbc:postgresql://127.0.0.1:5432/${db_name}}"

export EUREKA_CLIENT_SERVICEURL_DEFAULTZONE="${EUREKA_CLIENT_SERVICEURL_DEFAULTZONE:-http://127.0.0.1:8761/eureka}"
export EUREKA_SERVER_URL="${EUREKA_SERVER_URL:-http://127.0.0.1:8761/eureka}"
export EUREKA_INSTANCE_HOST="${EUREKA_INSTANCE_HOST:-127.0.0.1}"
export WEBAPP_PORT="${PORT:-8080}"

java -jar /app/eureka.jar &
eureka_pid=$!
for _ in $(seq 1 90); do
  if curl --silent --fail http://127.0.0.1:8761/ >/dev/null; then break; fi
  sleep 1
done

/opt/uova-venv/bin/python /app/uova/flask_app.py &
uova_pid=$!
java -jar /app/webapp.war &
webapp_pid=$!

cleanup() {
  kill "$webapp_pid" "$uova_pid" "$eureka_pid" 2>/dev/null || true
  wait 2>/dev/null || true
}
trap cleanup TERM INT
wait -n "$webapp_pid" "$uova_pid" "$eureka_pid"
status=$?
cleanup
exit "$status"
