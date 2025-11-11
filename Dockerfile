FROM python:3.11-slim

WORKDIR /app

# Instalar dependências do sistema
RUN apt-get update && apt-get install -y \
    gcc \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# Copiar requirements e instalar dependências Python
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar código da aplicação
COPY . .

# Copiar e tornar executável o script de entrypoint
COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

# Expor porta da aplicação
EXPOSE 8000

# Usar entrypoint para executar migrations antes de iniciar
ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["uvicorn", "workout_api.main:app", "--host", "0.0.0.0", "--port", "8000"]

