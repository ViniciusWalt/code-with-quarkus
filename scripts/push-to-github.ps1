<#
Script auxiliar para inicializar repo Git (se necessário), commitar e subir para um remote.
Uso: abra PowerShell na raiz do projeto e rode:
  Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass; .\scripts\push-to-github.ps1

O script pede o URL remoto se o GitHub CLI (gh) não estiver disponível.
#>

function Run-Git([string]$args) {
    # Segurança: não chamar Start-Process com argumento vazio
    if (-not $args -or $args.Trim() -eq '') { return '' }
    # Divide argumentos em array para passar corretamente ao git
    $argArray = $args -split '\s+'
    try {
        $output = & git @argArray 2>&1
        return $output
    } catch {
        return $_.Exception.Message
    }
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git não encontrado. Instale git e execute novamente."
    exit 1
}

# inicializar repo se não houver
if (-not (Test-Path .git)) {
    Write-Host "Inicializando repositório git..."
    Run-Git 'init -b main'
}

# adicionar e commitar
Write-Host "Adicionando arquivos e criando commit inicial (se houver alterações)..."
Run-Git 'add -A'
$status = Run-Git 'status --porcelain'
if ($status -and $status.Trim() -ne '') {
    Run-Git 'commit -m "Initial: Quarkus getting-started + repo hygiene"'
} else {
    Write-Host "Nenhuma mudança a commitar. Pulando commit." -ForegroundColor Yellow
}

# tentar usar gh (GitHub CLI) para criar repo remoto e push
if (Get-Command gh -ErrorAction SilentlyContinue) {
    $useGh = Read-Host "Detetado 'gh' (GitHub CLI). Deseja criar o repositório remoto no GitHub automaticamente usando 'gh'? (s/N)"
    if ($useGh -eq 's' -or $useGh -eq 'S') {
        $repoName = Read-Host "Nome do repositório (padrão: code-with-quarkus)"
        if (-not $repoName) { $repoName = 'code-with-quarkus' }
        gh repo create $repoName --public --source=. --remote=origin --push
        Write-Host "Repositório criado e push executado via gh." -ForegroundColor Green
        exit 0
    }
}

# se não usar gh, pedir URL do remoto
$remote = Read-Host "Cole a URL do remote (ex: https://github.com/usuario/repo.git) ou pressione Enter para só configurar origin sem push"
if ($remote -and $remote.Trim() -ne '') {
    # configurar origin se não existir
    $existing = Run-Git 'remote'
    if ($existing -notmatch 'origin') {
        Run-Git "remote add origin $remote"
    } else {
        Write-Host "Remote 'origin' já existe. Você pode atualizar com 'git remote set-url origin <url>' se quiser." -ForegroundColor Yellow
    }
    Write-Host "Efetuando push para origin main..."
    Run-Git 'push -u origin main'
    Write-Host "Push concluído (ou deu erro e foi mostrado acima)." -ForegroundColor Green
} else {
    Write-Host "Nenhum remote definido. O repositório local está pronto; adicione um remote e faça push manualmente quando desejar." -ForegroundColor Yellow
}
