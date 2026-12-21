$ErrorActionPreference = 'Stop'
$git = Get-Command git.exe -ErrorAction Stop
$bash = Join-Path (Split-Path (Split-Path $git.Source)) 'bin\bash.exe'
if (!(Test-Path $bash)) { throw 'Git Bash not found; install Git for Windows or use the official Agency Agents app.' }
$root = Join-Path $env:LOCALAPPDATA 'PersonalAIOS'
New-Item -ItemType Directory -Force -Path $root | Out-Null
$src = Join-Path $root 'agency-agents'
if (!(Test-Path $src)) {
  & $git.Source clone https://github.com/msitarzewski/agency-agents.git $src
  if ($LASTEXITCODE -ne 0) { throw 'Clone failed' }
}
$origin = & $git.Source -C $src remote get-url origin
if ($LASTEXITCODE -ne 0 -or $origin -ne 'https://github.com/msitarzewski/agency-agents.git') { throw 'Unexpected source repository' }
& $git.Source -C $src rev-parse HEAD
Write-Host 'Review upstream scripts in' $src
if ((Read-Host 'Run reviewed upstream converter? Type YES') -cne 'YES') { return }
Push-Location $src
try {
  & $bash ./scripts/convert.sh --tool codex
  if ($LASTEXITCODE -ne 0) { throw 'Conversion failed' }
} finally { Pop-Location }
$files = @(Get-ChildItem (Join-Path $src 'integrations\codex\agents') -Filter '*.toml' -File)
if (!$files.Count) { throw 'No generated agents found' }
$homeDir = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$dest = Join-Path $homeDir 'agents'
New-Item -ItemType Directory -Force -Path $dest | Out-Null
$added = 0; $skipped = 0
foreach ($file in $files) {
  $target = Join-Path $dest $file.Name
  if (Test-Path $target) { $skipped++; continue }
  Copy-Item -LiteralPath $file.FullName -Destination $target -ErrorAction Stop
  if ((Get-FileHash $target).Hash -ne (Get-FileHash $file.FullName).Hash) { throw 'Copy verification failed' }
  $added++
}
Write-Host "Generated: $($files.Count); added and verified: $added; existing skipped: $skipped"
Write-Host 'Restart Codex and verify agent discovery. No existing files overwritten.'
