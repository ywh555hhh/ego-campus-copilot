param(
    [string]$DestinationRoot = ""
)

$ErrorActionPreference = "Stop"
$skillSource = Split-Path -Parent $PSScriptRoot
$skillFile = Join-Path $skillSource "SKILL.md"

if (-not (Test-Path -LiteralPath $skillFile -PathType Leaf)) {
    throw "SKILL.md was not found next to this installer."
}

if ([string]::IsNullOrWhiteSpace($DestinationRoot)) {
    $codexHome = $env:CODEX_HOME
    if ([string]::IsNullOrWhiteSpace($codexHome)) {
        $codexHome = Join-Path -Path $HOME -ChildPath ".codex"
    }
    $DestinationRoot = Join-Path -Path $codexHome -ChildPath "skills"
}

$destination = Join-Path -Path $DestinationRoot -ChildPath "ego-campus-copilot"

if (Test-Path -LiteralPath $destination) {
    throw "Destination already exists: $destination. Remove or move it first, then rerun the installer."
}

New-Item -ItemType Directory -Path $DestinationRoot -Force | Out-Null
Copy-Item -LiteralPath $skillSource -Destination $DestinationRoot -Recurse

Write-Host "Installed ego-campus-copilot to $destination"
