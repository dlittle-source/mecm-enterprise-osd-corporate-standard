$ErrorActionPreference = "Stop"

$Source = Join-Path $PSScriptRoot "Corporate.jpg"
$Destination = "C:\ProgramData\Corporate\Branding"

New-Item -Path $Destination -ItemType Directory -Force | Out-Null

Copy-Item -Path $Source -Destination "$Destination\Corporate.jpg" -Force

Write-Output "Corporate branding installed successfully."
