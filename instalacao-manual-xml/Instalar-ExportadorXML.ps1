<#
.SYNOPSIS
  Instala (ou desfaz) apenas os 4 arquivos do exportador XML do orcamento no Promob Start.

.DESCRIPTION
  Copia, da pasta "arquivos" ao lado deste script, somente:
    System/budget/SendTo/sendTo.xml
    System/budget/SendTo/ArquivoXMLListagem.xsl
    System/budget/SendTo/ListagemCompatibilidadePlus.xsl
    System/budget/Layouts/Listing/ListagemAgrupamento.xsl
  Nenhum outro arquivo de System/budget (padrao.rules, precos, margens, layouts) e tocado.
  Antes de copiar: confere o SHA256 de cada arquivo de origem, exige o Start fechado e faz
  backup dos arquivos atuais em <Start>\BackupExportadorXML\<data-hora>.
  Depois de copiar: confere o SHA256 no destino; se algo falhar, reverte o que ja foi escrito.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Instalar-ExportadorXML.ps1
  powershell -ExecutionPolicy Bypass -File .\Instalar-ExportadorXML.ps1 -Verificar
  powershell -ExecutionPolicy Bypass -File .\Instalar-ExportadorXML.ps1 -Desfazer
  powershell -ExecutionPolicy Bypass -File .\Instalar-ExportadorXML.ps1 -PastaStart "D:\Promob Start 2.0"
#>
[CmdletBinding()]
param(
    [string]$PastaStart,
    [switch]$Verificar,
    [switch]$Desfazer,
    [string]$Backup,
    [switch]$Forcar
)

$ErrorActionPreference = 'Stop'

# Arquivos e hashes copiados do Promob Start que exporta o XML corretamente
# (instalado pela versao 2026.10.05.1 em 04/11/2026).
$Arquivos = [ordered]@{
    'System/budget/SendTo/sendTo.xml'                       = '8AF1076256D034FAA57C8175387514C02B93F45B54A2086965337C2A8CB318EF'
    'System/budget/SendTo/ArquivoXMLListagem.xsl'           = 'A19F5DD7B0912E5D553C43EB9C886B8742C118B0652B105E40ED0AEDC763166B'
    'System/budget/SendTo/ListagemCompatibilidadePlus.xsl'  = 'C2D8B30CC466392E209FA0D417EBCF0C420915CBFB5233F751851C5466256B2B'
    'System/budget/Layouts/Listing/ListagemAgrupamento.xsl' = '9EC68D292479D660A83FA688C2DBB5963F93BD8BD2358B8221D42FC5CC4AF1DE'
}

function Write-Ok($m)    { Write-Host "  [OK] $m" -ForegroundColor Green }
function Write-Aviso($m) { Write-Host "  [!]  $m" -ForegroundColor Yellow }
function Stop-Script($m) { Write-Host ""; Write-Host "ERRO: $m" -ForegroundColor Red; Write-Host "Nenhuma alteracao pendente foi deixada pela metade."; exit 1 }

