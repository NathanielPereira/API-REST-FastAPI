# 🧪 Guia de Testes - WorkoutAPI

## 🌐 Opção 1: Documentação Interativa do FastAPI (Mais Fácil)

A forma mais simples de testar é usar a documentação interativa que o FastAPI gera automaticamente:

1. **Acesse**: http://127.0.0.1:8000/docs
2. Você verá todos os endpoints disponíveis
3. Clique em qualquer endpoint para expandir
4. Clique em "Try it out"
5. Preencha os parâmetros (se necessário)
6. Clique em "Execute"
7. Veja a resposta abaixo

**Vantagens**: 
- ✅ Interface visual e intuitiva
- ✅ Não precisa instalar nada
- ✅ Mostra exemplos de requisições e respostas
- ✅ Validação automática dos dados

---

## 🔌 Opção 2: Insomnia (Recomendado para Testes Avançados)

### Instalação
1. Baixe o Insomnia: https://insomnia.rest/download
2. Instale e abra o aplicativo

### Configuração

#### 1. Criar um novo Workspace
- Clique em "Create" → "New Workspace"
- Nome: "WorkoutAPI"

#### 2. Criar uma Environment
- Clique no ícone de "Manage Environments" (canto superior direito)
- Adicione variáveis:
  ```json
  {
    "base_url": "http://127.0.0.1:8000"
  }
  ```

#### 3. Criar Requests

##### GET /atletas/ (Listar com paginação)
- **Método**: GET
- **URL**: `{{ base_url }}/atletas/`
- **Query Parameters**:
  - `limit`: 10
  - `offset`: 0
  - `nome`: (opcional) "João"
  - `cpf`: (opcional) "12345678900"

##### GET /atletas/{id} (Buscar por ID)
- **Método**: GET
- **URL**: `{{ base_url }}/atletas/{id}`
- **Path Parameters**:
  - `id`: UUID do atleta

##### POST /atletas/ (Criar atleta)
- **Método**: POST
- **URL**: `{{ base_url }}/atletas/`
- **Headers**: 
  - `Content-Type`: application/json
- **Body** (JSON):
  ```json
  {
    "nome": "João Silva",
    "cpf": "12345678900",
    "idade": 25,
    "peso": 75.5,
    "altura": 1.75,
    "sexo": "M",
    "categoria": {
      "nome": "Scale"
    },
    "centro_treinamento": {
      "nome": "CT King"
    }
  }
  ```

##### GET /categorias/ (Listar categorias)
- **Método**: GET
- **URL**: `{{ base_url }}/categorias/`

##### POST /categorias/ (Criar categoria)
- **Método**: POST
- **URL**: `{{ base_url }}/categorias/`
- **Body** (JSON):
  ```json
  {
    "nome": "Scale"
  }
  ```

##### POST /centros_treinamento/ (Criar centro)
- **Método**: POST
- **URL**: `{{ base_url }}/centros_treinamento/`
- **Body** (JSON):
  ```json
  {
    "nome": "CT King",
    "endereco": "Rua X, Q02",
    "proprietario": "Marcos"
  }
  ```

---

## 📋 Opção 3: PowerShell (Windows)

### Exemplos de Testes

```powershell
# 1. Listar atletas com paginação
Invoke-WebRequest -Uri "http://127.0.0.1:8000/atletas/?limit=10&offset=0" -Method GET | Select-Object StatusCode, Content

# 2. Listar atletas com filtro por nome
Invoke-WebRequest -Uri "http://127.0.0.1:8000/atletas/?nome=João" -Method GET | Select-Object StatusCode, Content

# 3. Criar uma categoria
$body = @{ nome = "Scale" } | ConvertTo-Json
Invoke-WebRequest -Uri "http://127.0.0.1:8000/categorias/" -Method POST -Body $body -ContentType "application/json" | Select-Object StatusCode, Content

# 4. Criar um centro de treinamento
$body = @{
    nome = "CT King"
    endereco = "Rua X, Q02"
    proprietario = "Marcos"
} | ConvertTo-Json
Invoke-WebRequest -Uri "http://127.0.0.1:8000/centros_treinamento/" -Method POST -Body $body -ContentType "application/json" | Select-Object StatusCode, Content

# 5. Criar um atleta
$body = @{
    nome = "João Silva"
    cpf = "12345678900"
    idade = 25
    peso = 75.5
    altura = 1.75
    sexo = "M"
    categoria = @{ nome = "Scale" }
    centro_treinamento = @{ nome = "CT King" }
} | ConvertTo-Json -Depth 3
Invoke-WebRequest -Uri "http://127.0.0.1:8000/atletas/" -Method POST -Body $body -ContentType "application/json" | Select-Object StatusCode, Content
```

---

## 🧪 Opção 4: cURL (Terminal)

```bash
# Listar atletas
curl -X GET "http://127.0.0.1:8000/atletas/?limit=10&offset=0"

# Criar categoria
curl -X POST "http://127.0.0.1:8000/categorias/" \
  -H "Content-Type: application/json" \
  -d '{"nome": "Scale"}'

# Criar centro de treinamento
curl -X POST "http://127.0.0.1:8000/centros_treinamento/" \
  -H "Content-Type: application/json" \
  -d '{"nome": "CT King", "endereco": "Rua X, Q02", "proprietario": "Marcos"}'

# Criar atleta
curl -X POST "http://127.0.0.1:8000/atletas/" \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "João Silva",
    "cpf": "12345678900",
    "idade": 25,
    "peso": 75.5,
    "altura": 1.75,
    "sexo": "M",
    "categoria": {"nome": "Scale"},
    "centro_treinamento": {"nome": "CT King"}
  }'
```

