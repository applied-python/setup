# ============================================================
# setup-windows.ps1 (APPLIED-PYTHON/SETUP)
# ============================================================
# Updated: 2026-12-09
# FOR: Windows (PowerShell 5.1 or later).
#
# WHAT: Prepares a computer for professional Python projects.
#       Performs install steps of the Applied Python Setup guide.
#
# GUIDE: https://applied-python.github.io/setup/
#
# HOW: Download this script and save it in Downloads.
#      If saved elsewhere, adjust the paths below.
#      Review the script before running it.
#
#      P: Permission
#         Press the Windows key, type PowerShell, and press Enter.
#         Run each command in a regular (not administrator) terminal:
#
#         Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
#         Unblock-File -LiteralPath "$HOME/Downloads/setup-windows.ps1"
#
#      A: Act
#         In the same terminal, run:
#
#         & "$HOME/Downloads/setup-windows.ps1"
#
#         Respond to installation and administrator approval prompts.
#
#      V: Verify
#         Review the results and follow any troubleshooting links.
#         Mark successfully verified steps complete in the guide.
#
#      E: Exit
#         Close all terminal windows and VS Code if open.
#         Return to the guide to finish your setup.
#
# OBS: Preserves existing working tool installations.
# OBS: Safe to rerun after partial completion.
# OBS: Does not configure global Git settings.
# OBS: Some installations may require administrator approval.
# OBS: The execution policy change applies only to this session.
# ============================================================

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$base = 'https://applied-python.github.io/setup/'
$started = Get-Date
$results = New-Object System.Collections.Generic.List[object]
$originalPath = $env:Path

function Add-Result($step, $status, $message, $page) {
    $results.Add([pscustomobject]@{Step=$step; Status=$status; Message=$message; Page=$page})
}
function Refresh-Path {
    # Installers may update the registry without updating this process.
    $paths = @([Environment]::GetEnvironmentVariable('Path','Machine'),
        [Environment]::GetEnvironmentVariable('Path','User'), $originalPath)
    $env:Path = (($paths -join ';') -split ';' | Where-Object { $_ } |
        ForEach-Object { [Environment]::ExpandEnvironmentVariables($_) } |
        Select-Object -Unique) -join ';'
}
function Get-Version($name) {
    try {
        $cmd = Get-Command $name -CommandType Application -ErrorAction Stop | Select-Object -First 1
        $output = & $cmd.Source --version 2>&1
        if ($LASTEXITCODE -eq 0 -and $output) {
            return (($output | Select-Object -First 1).ToString().Trim())
        }
    } catch { }
    return $null
}
function Install-WithWinGet($id, $userOnly) {
    if (-not (Get-Command winget -CommandType Application -ErrorAction SilentlyContinue)) {
        throw 'WinGet is unavailable. Install manually using the guide below.'
    }
    $options = @('install','--id',$id,'--exact','--source','winget')
    if ($userOnly) { $options += @('--scope','user') }
    # Leave agreement and elevation prompts visible to the user.
    & winget @options
    if ($LASTEXITCODE -ne 0) { throw "WinGet returned exit code $LASTEXITCODE." }
}
function Install-Tool($step, $name, $label, $page, [scriptblock]$installer) {
    Write-Host "`nStep ${step}: $label"
    try {
        Refresh-Path
        $version = Get-Version $name
        if (-not $version) {
            & $installer
            Refresh-Path
            $version = Get-Version $name
        }
        if (-not $version) { throw "$name --version did not succeed. Complete or verify installation in a new terminal." }
        Add-Result $step 'PASS' "$label available: $version" $page
    } catch {
        Add-Result $step 'CHECK' "$label - $($_.Exception.Message)" $page
    }
}

Write-Host 'Applied Python: optional setup, install steps'
$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if ($principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host 'Close this administrator terminal. Open regular PowerShell and run the script again.'
    exit 1
}

