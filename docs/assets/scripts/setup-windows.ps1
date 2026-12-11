# ============================================================
# setup-windows.ps1 (APPLIED-PYTHON/SETUP)
# ============================================================
# Updated: 2026-12-11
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
#         Review the results.
#         Mark successfully completed steps in the Setup guide.
#
#      E: Exit
#         Press Enter when prompted.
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
$results = New-Object System.Collections.Generic.List[object]
$originalPath = $env:Path

# Record a successful step or a failure with diagnostic details.
function Add-Result($step, $status, $message) {
    $results.Add([pscustomobject]@{
        Step = $step
        Status = $status
        Message = $message
    })
}

# Keep the terminal open until the user has reviewed the results.
function Pause-ForReview {
    Write-Host ''
    Read-Host 'Press `Enter` to close this terminal' | Out-Null
}

# Installers may update the registry without updating this process.
function Refresh-Path {
    $paths = @(
        [Environment]::GetEnvironmentVariable('Path', 'Machine'),
        [Environment]::GetEnvironmentVariable('Path', 'User'),
        $originalPath
    )
    $env:Path = (($paths -join ';') -split ';' |
        Where-Object { $_ } |
        ForEach-Object { [Environment]::ExpandEnvironmentVariables($_) } |
        Select-Object -Unique) -join ';'
}

# Verify that a tool is available and responds to --version.
function Get-Version($name) {
    try {
        $cmd = Get-Command $name -CommandType Application -ErrorAction Stop |
            Select-Object -First 1
        $output = & $cmd.Source --version 2>&1
        if ($LASTEXITCODE -eq 0 -and $output) {
            return (($output | Select-Object -First 1).ToString().Trim())
        }
    } catch { }
    return $null
}

# Install a tool using Windows Package Manager.
function Install-WithWinGet($id, $userOnly) {
    if (-not (Get-Command winget -CommandType Application -ErrorAction SilentlyContinue)) {
        throw 'WinGet is unavailable. Install manually using the Setup guide.'
    }

    $options = @('install', '--id', $id, '--exact', '--source', 'winget')
    if ($userOnly) {
        $options += @('--scope', 'user')
    }

    # Leave agreement and elevation prompts visible to the user.
    & winget @options
    if ($LASTEXITCODE -ne 0) {
        throw "WinGet returned exit code $LASTEXITCODE."
    }
}

# Preserve working installations.
# Install only when the tool is unavailable, then verify again.
function Install-Tool($step, $name, $label, [scriptblock]$installer) {
    try {
        Refresh-Path
        $version = Get-Version $name

        if (-not $version) {
            Write-Host "Installing $label..."
            & $installer
            Refresh-Path
            $version = Get-Version $name
        }

        if (-not $version) {
            throw "$name --version did not succeed. Complete or verify installation in a new terminal."
        }

        Add-Result $step 'PASS' "$label is installed successfully."
    } catch {
        Add-Result $step 'CHECK' "$label installation needs attention. $($_.Exception.Message)"
    }
}

# Require a regular user terminal.
Write-Host ''
Write-Host 'Applied Python Setup'
Write-Host ''

$principal = New-Object Security.Principal.WindowsPrincipal(
    [Security.Principal.WindowsIdentity]::GetCurrent()
)

if ($principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host 'Close this administrator terminal. Open regular PowerShell and run the script again.' -ForegroundColor Yellow
    Pause-ForReview
    exit 1
}

Write-Host 'Preparing your computer...'

# ------------------------------------------------------------
# === Create the Repos folder. ===
# ------------------------------------------------------------

