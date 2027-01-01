#!/bin/bash
# ============================================================
# setup-mac.sh (PROFESSIONAL-ANALYTICS/SETUP)
# ============================================================
# Updated: 2027-01-01
# FOR: macOS (Intel or Apple Silicon).
#      Compatible with macOS system Bash 3.2.
#
# WHAT: Prepares a computer for professional Python projects.
#       Performs install steps of the Professional Analytics Setup guide.
#
# GUIDE: https://professional-analytics.github.io/setup/
#
# HOW: Download this script and save it in Downloads.
#      If saved elsewhere, adjust the paths below.
#      Review the script before running it.
#
#      P: Permission
#         Press Cmd + Space, type Terminal, and press Return.
#         Run:
#
#         chmod u+x "$HOME/Downloads/setup-mac.sh"
#
#      A: Act
#         In the same terminal, run:
#
#         "$HOME/Downloads/setup-mac.sh"
#
#         Respond to installation and administrator approval prompts.
#
#      V: Verify
#         Review the results.
#         Mark successfully completed steps in the Setup guide.
#
#      E: Exit
#         Press Return when prompted.
#         Quit Terminal (Cmd + Q) and VS Code if open.
#         Return to the guide to finish your setup.
#
# OBS: Preserves existing working tool installations.
# OBS: Safe to rerun after partial completion.
# OBS: Does not configure global Git settings.
# OBS: Some installations may require administrator approval.
# OBS: Do not run the entire script with sudo.
# ============================================================

set -o pipefail
base='https://professional-analytics.github.io/setup/'
completed=()
failures=()
needs_check=0
export PATH="$PATH:$HOME/.local/bin:/usr/local/bin:/opt/homebrew/bin"

# Record a successful step or a failure with diagnostic details.
report() {
    local status="$1" step="$2" message="$3"

    if [ "$status" = PASS ]; then
        completed+=("  Step $step. $message")
    else
        failures+=("  Step $step. $message")
        needs_check=1
    fi
}

# Keep the terminal open until the user has reviewed the results.
pause_for_review() {
    if [ -t 0 ]; then
        printf '\n'
        read -r -p 'Press `Return`, then quit Terminal' answer
    fi
}

# Verify that a tool is available and responds to --version.
version() {
    "$1" --version 2>/dev/null | sed -n '1p'
}

# Require a regular user terminal.
printf '\nProfessional Analytics Setup\n\n'

if [ "$(uname -s)" != Darwin ] || [ "$(id -u)" -eq 0 ]; then
    echo 'Run this script on macOS in a regular user terminal, not with sudo.'
    pause_for_review
    exit 1
fi

work=$(mktemp -d "${TMPDIR:-/tmp}/ap-setup.XXXXXXXX") || exit 1
trap 'rm -rf -- "$work"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

printf 'Preparing your computer...\n'

# ------------------------------------------------------------
# === Create the Repos folder. ===
# ------------------------------------------------------------

repos="$HOME/Repos"

if mkdir -p "$repos" && [ ! -L "$repos" ] && [ -d "$repos" ] && [ -w "$repos" ]; then
    report PASS 2 'Repos folder is ready.'
else
    report CHECK 2 'Repos folder needs attention. Could not verify a writable, non-linked Repos folder.'
fi

# ------------------------------------------------------------
# === Enable file extensions and hidden files. ===
# ------------------------------------------------------------

setting_errors=()

if defaults write NSGlobalDomain AppleShowAllExtensions -bool true &&
   [ "$(defaults read NSGlobalDomain AppleShowAllExtensions 2>/dev/null)" = 1 ]; then
    :
else
    setting_errors+=('Could not verify filename extension settings.')
fi

if defaults write com.apple.finder AppleShowAllFiles -bool true &&
   [ "$(defaults read com.apple.finder AppleShowAllFiles 2>/dev/null)" = 1 ]; then
    :
else
    setting_errors+=('Could not verify hidden file settings.')
fi

# Report a single result for both Finder settings.
if [ "${#setting_errors[@]}" -eq 0 ]; then
    report PASS 3 'File extensions and hidden files are enabled.'
else
    report CHECK 3 "Finder settings need attention. ${setting_errors[*]}"
fi

# ------------------------------------------------------------
# === Install Git, VS Code, and uv. ===
# ------------------------------------------------------------

# /usr/bin/git is an Apple installer stub until developer tools
# are available.
git_ready() {
    local path

    path=$(command -v git) || return 1

    if [ "$path" = /usr/bin/git ]; then
        xcode-select -p >/dev/null 2>&1 || return 1
    fi

    version git
}

# Preserve working installations.
# Install only when the tool is unavailable, then verify again.
if ! git_ver=$(git_ready) || [ -z "$git_ver" ]; then
    echo 'Installing Git...'
    echo 'Install Apple Command Line Developer Tools in the window that opens.'

    xcode-select --install || true

    if [ -t 0 ]; then
        printf 'After installation finishes (or if you cancel), press Return: '
        read -r answer
    fi

    git_ver=$(git_ready) || git_ver=''
