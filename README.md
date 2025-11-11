# 🏋️ WorkoutAPI

API REST desenvolvida com FastAPI para gerenciamento de competições de CrossFit. Projeto desenvolvido como parte do **Bootcamp Luizalabs - Back-end com Python** da Digital Innovation One.

## 📚 Sobre o Projeto

WorkoutAPI é uma API completa para gerenciamento de atletas, categorias e centros de treinamento em competições de CrossFit. Desenvolvida utilizando FastAPI, SQLAlchemy, Alembic e PostgreSQL, seguindo as melhores práticas de desenvolvimento backend com Python.

## 🎯 Funcionalidades Implementadas

### ✅ Desafio Final Completo

- **Query Parameters**: Filtros por `nome` e `cpf` no endpoint de atletas
- **Response Customizado**: GET all de atletas retorna apenas `nome`, `centro_treinamento` e `categoria`
- **Tratamento de IntegrityError**: Mensagens personalizadas com status code 303 em todos os módulos
- **Paginação**: Implementada com `fastapi-pagination` usando `limit` e `offset`

## 🛠️ Stack Tecnológica

- **Python 3.11**
- **FastAPI** - Framework web assíncrono
- **SQLAlchemy** - ORM para Python
- **Alembic** - Migrations do banco de dados
- **PostgreSQL** - Banco de dados relacional
- **Pydantic** - Validação de dados
- **Docker** - Containerização
- **fastapi-pagination** - Paginação de resultados

## 📋 Pré-requisitos

- Docker e Docker Compose instalados
- Git instalado

## 🚀 Como Executar

### Opção 1: Docker (Recomendado)

```bash
# Clone o repositório
git clone https://github.com/seu-usuario/workout-api.git
cd workout-api

# Inicie a aplicação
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

## 📖 Documentação da API

Após iniciar a aplicação, acesse:

- **Swagger UI**: http://127.0.0.1:8000/docs
- **ReDoc**: http://127.0.0.1:8000/redoc

## 🧪 Testando a API

### Usando a Documentação Interativa

1. Acesse http://127.0.0.1:8000/docs
2. Explore os endpoints disponíveis
3. Teste diretamente na interface

### Usando Insomnia

1. Importe a collection `insomnia_collection.json` no Insomnia
2. Configure a variável `base_url` como `http://127.0.0.1:8000`
3. Teste todos os endpoints

Veja mais detalhes no arquivo [GUIA_TESTES.md](GUIA_TESTES.md)

## 📁 Estrutura do Projeto

```
workout_api/
├── alembic/              # Migrations do banco de dados
├── workout_api/
│   ├── atleta/          # Módulo de atletas
│   ├── categorias/      # Módulo de categorias
│   ├── centro_treinamento/  # Módulo de centros de treinamento
│   ├── configs/         # Configurações
│   └── contrib/         # Código compartilhado
├── docker-compose.yml   # Orquestração dos serviços
├── Dockerfile          # Imagem da aplicação
└── requirements.txt    # Dependências do projeto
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

- `GET /atletas/` - Listar atletas (com paginação e filtros)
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

### Objetivos do Bootcamp

- Aprender desenvolvimento backend com Python
- Trabalhar com FastAPI para criação de APIs REST
- Utilizar SQLAlchemy para ORM
- Implementar migrations com Alembic
- Desenvolver aplicações assíncronas
- Praticar boas práticas de desenvolvimento

### Desafio Final

O projeto implementa todas as funcionalidades solicitadas no desafio final:

1. ✅ Query parameters nos endpoints de atleta (nome e cpf)
2. ✅ Response customizado no GET all de atleta
3. ✅ Tratamento de exceções de integridade (IntegrityError)
4. ✅ Paginação com fastapi-pagination (limit e offset)

## 📝 Melhorias Implementadas

Além dos requisitos do desafio, foram implementadas:

- ✅ Containerização completa com Docker
- ✅ Scripts de automação para Windows (PowerShell)
- ✅ Documentação completa da API
- ✅ Collection do Insomnia para testes
- ✅ Tratamento de erros robusto
- ✅ Validação de dados com Pydantic
- ✅ Código assíncrono com FastAPI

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

Desenvolvido como parte do Bootcamp Luizalabs - Back-end com Python

## 🙏 Agradecimentos

- **Digital Innovation One (DIO)** pela oportunidade de aprendizado
- **Luizalabs** pelo patrocínio do bootcamp
- **Instrutores** pelo conhecimento compartilhado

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

---

**Desenvolvido com ❤️ como parte do Bootcamp Luizalabs - Back-end com Python**
