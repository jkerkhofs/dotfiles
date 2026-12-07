#Requires -Version 7.4
# -Yes (-y): answer the [Y/n] prompts with Yes and update all packages without the pickers
param([switch] $FromProfile, [Alias('y')][switch] $Yes)

$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot
# script scope: read by the update phases in UpdatePhases.ps1
$script:assumeYes = $Yes.IsPresent
. "$repoRoot\powershell\Setup.ps1"
. "$repoRoot\powershell\Updates.ps1"
. "$repoRoot\powershell\UpdatePhases.ps1"

Write-Host "Updating dotfiles tooling from '$repoRoot'" -ForegroundColor Cyan
$success = Invoke-SetupPhase 'Update' $updatePhases
if ($FromProfile)
{
    $global:LASTEXITCODE = $success ? 0 : 1
}
elseif (!$success)
{
    exit 1
}