fi

if [ -n "$git_ver" ]; then
    report PASS 4 'Git is installed successfully.'
else
    report CHECK 4 'Git installation needs attention. Finish the Apple Command Line Developer Tools installation, then verify.'
fi

# Install VS Code using the official Microsoft distribution.
install_code() {
    local app='/Applications/Visual Studio Code.app'
    local local_app="$HOME/Applications/Visual Studio Code.app"
    local cli

    if [ ! -d "$app" ] && [ -d "$local_app" ]; then
        app="$local_app"
    fi

    if [ ! -d "$app" ]; then
        curl --fail --location --silent --show-error --retry 2 \
            'https://update.code.visualstudio.com/latest/darwin-universal/stable' \
            -o "$work/code.zip" || return 1

        ditto -x -k "$work/code.zip" "$work/extracted" || return 1

        local downloaded="$work/extracted/Visual Studio Code.app"

        # Verify the signed Microsoft app.
        # Do not disable Gatekeeper or remove quarantine.
        codesign --verify --deep --strict \
            -R='anchor apple generic and certificate leaf[subject.OU] = "UBF8T346G9"' \
            "$downloaded" || return 1

        if [ -w /Applications ]; then
            ditto "$downloaded" "$app" || return 1
        else
            echo 'Administrator approval is needed to install VS Code in Applications.'
            sudo ditto "$downloaded" "$app" || return 1
        fi
    fi

    cli="$app/Contents/Resources/app/bin/code"

    if [ ! -x "$cli" ]; then
        echo 'Could not find the VS Code command-line executable.' >&2
        return 1
    fi

    # Use the standard CLI location.
    # Never replace an existing file or link.
    if [ ! -e /usr/local/bin/code ] && [ ! -L /usr/local/bin/code ]; then
        if [ -w /usr/local/bin ]; then
            ln -s "$cli" /usr/local/bin/code || return 1
        else
            echo 'Administrator approval is needed to add the code command to PATH.'
            sudo mkdir -p /usr/local/bin &&
                sudo ln -s "$cli" /usr/local/bin/code || return 1
        fi
    fi

    hash -r
}

if ! code_ver=$(version code) || [ -z "$code_ver" ]; then
    echo 'Installing VS Code...'
    install_code || true
    code_ver=$(version code) || code_ver=''
fi

if [ -n "$code_ver" ]; then
    report PASS 5 'VS Code is installed successfully.'
else
    report CHECK 5 'VS Code installation needs attention. The code --version command did not succeed.'
fi

# Download only from Astral.
# Use the official standalone installer.
if ! uv_ver=$(version uv) || [ -z "$uv_ver" ]; then
    echo 'Installing uv...'

    if curl --fail --location --silent --show-error --retry 2 \
        https://astral.sh/uv/install.sh \
        -o "$work/uv-install.sh"; then
        sh "$work/uv-install.sh" || true
    fi

    hash -r
    uv_ver=$(version uv) || uv_ver=''
fi

if [ -n "$uv_ver" ]; then
    report PASS 6 'uv is installed successfully.'
else
    report CHECK 6 'uv installation needs attention. The uv --version command did not succeed.'
fi

# ------------------------------------------------------------
# === Report results. ===
# ------------------------------------------------------------

printf '\n'
printf '%s\n' '============================================================'
printf 'PROFESSIONAL ANALYTICS SETUP RESULTS\n'
printf '%s\n' '============================================================'

if [ "${#completed[@]}" -gt 0 ]; then
    printf '\nCongratulations! You can mark these steps complete in the Setup guide:\n'

    for message in "${completed[@]}"; do
        if [ -t 1 ]; then
            printf '\033[32m%s\033[0m\n' "$message"
        else
            printf '%s\n' "$message"
        fi
    done
fi

if [ "${#failures[@]}" -gt 0 ]; then
    printf '\nThese steps still need attention:\n'

    for message in "${failures[@]}"; do
        if [ -t 1 ]; then
            printf '\033[33m%s\033[0m\n' "$message"
        else
            printf '%s\n' "$message"
        fi
    done

    printf '\nUse the Setup guide to complete these steps.\n'
fi

printf '\n'
printf '%s\n' '============================================================'
printf '\n'
printf 'Relaunch `Finder` to see updated settings.\n'
printf 'Hold Option, Control-click Finder in the Dock, and choose Relaunch.\n'
printf '\n'
printf 'Return to the `Setup` guide linked below to continue your setup and\n'
printf 'configure Git with your user.name and user.email:\n'
printf '\n%s\n' "$base"

pause_for_review

printf 'Quit Terminal and VS Code if open.\n'

exit "$needs_check"
