# 📦 Como Criar um Novo Repositório no GitHub

## Passo a Passo

### 1. Criar o Repositório no GitHub

1. Acesse https://github.com
2. Clique no ícone "+" no canto superior direito
3. Selecione "New repository"
4. Preencha:
   - **Repository name**: `workout-api` (ou outro nome de sua preferência)
   - **Description**: "API REST para gerenciamento de competições de CrossFit - Bootcamp Luizalabs Back-end com Python"
   - **Visibility**: Public (ou Private, sua escolha)
   - **NÃO** marque "Initialize this repository with a README"
5. Clique em "Create repository"

### 2. Conectar o Repositório Local ao GitHub

Após criar o repositório no GitHub, execute os seguintes comandos:

```bash
# Adicionar o remote (substitua SEU_USUARIO pelo seu usuário do GitHub)
git remote add origin https://github.com/SEU_USUARIO/workout-api.git

# Verificar se foi adicionado corretamente
git remote -v
```

### 3. Fazer Push das Alterações

```bash
# Fazer commit (se ainda não fez)
git commit -m "feat: Implementa desafio final do Bootcamp Luizalabs

- Adiciona query parameters (nome e cpf) no endpoint de atletas
- Implementa response customizado para GET all de atletas
- Adiciona tratamento de IntegrityError em todos os módulos
- Implementa paginação com fastapi-pagination
- Adiciona suporte Docker para execução
- Documenta projeto completo

Desenvolvido como parte do Bootcamp Luizalabs - Back-end com Python"

# Fazer push para o repositório
git push -u origin main
```

### 4. Verificar no GitHub

Acesse seu repositório no GitHub e verifique se todos os arquivos foram enviados corretamente.

## 🎯 Informações do Commit

O commit inclui:
- ✅ Todas as funcionalidades do desafio final
- ✅ Documentação completa
- ✅ Configuração Docker
- ✅ Scripts de automação
- ✅ Collection do Insomnia para testes
- ✅ Guias de uso e testes

## 📝 Próximos Passos

Após criar o repositório:
1. Adicione uma descrição no repositório
2. Adicione tags/tópicos: `python`, `fastapi`, `docker`, `postgresql`, `api`, `rest`, `bootcamp`, `luizalabs`, `dio`
3. Ative o GitHub Pages (se desejar)
4. Adicione badges ao README (opcional)

## 🏷️ Sugestão de Tags para o Repositório

- `python`
- `fastapi`
- `docker`
- `postgresql`
- `api`
- `rest`
- `bootcamp`
- `luizalabs`
- `dio`
- `backend`
- `sqlalchemy`
- `alembic`

