#!/bin/bash
set -e

echo "Aguardando banco de dados ficar pronto..."
until pg_isready -h db -U workout -d workout; do
  echo "Aguardando PostgreSQL..."
  sleep 2
done

echo "Banco de dados está pronto!"

echo "Executando migrations..."
export PYTHONPATH=/app
python -m alembic upgrade head || {
  echo "Migrations falharam, tentando criar tabelas via SQL..."
  PGPASSWORD=workout psql -h db -U workout -d workout -f /app/init_db.sql || echo "SQL também falhou, continuando..."
}

echo "Iniciando aplicação..."
exec "$@"