---

## 📝 Sequência de Testes Recomendada

### 1. Preparar Dados Base
```powershell
# Criar categoria
$cat = @{ nome = "Scale" } | ConvertTo-Json
$catResponse = Invoke-WebRequest -Uri "http://127.0.0.1:8000/categorias/" -Method POST -Body $cat -ContentType "application/json"
Write-Host "Categoria criada: $($catResponse.Content)"

# Criar centro de treinamento
$ct = @{
    nome = "CT King"
    endereco = "Rua X, Q02"
    proprietario = "Marcos"
} | ConvertTo-Json
$ctResponse = Invoke-WebRequest -Uri "http://127.0.0.1:8000/centros_treinamento/" -Method POST -Body $ct -ContentType "application/json"
Write-Host "Centro criado: $($ctResponse.Content)"
```

### 2. Testar Criação de Atleta
```powershell
$atleta = @{
    nome = "João Silva"
    cpf = "12345678900"
    idade = 25
    peso = 75.5
    altura = 1.75
    sexo = "M"
    categoria = @{ nome = "Scale" }
    centro_treinamento = @{ nome = "CT King" }
} | ConvertTo-Json -Depth 3

$response = Invoke-WebRequest -Uri "http://127.0.0.1:8000/atletas/" -Method POST -Body $atleta -ContentType "application/json"
Write-Host "Atleta criado: $($response.Content)"
```

### 3. Testar Listagem com Paginação
```powershell
# Listar todos os atletas (primeira página)
$response = Invoke-WebRequest -Uri "http://127.0.0.1:8000/atletas/?limit=10&offset=0" -Method GET
Write-Host "Response: $($response.Content)"
```

### 4. Testar Filtros
```powershell
# Filtrar por nome
$response = Invoke-WebRequest -Uri "http://127.0.0.1:8000/atletas/?nome=João" -Method GET
Write-Host "Filtro por nome: $($response.Content)"

# Filtrar por CPF
$response = Invoke-WebRequest -Uri "http://127.0.0.1:8000/atletas/?cpf=12345678900" -Method GET
Write-Host "Filtro por CPF: $($response.Content)"
```

### 5. Testar Tratamento de Erro (IntegrityError)
```powershell
# Tentar criar atleta com CPF duplicado (deve retornar 303)
$atleta2 = @{
    nome = "Maria Santos"
    cpf = "12345678900"  # Mesmo CPF do atleta anterior
    idade = 30
    peso = 60.0
    altura = 1.65
    sexo = "F"
    categoria = @{ nome = "Scale" }
    centro_treinamento = @{ nome = "CT King" }
} | ConvertTo-Json -Depth 3

try {
    $response = Invoke-WebRequest -Uri "http://127.0.0.1:8000/atletas/" -Method POST -Body $atleta2 -ContentType "application/json"
} catch {
    Write-Host "Erro esperado (CPF duplicado):"
    Write-Host "Status: $($_.Exception.Response.StatusCode.value__)"
    $stream = $_.Exception.Response.GetResponseStream()
    $reader = New-Object System.IO.StreamReader($stream)
    Write-Host "Mensagem: $($reader.ReadToEnd())"
}
```

---

## 🎯 Dicas para Testes no Insomnia

1. **Organize por Pastas**: Crie pastas para cada módulo (Atletas, Categorias, Centros)
2. **Use Variáveis**: Use `{{ base_url }}` para facilitar mudanças
3. **Salve Responses**: Clique com botão direito na response → "Save Response"
4. **Use Pre-request Scripts**: Para gerar dados dinâmicos
5. **Exporte Collection**: Salve sua collection para compartilhar

---

## 📊 Verificar Status da API

```powershell
# Verificar se a API está rodando
try {
    $response = Invoke-WebRequest -Uri "http://127.0.0.1:8000/docs" -UseBasicParsing
    Write-Host "✅ API está rodando! Status: $($response.StatusCode)" -ForegroundColor Green
} catch {
    Write-Host "❌ API não está respondendo" -ForegroundColor Red
    Write-Host "Execute: .\make.ps1 run-docker" -ForegroundColor Yellow
}
```

---

## 🔍 Endpoints Disponíveis

### Atletas
- `GET /atletas/` - Listar com paginação e filtros (nome, cpf)
- `GET /atletas/{id}` - Buscar por ID
- `POST /atletas/` - Criar atleta
- `PATCH /atletas/{id}` - Atualizar atleta
- `DELETE /atletas/{id}` - Deletar atleta

### Categorias
- `GET /categorias/` - Listar categorias
- `GET /categorias/{id}` - Buscar por ID
- `POST /categorias/` - Criar categoria

### Centros de Treinamento
- `GET /centros_treinamento/` - Listar centros
- `GET /centros_treinamento/{id}` - Buscar por ID
- `POST /centros_treinamento/` - Criar centro