function Get-Sha([string]$p) {
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { return $null }
    (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash.ToUpperInvariant()
}
function Join-Rel([string]$root, [string]$rel) { Join-Path $root ($rel -replace '/', '\') }

# --- Localizar o Start ---
if (-not $PastaStart) {
    $candidatos = @('C:\Promob Start 2.0', 'C:\Promob\Promob Start 2.0', "$env:ProgramFiles\Promob\Promob Start 2.0",
                    "$env:ProgramFiles\Promob\Promob Start", "${env:ProgramFiles(x86)}\Promob\Promob Start 2.0") |
        Where-Object { $_ -and (Test-Path (Join-Path $_ 'Program\Bin\Promob5.exe')) -and (Test-Path (Join-Path $_ 'System\budget')) }
    $candidatos = @($candidatos | Select-Object -Unique)
    if ($candidatos.Count -eq 0) { Stop-Script "Promob Start nao encontrado. Rode de novo com -PastaStart `"<pasta do Start>`"." }
    if ($candidatos.Count -gt 1) { Stop-Script ("Mais de um Start encontrado: " + ($candidatos -join '; ') + ". Use -PastaStart.") }
    $PastaStart = $candidatos[0]
}
$PastaStart = (Resolve-Path -LiteralPath $PastaStart).Path.TrimEnd('\')
if (-not (Test-Path (Join-Path $PastaStart 'Program\Bin\Promob5.exe')) -or -not (Test-Path (Join-Path $PastaStart 'System\budget\SendTo'))) {
    Stop-Script "A pasta '$PastaStart' nao parece ser o Promob Start (falta Program\Bin\Promob5.exe ou System\budget\SendTo)."
}
if ($PastaStart -match 'Plus') { Stop-Script "A pasta '$PastaStart' parece ser do Promob Plus. Selecione a pasta do Start." }

# --- Elevacao: so pede administrador se a pasta do Start nao aceitar gravacao ---
if (-not $Verificar) {
    $teste = Join-Path $PastaStart ("System\budget\SendTo\.teste-gravacao-" + [guid]::NewGuid().ToString('N'))
    $podeGravar = $true
    try { [IO.File]::WriteAllText($teste, 'x'); Remove-Item -LiteralPath $teste -Force } catch { $podeGravar = $false }
    if (-not $podeGravar) {
        $admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
        if ($admin) { Stop-Script "Sem permissao de gravacao em $PastaStart, mesmo como administrador." }
        Write-Host "A pasta do Start exige administrador. Pedindo permissao..."
        $argList = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-NoExit', '-File', "`"$PSCommandPath`"", '-PastaStart', "`"$PastaStart`"")
        foreach ($k in $PSBoundParameters.Keys) {
            if ($k -eq 'PastaStart') { continue }
            $v = $PSBoundParameters[$k]
            if ($v -is [switch]) { if ($v) { $argList += "-$k" } } else { $argList += "-$k"; $argList += "`"$v`"" }
        }
        try { Start-Process powershell.exe -Verb RunAs -ArgumentList $argList | Out-Null } catch { Stop-Script "Permissao de administrador negada." }
        exit 0
    }
}

$Origem = Join-Path $PSScriptRoot 'arquivos'
$PastaBackups = Join-Path $PastaStart 'BackupExportadorXML'

Write-Host ""
Write-Host "Promob Start: $PastaStart"
Write-Host ""

# --- Modo verificar: so mostra o estado ---
if ($Verificar) {
    $iguais = 0
    foreach ($rel in $Arquivos.Keys) {
        $h = Get-Sha (Join-Rel $PastaStart $rel)
        if ($h -eq $Arquivos[$rel]) { Write-Ok "$rel (igual ao Start de referencia)"; $iguais++ }
        elseif ($null -eq $h)       { Write-Aviso "$rel (nao existe)" }
        else                        { Write-Aviso "$rel (diferente)" }
    }
    Write-Host ""
    if ($iguais -eq $Arquivos.Count) { Write-Host "Exportador XML instalado." -ForegroundColor Green } else { Write-Host "Exportador XML NAO esta igual ao de referencia." -ForegroundColor Yellow }
    exit 0
}

# --- Start precisa estar fechado ---
$abertos = @(Get-Process -ErrorAction SilentlyContinue | Where-Object {
    try { $_.Path -and $_.Path.StartsWith($PastaStart, [StringComparison]::OrdinalIgnoreCase) } catch { $false }
})
$abertos += @(Get-Process -Name 'Promob5' -ErrorAction SilentlyContinue)
if ($abertos.Count -gt 0) { Stop-Script "O Promob Start esta aberto. Salve o projeto, feche o Start e rode de novo." }

# ============================ DESFAZER ============================
if ($Desfazer) {
    if (-not $Backup) {
        $ultimo = Get-ChildItem -LiteralPath $PastaBackups -Directory -ErrorAction SilentlyContinue |
                  Where-Object { (Test-Path (Join-Path $_.FullName 'recibo.json')) -and
                                 -not (Test-Path (Join-Path $_.FullName 'DESFEITO.txt')) -and
                                 -not (Test-Path (Join-Path $_.FullName 'REVERTIDO.txt')) } |
                  Sort-Object Name | Select-Object -Last 1
        if (-not $ultimo) { Stop-Script "Nenhum backup pendente de desfazer em $PastaBackups." }
        $Backup = $ultimo.FullName
    }
    $recibo = Get-Content -LiteralPath (Join-Path $Backup 'recibo.json') -Raw | ConvertFrom-Json
    Write-Host "Desfazendo usando o backup: $Backup"

    # Nao sobrescrever algo que foi alterado depois da instalacao
    foreach ($f in $recibo.arquivos) {
        $atual = Get-Sha (Join-Rel $PastaStart $f.caminho)
        if ($atual -ne $f.depois -and -not $Forcar) {
            Stop-Script "$($f.caminho) foi modificado depois da instalacao. Desfazer interrompido para preserva-lo (use -Forcar para restaurar mesmo assim)."
        }
    }
    foreach ($f in $recibo.arquivos) {
        $dest = Join-Rel $PastaStart $f.caminho
        if ($f.existia) {
            $src = Join-Rel (Join-Path $Backup 'arquivos') $f.caminho
            if ((Get-Sha $src) -ne $f.antes) { Stop-Script "Backup de $($f.caminho) esta corrompido." }
            Copy-Item -LiteralPath $src -Destination $dest -Force
            if ((Get-Sha $dest) -ne $f.antes) { Stop-Script "Falha ao restaurar $($f.caminho)." }
            Write-Ok "$($f.caminho) restaurado"
        } elseif (Test-Path -LiteralPath $dest) {
            Remove-Item -LiteralPath $dest -Force
            Write-Ok "$($f.caminho) removido (nao existia antes)"
        }
    }
    Set-Content -LiteralPath (Join-Path $Backup 'DESFEITO.txt') -Value (Get-Date -Format s) -Encoding ASCII
    Write-Host ""
    Write-Host "Desfeito. Os arquivos voltaram ao estado anterior a instalacao." -ForegroundColor Green
    exit 0
}

# ============================ INSTALAR ============================
Write-Host "Conferindo os arquivos do pacote..."
foreach ($rel in $Arquivos.Keys) {
    $h = Get-Sha (Join-Rel $Origem $rel)
    if ($null -eq $h) { Stop-Script "Falta no pacote: arquivos\$rel" }
    if ($h -ne $Arquivos[$rel]) { Stop-Script "Hash diferente no pacote: arquivos\$rel. Baixe a pasta de novo (sem abrir/editar os arquivos)." }
    Write-Ok $rel
}

$plano = @()
foreach ($rel in $Arquivos.Keys) {
    $dest = Join-Rel $PastaStart $rel
    $plano += [pscustomobject]@{ caminho = $rel; destino = $dest; existia = (Test-Path -LiteralPath $dest); antes = (Get-Sha $dest); depois = $Arquivos[$rel] }
}
$mudar = @($plano | Where-Object { $_.antes -ne $_.depois })
Write-Host ""
if ($mudar.Count -eq 0) { Write-Host "Os 4 arquivos ja estao iguais. Nada a fazer." -ForegroundColor Green; exit 0 }

# Backup
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$PastaBackup = Join-Path $PastaBackups $stamp
Write-Host "Backup em: $PastaBackup"
foreach ($p in $mudar) {
    if ($p.existia) {
        $b = Join-Rel (Join-Path $PastaBackup 'arquivos') $p.caminho
        New-Item -ItemType Directory -Force -Path (Split-Path $b) | Out-Null
        Copy-Item -LiteralPath $p.destino -Destination $b -Force
        if ((Get-Sha $b) -ne $p.antes) { Stop-Script "Falha ao gravar backup de $($p.caminho)." }
    }
}
$recibo = [pscustomobject]@{
    tipo      = 'ExportadorXML'
    data      = (Get-Date -Format s)
    pastaStart = $PastaStart
    arquivos  = @($mudar | Select-Object caminho, existia, antes, depois)
}
$recibo | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $PastaBackup 'recibo.json') -Encoding UTF8

# Copia com reversao em caso de falha
$escritos = @()
try {
    foreach ($p in $mudar) {
        New-Item -ItemType Directory -Force -Path (Split-Path $p.destino) | Out-Null
        $escritos += $p
        Copy-Item -LiteralPath (Join-Rel $Origem $p.caminho) -Destination $p.destino -Force
        if ((Get-Sha $p.destino) -ne $p.depois) { throw "Hash diferente apos copiar $($p.caminho)." }
        Write-Ok "$($p.caminho) instalado"
    }
} catch {
    Write-Aviso "Falha: $($_.Exception.Message) Revertendo..."
    foreach ($p in $escritos) {
        try {
            if ($p.existia) { Copy-Item -LiteralPath (Join-Rel (Join-Path $PastaBackup 'arquivos') $p.caminho) -Destination $p.destino -Force }
            elseif (Test-Path -LiteralPath $p.destino) { Remove-Item -LiteralPath $p.destino -Force }
        } catch { Write-Aviso "Nao foi possivel reverter $($p.caminho): $($_.Exception.Message)" }
    }
    Set-Content -LiteralPath (Join-Path $PastaBackup 'REVERTIDO.txt') -Value (Get-Date -Format s) -Encoding ASCII
    Stop-Script "Instalacao revertida. Backup mantido em $PastaBackup."
}

Write-Host ""
Write-Host "Exportador XML instalado. Abra o Start e use Enviar para > Arquivo XML." -ForegroundColor Green
Write-Host "Para desfazer: powershell -ExecutionPolicy Bypass -File `"$PSCommandPath`" -Desfazer"
