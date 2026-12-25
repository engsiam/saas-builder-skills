# SaaS Builder Skills installer (Windows) — usage: .\install.ps1 [claude|codex]
param([string]$Target = "claude")
switch ($Target) {
  "claude" { $Dest = Join-Path $HOME ".claude\skills" }
  "codex"  { $Dest = Join-Path $HOME ".agents\skills" }
  default  { Write-Host "Usage: .\install.ps1 [claude|codex]"; exit 1 }
}
$Src = Join-Path $PSScriptRoot "skills"
New-Item -ItemType Directory -Force -Path $Dest | Out-Null
Get-ChildItem $Src -Directory | ForEach-Object {
  $existing = Join-Path $Dest $_.Name
  if (Test-Path $existing) {
    $backup = "$existing.bak-$(Get-Date -Format yyyyMMddHHmmss)"
    Write-Host "Backing up existing $($_.Name) -> $backup"
    Move-Item $existing $backup
  }
  Copy-Item $_.FullName $existing -Recurse
  Write-Host "Installed $($_.Name)"
}
Write-Host "Done. Skills installed to $Dest - restart your agent session to pick them up."
