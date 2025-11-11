# Script para configurar novo repositório no GitHub
# Execute este script após criar o repositório no GitHub

param(
    [Parameter(Mandatory=$true)]
    [string]$GitHubUsername,
    
    [Parameter(Mandatory=$false)]
    [string]$RepoName = "workout-api"
)

Write-Host "=== Configurando Novo Repositório no GitHub ===" -ForegroundColor Cyan
Write-Host ""

# Verificar se o git está configurado
$userName = git config user.name
$userEmail = git config user.email

if (-not $userName -or -not $userEmail) {
    Write-Host "Erro: Git não está configurado." -ForegroundColor Red
    Write-Host "Configure com:" -ForegroundColor Yellow
    Write-Host "  git config --global user.name 'Seu Nome'" -ForegroundColor White
    Write-Host "  git config --global user.email 'seu@email.com'" -ForegroundColor White
    exit 1
}

Write-Host "Usuário Git: $userName <$userEmail>" -ForegroundColor Green
Write-Host ""

# Verificar se já existe um remote
$existingRemote = git remote -v
if ($existingRemote) {
    Write-Host "Remote atual encontrado:" -ForegroundColor Yellow
    Write-Host $existingRemote -ForegroundColor White
    Write-Host ""
    $confirm = Read-Host "Deseja remover o remote atual e adicionar um novo? (s/n)"
    if ($confirm -eq "s" -or $confirm -eq "S") {
        git remote remove origin
        Write-Host "Remote removido!" -ForegroundColor Green
    } else {
        Write-Host "Operação cancelada." -ForegroundColor Yellow
        exit 0
    }
}

# Adicionar novo remote
$repoUrl = "https://github.com/$GitHubUsername/$RepoName.git"
Write-Host "Adicionando remote: $repoUrl" -ForegroundColor Yellow
git remote add origin $repoUrl

# Verificar se foi adicionado
$remote = git remote -v
if ($remote) {
    Write-Host "Remote adicionado com sucesso!" -ForegroundColor Green
    Write-Host $remote -ForegroundColor White
} else {
    Write-Host "Erro ao adicionar remote." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "=== Próximos Passos ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Crie o repositório no GitHub:" -ForegroundColor Yellow
Write-Host "   - Acesse: https://github.com/new" -ForegroundColor White
Write-Host "   - Nome: $RepoName" -ForegroundColor White
Write-Host "   - Descrição: API REST para gerenciamento de competições de CrossFit - Bootcamp Luizalabs Back-end com Python" -ForegroundColor White
Write-Host "   - NÃO marque 'Initialize this repository with a README'" -ForegroundColor White
Write-Host "   - Clique em 'Create repository'" -ForegroundColor White
Write-Host ""
Write-Host "2. Após criar o repositório, execute:" -ForegroundColor Yellow
Write-Host "   git push -u origin main" -ForegroundColor Green
Write-Host ""
Write-Host "3. Adicione tags no repositório:" -ForegroundColor Yellow
Write-Host "   python, fastapi, docker, postgresql, api, rest, bootcamp, luizalabs, dio, backend" -ForegroundColor White
Write-Host ""

# Perguntar se deseja fazer push agora
$pushNow = Read-Host "Deseja fazer push agora? (s/n)"
if ($pushNow -eq "s" -or $pushNow -eq "S") {
    Write-Host "Fazendo push para o repositório..." -ForegroundColor Yellow
    git push -u origin main
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ Código enviado com sucesso para o GitHub!" -ForegroundColor Green
        Write-Host "Acesse: https://github.com/$GitHubUsername/$RepoName" -ForegroundColor Cyan
    } else {
        Write-Host ""
        Write-Host "❌ Erro ao fazer push." -ForegroundColor Red
        Write-Host "Certifique-se de que o repositório foi criado no GitHub." -ForegroundColor Yellow
    }
} else {
    Write-Host ""
    Write-Host "Execute 'git push -u origin main' quando estiver pronto." -ForegroundColor Yellow
}

