#!/bin/bash
# ============================================================
# setup-linux.sh (APPLIED-PYTHON/SETUP)
# ============================================================
# Updated: 2026-12-09
# FOR: Linux (Debian/Ubuntu and Fedora families).
#      Other distributions may require manual installation.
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
#         Open Terminal (Ctrl + Alt + T on many distributions).
#         Run:
#
#         chmod u+x "$HOME/Downloads/setup-linux.sh"
#
#      A: Act
#         In the same terminal, run:
#
#         "$HOME/Downloads/setup-linux.sh"
#
#         Respond to installation and administrator approval prompts.
#         Password characters may not appear as you type.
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
# OBS: File manager settings vary by desktop environment.
# OBS: Some installations may require administrator approval.
# OBS: Do not run the entire script with sudo.
# ============================================================

set -o pipefail
base='https://applied-python.github.io/setup/'
start=$SECONDS
results=()
needs_check=0
export PATH="$PATH:$HOME/.local/bin"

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

download() {
    if command -v curl >/dev/null 2>&1; then
        curl --fail --location --silent --show-error --retry 2 "$1" -o "$2"
    elif command -v wget >/dev/null 2>&1; then
        wget -O "$2" "$1"
    else
        echo 'Neither curl nor wget is installed.' >&2
        return 1
    fi
}

printf 'Applied Python: optional setup, install steps\n'
if [ "$(uname -s)" != Linux ] || [ "$(id -u)" -eq 0 ]; then
    echo 'Run this script on Linux in a regular user terminal, not with sudo.'
    pause_for_review
    exit 1
fi
work=$(mktemp -d) || exit 1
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
# Linux has no universal file-manager setting. Only modify known desktop settings.
set_hidden() {
    local schema="$1" key="$2"
    command -v gsettings >/dev/null 2>&1 &&
        gsettings list-keys "$schema" 2>/dev/null | grep -qx "$key" &&
        gsettings set "$schema" "$key" true &&
        [ "$(gsettings get "$schema" "$key")" = true ]
}
hidden=0
case "${XDG_CURRENT_DESKTOP,,}" in
    *cinnamon*) set_hidden org.nemo.preferences show-hidden-files && hidden=1 ;;
    *mate*) set_hidden org.mate.caja.preferences show-hidden-files && hidden=1 ;;
    *gnome*|*unity*)
        if set_hidden org.gnome.nautilus.preferences show-hidden-files; then hidden=1; fi ;;
    *xfce*)
        if command -v xfconf-query >/dev/null 2>&1 &&
           xfconf-query -c thunar -p /last-show-hidden -n -t bool -s true &&
           [ "$(xfconf-query -c thunar -p /last-show-hidden)" = true ]; then hidden=1; fi ;;
esac
if [ "$hidden" = 1 ]; then
    echo 'A hidden-file preference was set. Verify it in your file manager.'
fi
# File extensions and actual visible items are not reliably machine-verifiable
# across Linux desktops, including multiple installed file managers.
report CHECK 3 'Confirm file extensions and hidden files in your file manager.' view-hidden-files-and-extensions

printf '\nStep 4: Install Git\n'
# Keep installation mechanisms aligned with the Debian/Ubuntu and Fedora guide.
manager=''
if command -v apt-get >/dev/null 2>&1; then manager=apt; fi
if [ -z "$manager" ] && command -v dnf >/dev/null 2>&1; then manager=dnf; fi
if ! git_ver=$(version git) || [ -z "$git_ver" ]; then
    case "$manager" in
        apt) sudo apt-get update && sudo apt-get install git ;;
        dnf) sudo dnf install git ;;
        *) echo 'This distribution needs manual Git installation.' ;;
    esac
    hash -r
    git_ver=$(version git) || git_ver=''
fi
if [ -n "$git_ver" ]; then
    report PASS 4 "Git available: $git_ver" install-git
else
    report CHECK 4 'Git is not available. Follow the installation guide.' install-git
fi

printf '\nStep 5: Install VS Code\n'
install_code() {
    local arch
    case "$(uname -m)" in
        x86_64) arch=x64 ;;
        aarch64|arm64) arch=arm64 ;;
        *) echo 'This architecture needs manual VS Code installation.'; return 1 ;;
    esac
    case "$manager" in
        apt)
            download "https://update.code.visualstudio.com/latest/linux-deb-$arch/stable" "$work/code.deb" || return 1
            sudo apt install "$work/code.deb" || return 1 ;;
        dnf)
            download "https://update.code.visualstudio.com/latest/linux-rpm-$arch/stable" "$work/code.rpm" || return 1
            sudo dnf install "$work/code.rpm" || return 1 ;;
        *) echo 'This distribution needs manual VS Code installation.'; return 1 ;;
    esac
    hash -r
}
if ! code_ver=$(version code) || [ -z "$code_ver" ]; then
    install_code || true
    code_ver=$(version code) || code_ver=''
fi
if [ -n "$code_ver" ]; then
    report PASS 5 "VS Code command available: $code_ver" install-vscode
else
    report CHECK 5 'VS Code or its code command is unavailable. Follow the guide.' install-vscode
fi

printf '\nStep 6: Install uv\n'
if ! uv_ver=$(version uv) || [ -z "$uv_ver" ]; then
    if download https://astral.sh/uv/install.sh "$work/uv-install.sh"; then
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
printf 'Close your terminal and VS Code if open. Return to the Setup guide.\n'
printf 'Configure Git separately: %sconfigure-git/\n%s\n' "$base" "$base"
exit "$needs_check"
