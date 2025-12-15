<#
.\scripts\create-release.ps1 [-Version <string>] [-NoPush] [-NoGhRelease]

Script interativo para criar uma tag anotada de release e opcionalmente empurrar e criar um release no GitHub via `gh`.

Exemplos:
  # criar e push da tag v0.1.0
  .\scripts\create-release.ps1 -Version v0.1.0

  # criar tag localmente sem push
  .\scripts\create-release.ps1 -Version v0.1.0 -NoPush

  # criar tag e push, mas não criar GitHub release
  .\scripts\create-release.ps1 -Version v0.1.0 -NoGhRelease
#>

param(
    [string]$Version = 'v0.1.0',
    [switch]$NoPush,
    [switch]$NoGhRelease
)

function Run-Git([string]$args) {
    $argArray = $args -split '\s+'
    & git @argArray 2>&1
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git não encontrado. Instale Git e rode o script novamente."
    exit 1
}

$root = (git rev-parse --show-toplevel) 2>$null
if (-not $root) {
    Write-Error "Não foi possível localizar a raiz do repositório. Execute este script de dentro de um repositório git."
    exit 1
}

Set-Location $root

Write-Host "Repositório raiz: $root"

$porcelain = (Run-Git 'status --porcelain') -join "`n"
if ($porcelain -and $porcelain.Trim() -ne '') {
    Write-Host "Aviso: existem alterações não commitadas:" -ForegroundColor Yellow
    Write-Host $porcelain
    $proceed = Read-Host "Deseja adicionar e commitar essas mudanças antes de criar a tag? (s/N)"
    if ($proceed -eq 's' -or $proceed -eq 'S') {
        Run-Git 'add -A'
        $msg = Read-Host "Mensagem de commit (padrão: chore(release): prepare $Version)"
        if (-not $msg) { $msg = "chore(release): prepare $Version" }
        Run-Git "commit -m `"$msg`""
    } else {
        Write-Host "Abortando: commit requerido para seguir." -ForegroundColor Red
        exit 1
    }
}

# Verifica se tag existe localmente
$existing = (Run-Git "tag -l $Version") -join "`n"
if ($existing -and $existing.Trim() -ne '') {
    $ans = Read-Host "A tag '$Version' já existe localmente. Deseja sobrescrever? (remover e recriar) (s/N)"
    if ($ans -eq 's' -or $ans -eq 'S') {
        Run-Git "tag -d $Version"
    } else {
        Write-Host "Abortando: tag já existe." -ForegroundColor Yellow
        exit 1
    }
}

Write-Host "Criando tag anotada $Version..."
Run-Git "tag -a $Version -m `"Release $Version`""
Write-Host "Tag criada localmente: $Version" -ForegroundColor Green

if (-not $NoPush) {
    Write-Host "Efetuando push da tag para origin..."
    $pushOut = Run-Git "push origin $Version"
    Write-Host $pushOut
}

if (-not $NoGhRelease) {
    if (Get-Command gh -ErrorAction SilentlyContinue) {
        $useGh = Read-Host "Deseja criar um draft de release no GitHub usando 'gh' agora? (s/N)"
        if ($useGh -eq 's' -or $useGh -eq 'S') {
            if (Test-Path RELEASE_DRAFT.md) {
                gh release create $Version -F RELEASE_DRAFT.md
            } else {
                gh release create $Version -t "$Version" -n "Initial release"
            }
            Write-Host "Release criado via gh (verifique no GitHub)." -ForegroundColor Green
        } else {
            Write-Host "Pulando criação de release via gh." -ForegroundColor Yellow
        }
    } else {
        Write-Host "GitHub CLI 'gh' não encontrado. Para criar o release use: gh release create $Version -F RELEASE_DRAFT.md (se tiver gh instalado e autenticado)." -ForegroundColor Yellow
    }
}

Write-Host "Operação concluída." -ForegroundColor Cyan