Write-Host "`nStep 2: Create Repos folder"
try {
    $repos = Join-Path $HOME 'Repos'
    New-Item -ItemType Directory -Path $repos -Force | Out-Null
    $folder = Get-Item -LiteralPath $repos
    if ($folder.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Repos is a link or junction. Verify that it is not synced.' }
    foreach ($sync in @($env:OneDrive,$env:OneDriveCommercial,$env:OneDriveConsumer)) {
        if ($sync -and ($repos.TrimEnd('\') + '\').StartsWith(($sync.TrimEnd('\') + '\'), [StringComparison]::OrdinalIgnoreCase)) { throw 'Repos is inside a OneDrive folder.' }
    }
    $probe = Join-Path $repos ('.setup-test-' + [guid]::NewGuid().ToString())
    try { [IO.File]::WriteAllText($probe,'') } finally { if (Test-Path -LiteralPath $probe) { Remove-Item -LiteralPath $probe -Force } }
    Add-Result 2 'PASS' "Repos exists and is writable: $repos" 'create-repos-folder/'
} catch { Add-Result 2 'CHECK' $_.Exception.Message 'create-repos-folder/' }

Write-Host "`nStep 3: Show file extensions and hidden files"
$explorer = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
foreach ($setting in @(@{Name='HideFileExt'; Value=0; Label='File extensions'}, @{Name='Hidden'; Value=1; Label='Hidden files and folders'})) {
    try {
        if (-not (Test-Path -LiteralPath $explorer)) { New-Item -Path $explorer -Force | Out-Null }
        New-ItemProperty -Path $explorer -Name $setting.Name -Value $setting.Value -PropertyType DWord -Force | Out-Null
        if ((Get-ItemProperty -Path $explorer -Name $setting.Name).($setting.Name) -ne $setting.Value) { throw 'Setting did not persist.' }
        Add-Result 3 'CHECK' "$($setting.Label) enabled in Explorer settings. Confirm in File Explorer." 'view-hidden-files-and-extensions/'
    } catch { Add-Result 3 'CHECK' "$($setting.Label) - $($_.Exception.Message)" 'view-hidden-files-and-extensions/' }
}
Write-Host 'Reopen File Explorer to see updated settings. If needed, sign out and back in.'

Install-Tool 4 'git' 'Git' 'install-git/' { Install-WithWinGet 'Git.Git' $false }
Install-Tool 5 'code' 'VS Code' 'install-vscode/' { Install-WithWinGet 'Microsoft.VisualStudioCode' $true }
Install-Tool 6 'uv' 'uv' 'install-uv/' {
    # Download only from Astral. Use the official standalone installer in a child process.
    $installer = Join-Path ([IO.Path]::GetTempPath()) ('ap-uv-' + [guid]::NewGuid().ToString() + '.ps1')
    try {
        Invoke-WebRequest -UseBasicParsing -Uri 'https://astral.sh/uv/install.ps1' -OutFile $installer
        Unblock-File -LiteralPath $installer
        & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $installer
        if ($LASTEXITCODE -ne 0) { throw "Astral installer returned exit code $LASTEXITCODE." }
    } finally { if (Test-Path -LiteralPath $installer) { Remove-Item -LiteralPath $installer -Force } }
}

Write-Host "`nSETUP RESULTS"
foreach ($r in $results) {
    Write-Host "[$($r.Status)] Step $($r.Step): $($r.Message)"
    if ($r.Status -ne 'PASS') { Write-Host "        $base$($r.Page)" }
}
try {
    $sac = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\CI\Policy' -ErrorAction SilentlyContinue).VerifiedAndReputablePolicyState
    if ($sac -in 1,2) { Write-Host "NOTE: Smart App Control may affect later projects. See ${base}windows-smart-app-control/" }
} catch { Write-Host "NOTE: For Smart App Control guidance, see ${base}windows-smart-app-control/" }
Write-Host "`nElapsed: $([int]((Get-Date) - $started).TotalSeconds) seconds."
Write-Host 'Close your terminal and VS Code if open. Return to the Setup guide.'
Write-Host "Configure Git separately: ${base}configure-git/"
Write-Host $base

Write-Host ''
Read-Host 'Press Enter when you have finished reviewing the results' | Out-Null

if ($results | Where-Object Status -ne 'PASS') { exit 1 }
exit 0
