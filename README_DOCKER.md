# WorkoutAPI - Executando no Docker

## ✅ Solução Implementada

A aplicação agora roda completamente dentro do Docker, resolvendo todos os problemas de compatibilidade do Windows com asyncpg.

## 🚀 Como Executar

### Opção 1: Usando o script PowerShell (Recomendado)

```powershell
# Iniciar aplicação em modo daemon (background)
.\make.ps1 run-docker

# Ver logs
.\make.ps1 logs

# Parar aplicação
.\make.ps1 stop
```

### Opção 2: Usando docker-compose diretamente

```powershell
# Iniciar aplicação
docker-compose up -d

# Ver logs
docker-compose logs -f api

# Parar aplicação
docker-compose down
```

## 📋 Comandos Úteis

```powershell
# Ver status dos containers
docker-compose ps

# Ver logs do banco de dados
docker-compose logs db

# Executar comandos dentro do container da API
docker-compose exec api python -m alembic upgrade head
docker-compose exec api python -m alembic revision --autogenerate -m "nome_migration"

# Acessar shell do container
docker-compose exec api bash
```

## 🌐 Acessar a API

- **Documentação Swagger**: http://127.0.0.1:8000/docs
- **Documentação ReDoc**: http://127.0.0.1:8000/redoc
- **API**: http://127.0.0.1:8000

## 📁 Estrutura do Docker

### Serviços

1. **db** - PostgreSQL 11
   - Porta: 5432
   - Usuário: workout
   - Senha: workout
   - Database: workout

2. **api** - FastAPI
   - Porta: 8000
   - Executa migrations automaticamente ao iniciar
   - Hot reload ativado (com volume montado)

## 🔧 Configuração

### Variáveis de Ambiente

As variáveis de ambiente são configuradas no `docker-compose.yml`:

- `DB_URL`: URL de conexão com o banco de dados
- `PYTHONPATH`: Caminho do Python

### Migrations

As migrations são executadas automaticamente quando o container da API inicia. Se falharem, o script tenta criar as tabelas via SQL direto.

## 🐛 Troubleshooting

### Container não inicia

```powershell
# Ver logs detalhados
docker-compose logs api

# Reconstruir a imagem
docker-compose build --no-cache api
docker-compose up -d
```

### Banco de dados não conecta

```powershell
# Verificar se o banco está saudável
docker-compose ps

# Ver logs do banco
docker-compose logs db

# Testar conexão manualmente
docker-compose exec db psql -U workout -d workout
```

### Limpar tudo e começar do zero

```powershell
# Parar e remover containers, volumes e redes
docker-compose down -v

# Reconstruir e iniciar
docker-compose build
docker-compose up -d
```

## 📝 Notas

- As tabelas são criadas automaticamente ao iniciar o container da API
- O código está montado como volume, então mudanças no código são refletidas automaticamente (hot reload)
- As migrations do Alembic são executadas automaticamente, mas se falharem, o SQL direto é usado como fallback