try {
    $repos = Join-Path $HOME 'Repos'
    New-Item -ItemType Directory -Path $repos -Force | Out-Null
    $folder = Get-Item -LiteralPath $repos

    if ($folder.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw 'Repos is a link or junction. Verify that it is not synced.'
    }

    foreach ($sync in @($env:OneDrive, $env:OneDriveCommercial, $env:OneDriveConsumer)) {
        if ($sync -and ($repos.TrimEnd('\') + '\').StartsWith(
            ($sync.TrimEnd('\') + '\'),
            [StringComparison]::OrdinalIgnoreCase
        )) {
            throw 'Repos is inside a OneDrive folder.'
        }
    }

    # Verify that the folder is writable.
    $probe = Join-Path $repos ('.setup-test-' + [guid]::NewGuid().ToString())
    try {
        [IO.File]::WriteAllText($probe, '')
    } finally {
        if (Test-Path -LiteralPath $probe) {
            Remove-Item -LiteralPath $probe -Force
        }
    }

    Add-Result 2 'PASS' 'Repos folder is ready.'
} catch {
    Add-Result 2 'CHECK' "Repos folder needs attention. $($_.Exception.Message)"
}

# ------------------------------------------------------------
# === Enable file extensions and hidden files. ===
# ------------------------------------------------------------

$explorer = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
$settingErrors = @()

foreach ($setting in @(
    @{Name = 'HideFileExt'; Value = 0; Label = 'File extensions'},
    @{Name = 'Hidden'; Value = 1; Label = 'Hidden files and folders'}
)) {
    try {
        if (-not (Test-Path -LiteralPath $explorer)) {
            New-Item -Path $explorer -Force | Out-Null
        }

        New-ItemProperty -Path $explorer `
            -Name $setting.Name `
            -Value $setting.Value `
            -PropertyType DWord `
            -Force | Out-Null

        # Verify that the setting persisted.
        if ((Get-ItemProperty -Path $explorer -Name $setting.Name).($setting.Name) -ne $setting.Value) {
            throw 'Setting did not persist.'
        }
    } catch {
        $settingErrors += "$($setting.Label): $($_.Exception.Message)"
    }
}

# Report a single result for both File Explorer settings.
if ($settingErrors.Count -eq 0) {
    Add-Result 3 'PASS' 'File extensions and hidden files are enabled.'
} else {
    Add-Result 3 'CHECK' ($settingErrors -join '; ')
}

# ------------------------------------------------------------
# === Install Git, VS Code, and uv. ===
# ------------------------------------------------------------

Install-Tool 4 'git' 'Git' {
    Install-WithWinGet 'Git.Git' $false
}

Install-Tool 5 'code' 'VS Code' {
    Install-WithWinGet 'Microsoft.VisualStudioCode' $true
}

Install-Tool 6 'uv' 'uv' {
    # Download only from Astral.
    # Use the official standalone installer in a child process.
    $installer = Join-Path ([IO.Path]::GetTempPath()) (
        'ap-uv-' + [guid]::NewGuid().ToString() + '.ps1'
    )

    try {
        Invoke-WebRequest -UseBasicParsing `
            -Uri 'https://astral.sh/uv/install.ps1' `
            -OutFile $installer

        Unblock-File -LiteralPath $installer

        & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $installer

        if ($LASTEXITCODE -ne 0) {
            throw "Astral installer returned exit code $LASTEXITCODE."
        }
    } finally {
        if (Test-Path -LiteralPath $installer) {
            Remove-Item -LiteralPath $installer -Force
        }
    }
}

# ------------------------------------------------------------
# === Report results. ===
# ------------------------------------------------------------

$completed = @($results | Where-Object Status -eq 'PASS')
$failures = @($results | Where-Object Status -ne 'PASS')

Write-Host ''
Write-Host '============================================================'
Write-Host 'APPLIED PYTHON SETUP RESULTS'
Write-Host '============================================================'

if ($completed.Count -gt 0) {
    Write-Host ''
    Write-Host 'Congratulations! You can mark these steps complete in the Setup guide:'

    foreach ($r in $completed) {
        Write-Host "  Step $($r.Step). $($r.Message)" -ForegroundColor Green
    }
}

if ($failures.Count -gt 0) {
    Write-Host ''
    Write-Host 'These steps still need attention:' -ForegroundColor Yellow

    foreach ($r in $failures) {
        Write-Host "  Step $($r.Step). $($r.Message)" -ForegroundColor Yellow
    }

    Write-Host ''
    Write-Host 'Use the Setup guide to complete these steps.'
}

# Preserve the existing Smart App Control advisory.
try {
    $sac = (Get-ItemProperty `
        'HKLM:\SYSTEM\CurrentControlSet\Control\CI\Policy' `
        -ErrorAction SilentlyContinue).VerifiedAndReputablePolicyState

    if ($sac -in 1, 2) {
        Write-Host ''
        Write-Host 'NOTE: Smart App Control may affect later projects. See the Setup guide.' -ForegroundColor Yellow
    }
} catch {
    Write-Host ''
    Write-Host 'NOTE: For Smart App Control guidance, see the Setup guide.'
}

Write-Host ''
Write-Host '============================================================'
Write-Host ''
Write-Host 'Reopen `File Explorer` to see updated settings.'
Write-Host 'If needed, sign out of Windows and back in.'
Write-Host ''
Write-Host 'Return to the `Setup` guide linked below to continue your setup and'
Write-Host 'configure Git with your user.name and user.email:'
Write-Host ''
Write-Host $base

Pause-ForReview

Write-Host 'Close your terminal and VS Code if open.'

if ($failures.Count -gt 0) {
    exit 1
}

exit 0
