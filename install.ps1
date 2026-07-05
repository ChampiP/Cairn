# install.ps1 — Instala o actualiza el harness SDD en el proyecto actual.
# Equivalente nativo de install.sh para Windows sin Git Bash.
#
# Uso:
#   .\install.ps1 -Local C:\ruta\al\repo\harness-sdd
#   .\install.ps1 -Repo usuario/harness-sdd [-Ref main]
#   .\install.ps1 -Update [-Local ... | -Repo ...]

# Repo por defecto: permite `irm .../install.ps1 | iex` sin argumentos
# (estilo Spec Kit). Se puede sobrescribir con -Repo/-Ref o -Local.
param(
  [string]$Local = "",
  [string]$Repo = "",
  [string]$Ref = "",
  [string]$Dir = (Get-Location).Path,
  [switch]$Update
)

$DefaultRepo = "TU-USUARIO/TU-REPO"
$DefaultRef = "main"

$ErrorActionPreference = "Stop"
$Mode = if ($Update) { "update" } else { "install" }

if ($Local -eq "" -and $Repo -eq "") {
  $Repo = $DefaultRepo
  if ($Ref -eq "") { $Ref = $DefaultRef }
  if ($Repo -like "TU-USUARIO/*") {
    Write-Host "[WARN]  Usando el repo por defecto de ejemplo ($Repo). Pasa -Repo <usuario/repo> o -Local <ruta>." -ForegroundColor Yellow
  }
}
if ($Ref -eq "") { $Ref = $DefaultRef }

function Ok($msg)   { Write-Host "[OK]    $msg" -ForegroundColor Green }
function Info($msg) { Write-Host "         $msg" }
function Warn($msg) { Write-Host "[WARN]  $msg" -ForegroundColor Yellow }
function Fail($msg) { Write-Host "[FAIL]  $msg" -ForegroundColor Red; exit 1 }

# ── 1. Resolver el origen ──
$WorkDir = $null
try {
  if ($Local -ne "") {
    $Src = $Local
    if (-not (Test-Path (Join-Path $Src "harness"))) { Fail "No se encontró harness/ en $Src" }
  } elseif ($Repo -ne "") {
    $WorkDir = Join-Path ([System.IO.Path]::GetTempPath()) ("harness-install-" + [System.Guid]::NewGuid())
    New-Item -ItemType Directory -Path $WorkDir -Force | Out-Null
    $Url = "https://codeload.github.com/$Repo/tar.gz/refs/heads/$Ref"
    $TarPath = Join-Path $WorkDir "src.tar.gz"
    Info "Descargando $Url"
    Invoke-WebRequest -Uri $Url -OutFile $TarPath -UseBasicParsing
    tar -xzf $TarPath -C $WorkDir
    $Src = (Get-ChildItem -Path $WorkDir -Directory | Select-Object -First 1).FullName
    if (-not (Test-Path (Join-Path $Src "harness"))) { Fail "El tarball descargado no contiene harness/" }
  } else {
    Fail "Especifica -Local <ruta> o -Repo <usuario/repo> [-Ref <rama>]"
  }

  Write-Host "── Instalando harness SDD (modo: $Mode) ──────────────"
  Info "Origen: $Src"
  Info "Destino: $Dir"

  # ── 2. Rutas del MOTOR ──
  $EnginePaths = @(
    "harness/README.md", "harness/constitution.md",
    "harness/agents", "harness/workflows", "harness/templates", "harness/scripts",
    ".claude/agents", ".claude/skills", ".opencode", ".codex"
  )

  # ── 3. Rutas de DATOS (solo si faltan) ──
  $DataPaths = @(
    "harness/project-profile.md", "harness/feature-list.json",
    "harness/state/current.md", "harness/state/handoff.md",
    "harness/progress/project-status.md", "harness/progress/history.md",
    "harness/decisions", "harness/specs"
  )

  $RootWrappers = @("CLAUDE.md", "AGENTS.md")

  function Copy-RelPath($rel) {
    $from = Join-Path $Src $rel
    $to = Join-Path $Dir $rel
    if (-not (Test-Path $from)) { Warn "No existe en el origen: $rel (se omite)"; return }
    $toParent = Split-Path $to -Parent
    if ($toParent -and -not (Test-Path $toParent)) { New-Item -ItemType Directory -Path $toParent -Force | Out-Null }
    if (Test-Path $to) { Remove-Item -Recurse -Force $to }
    Copy-Item -Recurse -Force $from $to
    Ok $rel
  }

  Write-Host ""
  Write-Host "── Motor (agentes, workflows, templates, scripts, adaptadores) ──"
  foreach ($p in $EnginePaths) { Copy-RelPath $p }

  Write-Host ""
  Write-Host "── Wrappers de raíz ──────────────────────────────────"
  foreach ($w in $RootWrappers) {
    $from = Join-Path $Src $w
    $to = Join-Path $Dir $w
    if (-not (Test-Path $to)) {
      Copy-Item -Force $from $to; Ok "$w (creado)"
    } elseif ((Get-Content $to -Raw) -match "harness/constitution\.md") {
      Copy-Item -Force $from $to; Ok "$w (actualizado — ya era del harness)"
    } else {
      Copy-Item -Force $from "$to.harness-suggested"
      Warn "$w ya existe y no es del harness. Propuesta guardada en $w.harness-suggested — fusiónalo a mano."
    }
  }

  if ($Mode -eq "install") {
    Write-Host ""
    Write-Host "── Datos del proyecto (solo si faltan) ───────────────"
    foreach ($p in $DataPaths) {
      $to = Join-Path $Dir $p
      if (Test-Path $to) { Warn "$p ya existe, se conserva sin tocar" }
      else { Copy-RelPath $p }
    }
  } else {
    Info "Modo -Update: no se tocan project-profile.md, feature-list.json, specs/, decisions/, state/, progress/"
  }

  Write-Host ""
  $VersionFile = Join-Path $Dir "harness/VERSION"
  $SourceLabel = if ($Local -ne "") { $Local } else { $Repo }
  "$Ref@$(Get-Date -Format s) desde $SourceLabel" | Set-Content $VersionFile
  Ok "harness/VERSION actualizado"

  Write-Host ""
  Write-Host "Nota: harness/scripts/*.sh requieren bash (Git Bash o WSL) para ejecutarse." -ForegroundColor Yellow

  Write-Host ""
  Ok "Instalación completa."
  Info "Siguiente paso: abre el proyecto con tu agente y pide /sdd-adopt (o 'adopta el harness')."
}
finally {
  if ($WorkDir -and (Test-Path $WorkDir)) { Remove-Item -Recurse -Force $WorkDir }
}
