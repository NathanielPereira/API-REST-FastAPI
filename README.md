# 🏋️ WorkoutAPI

API REST desenvolvida com FastAPI para gerenciamento de competições de CrossFit. Projeto desenvolvido como parte do **Bootcamp Luizalabs - Back-end com Python** da Digital Innovation One.

[![Python](https://img.shields.io/badge/Python-3.11-blue.svg)](https://www.python.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.100.1-green.svg)](https://fastapi.tiangolo.com/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-11-blue.svg)](https://www.postgresql.org/)
[![Docker](https://img.shields.io/badge/Docker-Ready-blue.svg)](https://www.docker.com/)

## 📚 Sobre o Projeto

WorkoutAPI é uma API completa para gerenciamento de atletas, categorias e centros de treinamento em competições de CrossFit. Desenvolvida utilizando FastAPI, SQLAlchemy, Alembic e PostgreSQL, seguindo as melhores práticas de desenvolvimento backend com Python.

Este projeto foi desenvolvido como parte do **Bootcamp Luizalabs - Back-end com Python** oferecido pela **Digital Innovation One (DIO)**, onde foram aplicados conceitos de desenvolvimento de APIs REST, programação assíncrona, ORM, migrations e containerização.

## 🎯 Funcionalidades Implementadas

### ✅ Desafio Final Completo

- ✅ **Query Parameters**: Filtros por `nome` e `cpf` no endpoint de atletas
- ✅ **Response Customizado**: GET all de atletas retorna apenas `nome`, `centro_treinamento` e `categoria`
- ✅ **Tratamento de IntegrityError**: Mensagens personalizadas com status code 303 em todos os módulos
- ✅ **Paginação**: Implementada com `fastapi-pagination` usando `limit` e `offset`

## 🛠️ Stack Tecnológica

- **Python 3.11** - Linguagem de programação
- **FastAPI** - Framework web assíncrono de alta performance
- **SQLAlchemy** - ORM para Python
- **Alembic** - Sistema de migrations do banco de dados
- **PostgreSQL** - Banco de dados relacional
- **Pydantic** - Validação de dados com type hints
- **Docker** - Containerização da aplicação
- **fastapi-pagination** - Paginação de resultados

## 📋 Pré-requisitos

- Docker e Docker Compose instalados
- Git instalado (para clonar o repositório)

## 🚀 Como Executar

### Opção 1: Docker (Recomendado)

A forma mais simples de executar o projeto é usando Docker:

```bash
# Clone o repositório
git clone https://github.com/seu-usuario/workout-api.git
cd workout-api

# Inicie a aplicação (banco + API)
docker-compose up -d

# Acesse a documentação
# http://127.0.0.1:8000/docs
```

### Opção 2: Execução Local

```bash
# Crie um ambiente virtual
python -m venv venv

# Ative o ambiente virtual
# Windows:
venv\Scripts\activate
# Linux/Mac:
source venv/bin/activate

# Instale as dependências
pip install -r requirements.txt

# Inicie o banco de dados
docker-compose up -d db

# Execute as migrations
alembic upgrade head

# Inicie o servidor
uvicorn workout_api.main:app --reload
```

### Opção 3: Usando Scripts PowerShell (Windows)

```powershell
# Iniciar aplicação
.\make.ps1 run-docker

# Ver logs
.\make.ps1 logs

# Parar aplicação
.\make.ps1 stop
```

## 📖 Documentação da API

Após iniciar a aplicação, acesse:

- **Swagger UI**: http://127.0.0.1:8000/docs
- **ReDoc**: http://127.0.0.1:8000/redoc

A documentação é gerada automaticamente pelo FastAPI e permite testar todos os endpoints diretamente no navegador.

## 🧪 Testando a API

### Usando a Documentação Interativa

1. Acesse http://127.0.0.1:8000/docs
2. Explore os endpoints disponíveis
3. Clique em "Try it out" para testar
4. Preencha os parâmetros e execute

### Usando Insomnia

1. Importe a collection `insomnia_collection.json` no Insomnia
2. Configure a variável `base_url` como `http://127.0.0.1:8000`
3. Teste todos os endpoints

Veja mais detalhes no arquivo [GUIA_TESTES.md](GUIA_TESTES.md)

## 📁 Estrutura do Projeto

```
workout_api/
├── alembic/              # Migrations do banco de dados
│   ├── versions/        # Arquivos de migration
│   └── env.py          # Configuração do Alembic
├── workout_api/
│   ├── atleta/         # Módulo de atletas
│   │   ├── controller.py
│   │   ├── models.py
│   │   └── schemas.py
│   ├── categorias/     # Módulo de categorias
│   │   ├── controller.py
│   │   ├── models.py
│   │   └── schemas.py
│   ├── centro_treinamento/  # Módulo de centros de treinamento
│   │   ├── controller.py
│   │   ├── models.py
│   │   └── schemas.py
│   ├── configs/        # Configurações
│   │   ├── database.py
│   │   └── settings.py
│   ├── contrib/        # Código compartilhado
│   │   ├── dependencies.py
│   │   ├── models.py
│   │   └── schemas.py
│   ├── main.py        # Ponto de entrada da aplicação
│   └── routers.py     # Configuração de rotas
├── docker-compose.yml  # Orquestração dos serviços
├── Dockerfile         # Imagem da aplicação
├── requirements.txt   # Dependências do projeto
└── README.md         # Este arquivo
```

## 🗄️ Modelo de Dados

### Entidades

- **Atleta**: Informações dos atletas (nome, CPF, idade, peso, altura, sexo)
- **Categoria**: Categorias da competição (ex: Scale, RX)
- **Centro de Treinamento**: Centros onde os atletas treinam

### Relacionamentos

- Um atleta pertence a uma categoria
- Um atleta pertence a um centro de treinamento
- Uma categoria pode ter múltiplos atletas
- Um centro de treinamento pode ter múltiplos atletas

## 🔌 Endpoints Principais

### Atletas

- `GET /atletas/` - Listar atletas (com paginação e filtros: `nome`, `cpf`)
- `GET /atletas/{id}` - Buscar atleta por ID
- `POST /atletas/` - Criar novo atleta
- `PATCH /atletas/{id}` - Atualizar atleta
- `DELETE /atletas/{id}` - Deletar atleta

### Categorias

- `GET /categorias/` - Listar categorias
- `GET /categorias/{id}` - Buscar categoria por ID
- `POST /categorias/` - Criar nova categoria

### Centros de Treinamento

- `GET /centros_treinamento/` - Listar centros
- `GET /centros_treinamento/{id}` - Buscar centro por ID
- `POST /centros_treinamento/` - Criar novo centro

## 🎓 Bootcamp Luizalabs - Back-end com Python

Este projeto foi desenvolvido como parte do **Bootcamp Luizalabs - Back-end com Python** oferecido pela **Digital Innovation One (DIO)**.

### Sobre o Bootcamp

O bootcamp foi focado em:

- Desenvolvimento backend com Python
- Criação de APIs REST com FastAPI
- Uso de ORM com SQLAlchemy
- Implementação de migrations com Alembic
- Desenvolvimento de aplicações assíncronas
- Boas práticas de desenvolvimento
- Containerização com Docker

### Desafio Final

O projeto implementa todas as funcionalidades solicitadas no desafio final:

1. ✅ **Query parameters** nos endpoints de atleta (nome e cpf)
2. ✅ **Response customizado** no GET all de atleta (nome, centro_treinamento, categoria)
3. ✅ **Tratamento de exceções de integridade** (IntegrityError) com mensagens personalizadas e status code 303
4. ✅ **Paginação** com fastapi-pagination (limit e offset)

## 📝 Melhorias Implementadas

Além dos requisitos do desafio, foram implementadas:

- ✅ Containerização completa com Docker
- ✅ Scripts de automação para Windows (PowerShell)
- ✅ Documentação completa da API
- ✅ Collection do Insomnia para testes
- ✅ Tratamento de erros robusto
- ✅ Validação de dados com Pydantic
- ✅ Código assíncrono com FastAPI
- ✅ Health checks para o banco de dados
- ✅ Migrations automáticas ao iniciar

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para:

1. Fazer um Fork do projeto
2. Criar uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commitar suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abrir um Pull Request

## 📄 Licença

Este projeto foi desenvolvido como parte do Bootcamp Luizalabs - Back-end com Python da Digital Innovation One.

## 👨‍💻 Autor

Desenvolvido como parte do **Bootcamp Luizalabs - Back-end com Python**

## 🙏 Agradecimentos

- **Digital Innovation One (DIO)** pela oportunidade de aprendizado
- **Luizalabs** pelo patrocínio do bootcamp
- **Instrutores** pelo conhecimento compartilhado
- **Comunidade** pelo suporte e feedback

## 📚 Referências

- [FastAPI](https://fastapi.tiangolo.com/)
- [Pydantic](https://docs.pydantic.dev/latest/)
- [SQLAlchemy](https://docs.sqlalchemy.org/en/20/)
- [Alembic](https://alembic.sqlalchemy.org/en/latest/)
- [FastAPI Pagination](https://uriyyo-fastapi-pagination.netlify.app/)
- [Docker](https://www.docker.com/)

## 🔗 Links Úteis

- [Documentação da API](http://127.0.0.1:8000/docs)
- [Guia de Testes](GUIA_TESTES.md)
- [Documentação Docker](README_DOCKER.md)
- [Como Criar Repositório](COMO_CRIAR_REPOSITORIO.md)

---

**Desenvolvido com ❤️ como parte do Bootcamp Luizalabs - Back-end com Python**

*Digital Innovation One (DIO)*
