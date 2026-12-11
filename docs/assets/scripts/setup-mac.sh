#!/bin/bash
# ============================================================
# setup-mac.sh (APPLIED-PYTHON/SETUP)
# ============================================================
# Updated: 2026-12-09
# FOR: macOS (Intel or Apple Silicon).
#      Compatible with macOS system Bash 3.2.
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
#         Review the results and follow any troubleshooting links.
#         Mark successfully verified steps complete in the guide.
#
#      E: Exit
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
base='https://applied-python.github.io/setup/'
start=$SECONDS
results=()
needs_check=0
export PATH="$PATH:$HOME/.local/bin:/usr/local/bin:/opt/homebrew/bin"

report() {
    local status="$1" step="$2" message="$3" page="$4"
    results+=("[$status] Step $step: $message")
    if [ "$status" != PASS ]; then
        results+=("        $base$page/")
        needs_check=1
    fi
}

version() { "$1" --version 2>/dev/null | sed -n '1p'; }

pause_for_review() {
    if [ -t 0 ]; then
        printf '\n'
        read -r -p 'Press Enter/Return when you have finished reviewing the results: ' answer
    fi
}

printf 'Applied Python: optional setup, install steps\n'
if [ "$(uname -s)" != Darwin ] || [ "$(id -u)" -eq 0 ]; then
    echo 'Run this script on macOS in a regular user terminal, not with sudo.'
    pause_for_review
    exit 1
fi
work=$(mktemp -d "${TMPDIR:-/tmp}/ap-setup.XXXXXXXX") || exit 1
trap 'rm -rf -- "$work"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

printf '\nStep 2: Create Repos folder\n'
repos="$HOME/Repos"
if mkdir -p "$repos" && [ ! -L "$repos" ] && [ -d "$repos" ] && [ -w "$repos" ]; then
    report PASS 2 "Repos exists and is writable: $repos" create-repos-folder
else
    report CHECK 2 'Could not verify a writable, non-linked Repos folder.' create-repos-folder
fi

printf '\nStep 3: Show file extensions and hidden files\n'
if defaults write NSGlobalDomain AppleShowAllExtensions -bool true &&
   [ "$(defaults read NSGlobalDomain AppleShowAllExtensions 2>/dev/null)" = 1 ]; then
    report CHECK 3 'Filename extensions enabled in Finder settings. Confirm in Finder.' view-hidden-files-and-extensions
else
    report CHECK 3 'Could not verify filename extension settings.' view-hidden-files-and-extensions
fi
if defaults write com.apple.finder AppleShowAllFiles -bool true &&
   [ "$(defaults read com.apple.finder AppleShowAllFiles 2>/dev/null)" = 1 ]; then
    report CHECK 3 'Hidden files enabled in Finder settings. Confirm in Finder.' view-hidden-files-and-extensions
else
    report CHECK 3 'Could not verify hidden file settings.' view-hidden-files-and-extensions
fi
echo 'Restart Finder to see the change: hold Option, Control-click Finder in the Dock, choose Relaunch.'

printf '\nStep 4: Install Git\n'
git_ready() {
    local path
    path=$(command -v git) || return 1
    # /usr/bin/git is an Apple installer stub until developer tools are available.
    if [ "$path" = /usr/bin/git ]; then
        xcode-select -p >/dev/null 2>&1 || return 1
    fi
    version git
}
if ! git_ver=$(git_ready) || [ -z "$git_ver" ]; then
    echo 'Install Apple Command Line Developer Tools in the window that opens.'
    xcode-select --install || true
    if [ -t 0 ]; then
        printf 'After installation finishes (or if you cancel), press Return: '
        read -r answer
    fi
    git_ver=$(git_ready) || git_ver=''
fi
if [ -n "$git_ver" ]; then
    report PASS 4 "Git available: $git_ver" install-git
else
    report CHECK 4 'Git is not available yet. Finish the Apple installation, then verify.' install-git
fi

printf '\nStep 5: Install VS Code\n'
install_code() {
    local app='/Applications/Visual Studio Code.app' local_app="$HOME/Applications/Visual Studio Code.app"
    local cli
    if [ ! -d "$app" ] && [ -d "$local_app" ]; then app="$local_app"; fi
    if [ ! -d "$app" ]; then
        curl --fail --location --silent --show-error --retry 2 \
            'https://update.code.visualstudio.com/latest/darwin-universal/stable' \
            -o "$work/code.zip" || return 1
        ditto -x -k "$work/code.zip" "$work/extracted" || return 1
        local downloaded="$work/extracted/Visual Studio Code.app"
        # Verify the signed Microsoft app. Do not disable Gatekeeper or remove quarantine.
        codesign --verify --deep --strict -R='anchor apple generic and certificate leaf[subject.OU] = "UBF8T346G9"' "$downloaded" || return 1
        if [ -w /Applications ]; then
            ditto "$downloaded" "$app" || return 1
        else
            echo 'Administrator approval is needed to install VS Code in Applications.'
            sudo ditto "$downloaded" "$app" || return 1
        fi
    fi
    cli="$app/Contents/Resources/app/bin/code"
    [ -x "$cli" ] || return 1
    # Use the standard CLI location. Never replace an existing file or link.
    if [ ! -e /usr/local/bin/code ] && [ ! -L /usr/local/bin/code ]; then
        if [ -w /usr/local/bin ]; then
            ln -s "$cli" /usr/local/bin/code || return 1
        else
            echo 'Administrator approval is needed to add the code command to PATH.'
            sudo mkdir -p /usr/local/bin && sudo ln -s "$cli" /usr/local/bin/code || return 1
        fi
    fi
    hash -r
}
if ! code_ver=$(version code) || [ -z "$code_ver" ]; then
    install_code || true
    code_ver=$(version code) || code_ver=''
fi
if [ -n "$code_ver" ]; then
    report PASS 5 "VS Code command available: $code_ver" install-vscode
else
    report CHECK 5 'VS Code or its code command is unavailable. Complete the guide instructions.' install-vscode
fi

printf '\nStep 6: Install uv\n'
if ! uv_ver=$(version uv) || [ -z "$uv_ver" ]; then
    if curl --fail --location --silent --show-error --retry 2 https://astral.sh/uv/install.sh -o "$work/uv-install.sh"; then
        sh "$work/uv-install.sh" || true
    fi
    hash -r
    uv_ver=$(version uv) || uv_ver=''
fi
if [ -n "$uv_ver" ]; then
    report PASS 6 "uv available: $uv_ver" install-uv
else
    report CHECK 6 'uv is not available. Follow the installation guide.' install-uv
fi

printf '\nSETUP RESULTS\n'
printf '%s\n' "${results[@]}"
printf '\nElapsed: %s seconds.\n' "$((SECONDS-start))"
printf 'Quit Terminal and VS Code if open. Return to the Setup guide.\n'
printf 'Configure Git separately: %sconfigure-git/\n%s\n' "$base" "$base"
exit "$needs_check"
