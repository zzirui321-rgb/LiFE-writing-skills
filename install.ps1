<#
Install the LiFE Writing skills into the skill folders of one or more AI agents (Windows).

  .\install.ps1                         install for every agent found on this computer
  .\install.ps1 codex antigravity       install for the agents you name
  .\install.ps1 all                     install for every agent in the list below
  .\install.ps1 -Link codex             junction instead of copy (stays in sync with git pull)
  .\install.ps1 -Uninstall codex        remove the life-* skills from those agents
  .\install.ps1 -List                   show the agents and their skill folders

If PowerShell blocks the script, run it once with:
  powershell -ExecutionPolicy Bypass -File .\install.ps1

Only folders named life-* are created or removed. Nothing else is touched.
#>
[CmdletBinding(PositionalBinding = $false)]
param(
  [switch]$Link,
  [switch]$Uninstall,
  [switch]$List,
  [string]$HomeDir = $HOME,
  [Parameter(ValueFromRemainingArguments = $true)][string[]]$Agents
)
$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot 'skills'
$h = $HomeDir

# agent, skill folder, folder whose presence means the agent is installed
$table = @(
  [pscustomobject]@{ Name = 'claude'; Dir = "$h\.claude\skills"; Marker = "$h\.claude" },
  [pscustomobject]@{ Name = 'codex'; Dir = "$h\.agents\skills"; Marker = "$h\.codex" },
  [pscustomobject]@{ Name = 'antigravity'; Dir = "$h\.gemini\config\skills"; Marker = "$h\.gemini\antigravity" },
  [pscustomobject]@{ Name = 'gemini'; Dir = "$h\.agents\skills"; Marker = "$h\.gemini" },
  [pscustomobject]@{ Name = 'cursor'; Dir = "$h\.cursor\skills"; Marker = "$h\.cursor" },
  [pscustomobject]@{ Name = 'copilot'; Dir = "$h\.copilot\skills"; Marker = "$h\.copilot" },
  [pscustomobject]@{ Name = 'opencode'; Dir = "$h\.config\opencode\skills"; Marker = "$h\.config\opencode" },
  [pscustomobject]@{ Name = 'windsurf'; Dir = "$h\.codeium\windsurf\skills"; Marker = "$h\.codeium\windsurf" },
  [pscustomobject]@{ Name = 'trae'; Dir = "$h\.trae\skills"; Marker = "$h\.trae" },
  [pscustomobject]@{ Name = 'trae-cn'; Dir = "$h\.trae-cn\skills"; Marker = "$h\.trae-cn" },
  [pscustomobject]@{ Name = 'qwen'; Dir = "$h\.qwen\skills"; Marker = "$h\.qwen" },
  [pscustomobject]@{ Name = 'kiro'; Dir = "$h\.kiro\skills"; Marker = "$h\.kiro" },
  [pscustomobject]@{ Name = 'qoder'; Dir = "$h\.qoder\skills"; Marker = "$h\.qoder" },
  [pscustomobject]@{ Name = 'codebuddy'; Dir = "$h\.codebuddy\skills"; Marker = "$h\.codebuddy" },
  [pscustomobject]@{ Name = 'universal'; Dir = "$h\.agents\skills"; Marker = $null }
)

if ($List) {
  $table | ForEach-Object { '{0,-12} {1}' -f $_.Name, $_.Dir }
  return
}

$names = $table | ForEach-Object { $_.Name }
foreach ($a in $Agents) {
  if ($a -ne 'all' -and $names -notcontains $a) { throw "Unknown agent: $a (see -List)" }
}

if (-not $Agents) {
  $targets = @($table | Where-Object { $_.Marker -and (Test-Path $_.Marker) })
} elseif ($Agents -contains 'all') {
  $targets = @($table)
} else {
  $targets = @($table | Where-Object { $Agents -contains $_.Name })
}
if ($targets.Count -eq 0) {
  Write-Host 'No supported agent found. Name one, for example: .\install.ps1 codex   (see -List)'
  exit 1
}

# Remove a folder or a link. A junction or symlink is removed without touching what it points to.
function Remove-SkillFolder([string]$Path) {
  $item = Get-Item -LiteralPath $Path -Force
  if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { [IO.Directory]::Delete($Path, $false) }
  else { Remove-Item -LiteralPath $Path -Recurse -Force }
}

$skills = @(Get-ChildItem -LiteralPath $src -Directory -Filter 'life-*')
$seen = @{}
foreach ($t in $targets) {
  $name, $dir = $t.Name, $t.Dir
  if ($seen.ContainsKey($dir)) { Write-Host "* ${name}: same folder as above ($dir)"; continue }
  $seen[$dir] = $true

  if ($Uninstall) {
    $n = 0
    if (Test-Path -LiteralPath $dir) {
      Get-ChildItem -LiteralPath $dir -Force -Filter 'life-*' | ForEach-Object { Remove-SkillFolder $_.FullName; $n++ }
    }
    Write-Host "* ${name}: removed $n skill(s) from $dir"
    continue
  }

  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  foreach ($s in $skills) {
    $dest = Join-Path $dir $s.Name
    if (Test-Path -LiteralPath $dest) {
      $item = Get-Item -LiteralPath $dest -Force
      $isLink = [bool]($item.Attributes -band [IO.FileAttributes]::ReparsePoint)
      if (-not $isLink -and ((Resolve-Path -LiteralPath $dest).Path -eq $s.FullName)) { continue }
      Remove-SkillFolder $dest
    }
    if ($Link) {
      cmd /c mklink /J "$dest" "$($s.FullName)" | Out-Null
    } else {
      Copy-Item -LiteralPath $s.FullName -Destination $dest -Recurse
      $evals = Join-Path $dest 'evals'   # test cases are not needed at run time
      if (Test-Path -LiteralPath $evals) { Remove-Item -LiteralPath $evals -Recurse -Force }
    }
  }
  $how = if ($Link) { 'junction' } else { 'copy' }
  Write-Host "* ${name}: installed $($skills.Count) skills in $dir ($how)"
}
if (-not $Uninstall) { Write-Host 'Done. Restart the agent so it picks up the new skills.' }
