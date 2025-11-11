# Script PowerShell equivalente ao Makefile para Windows

param(
    [Parameter(Position=0)]
    [string]$Command,
    
    [Parameter(Position=1)]
    [string]$Param = ""
)

$ErrorActionPreference = "Stop"

# Função para encontrar o executável Python
function Get-PythonExe {
    # Verifica se há um ambiente virtual
    if (Test-Path ".venv\Scripts\python.exe") {
        return ".venv\Scripts\python.exe"
    }
    elseif (Test-Path "venv\Scripts\python.exe") {
        return "venv\Scripts\python.exe"
    }
    # Tenta encontrar python no PATH
    $python = Get-Command python -ErrorAction SilentlyContinue
    if ($python) {
        return "python"
    }
    $py = Get-Command py -ErrorAction SilentlyContinue
    if ($py) {
        return "py"
    }
    Write-Host "Erro: Python não encontrado. Certifique-se de que o Python está instalado ou ative o ambiente virtual." -ForegroundColor Red
    exit 1
}

$pythonExe = Get-PythonExe
$env:PYTHONPATH = "$PWD"

switch ($Command) {
    "run" {
        Write-Host "Iniciando aplicação completa com Docker..." -ForegroundColor Green
        docker-compose up
    }
    
    "run-docker" {
        Write-Host "Iniciando aplicação completa com Docker (modo daemon)..." -ForegroundColor Green
        docker-compose up -d
        Write-Host "Aplicação iniciada! Acesse: http://127.0.0.1:8000/docs" -ForegroundColor Green
        Write-Host "Para ver os logs: docker-compose logs -f api" -ForegroundColor Yellow
    }
    
    "stop" {
        Write-Host "Parando aplicação..." -ForegroundColor Green
        docker-compose down
        Write-Host "Aplicação parada!" -ForegroundColor Green
    }
    
    "logs" {
        Write-Host "Exibindo logs da aplicação..." -ForegroundColor Green
        docker-compose logs -f api
    }
    
    "create-migrations" {
        if ($Param -eq "") {
            Write-Host "Erro: É necessário informar o nome da migration. Use: .\make.ps1 create-migrations -Param 'nome_da_migration'" -ForegroundColor Red
            exit 1
        }
        Write-Host "Criando migration: $Param" -ForegroundColor Green
        docker-compose exec api python -m alembic revision --autogenerate -m $Param
        if ($LASTEXITCODE -eq 0) {
            Write-Host "Migration criada com sucesso!" -ForegroundColor Green
        } else {
            Write-Host "Erro ao criar migration." -ForegroundColor Red
            exit 1
        }
    }
    
    "run-migrations" {
        Write-Host "Executando migrations..." -ForegroundColor Green
        docker-compose exec api python -m alembic upgrade head
        if ($LASTEXITCODE -eq 0) {
            Write-Host "Migrations executadas com sucesso!" -ForegroundColor Green
        } else {
            Write-Host "Erro ao executar migrations." -ForegroundColor Red
            exit 1
        }
    }
    
    default {
        Write-Host "Comandos disponíveis:" -ForegroundColor Yellow
        Write-Host "  .\make.ps1 run-docker             - Inicia aplicação completa (banco + API) em modo daemon"
        Write-Host "  .\make.ps1 run                    - Inicia aplicação completa (banco + API) em modo interativo"
        Write-Host "  .\make.ps1 stop                   - Para a aplicação"
        Write-Host "  .\make.ps1 logs                   - Exibe logs da API"
        Write-Host "  .\make.ps1 create-migrations -Param 'nome' - Cria uma nova migration (dentro do container)"
        Write-Host ""
        Write-Host "A aplicação estará disponível em: http://127.0.0.1:8000/docs" -ForegroundColor Cyan
    }
}

