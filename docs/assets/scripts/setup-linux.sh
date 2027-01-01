#!/bin/bash
# ============================================================
# setup-linux.sh (PROFESSIONAL-ANALYTICS/SETUP)
# ============================================================
# Updated: 2027-01-01
# FOR: Linux (Debian/Ubuntu and Fedora families).
#      Other distributions may require manual installation.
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
# OBS: File manager settings vary by desktop environment.
# OBS: Some installations may require administrator approval.
# OBS: Do not run the entire script with sudo.
# ============================================================

set -o pipefail
base='https://professional-analytics.github.io/setup/'
completed=()
failures=()
needs_check=0
export PATH="$PATH:$HOME/.local/bin"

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
        read -r -p 'Press `Enter`, then close this terminal' answer
    fi
}

# Verify that a tool is available and responds to --version.
version() {
    "$1" --version 2>/dev/null | sed -n '1p'
}

# Download an installer using an available download tool.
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

# Require a regular user terminal.
printf '\nProfessional Analytics Setup\n\n'

if [ "$(uname -s)" != Linux ] || [ "$(id -u)" -eq 0 ]; then
    echo 'Run this script on Linux in a regular user terminal, not with sudo.'
    pause_for_review
    exit 1
fi

work=$(mktemp -d) || exit 1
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

# Linux has no universal file-manager setting.
# Only modify known desktop settings.
set_hidden() {
    local schema="$1" key="$2"

    command -v gsettings >/dev/null 2>&1 &&
        gsettings list-keys "$schema" 2>/dev/null | grep -qx "$key" &&
        gsettings set "$schema" "$key" true &&
        [ "$(gsettings get "$schema" "$key")" = true ]
}

hidden=0

case "${XDG_CURRENT_DESKTOP,,}" in
    *cinnamon*)
        set_hidden org.nemo.preferences show-hidden-files && hidden=1
        ;;
    *mate*)
        set_hidden org.mate.caja.preferences show-hidden-files && hidden=1
        ;;
    *gnome*|*unity*)
        if set_hidden org.gnome.nautilus.preferences show-hidden-files; then
            hidden=1
        fi
        ;;
    *xfce*)
        if command -v xfconf-query >/dev/null 2>&1 &&
           xfconf-query -c thunar -p /last-show-hidden -n -t bool -s true &&
           [ "$(xfconf-query -c thunar -p /last-show-hidden)" = true ]; then
            hidden=1
        fi
        ;;
esac

# File extensions and actual visible items cannot be reliably
# verified across all Linux desktops and file managers.
if [ "$hidden" = 1 ]; then
    report CHECK 3 'Hidden files are enabled. Verify file extensions and hidden files in your file manager.'
else
    report CHECK 3 'Use the Setup guide to show file extensions and hidden files.'
fi

# ------------------------------------------------------------
# === Install Git, VS Code, and uv. ===
# ------------------------------------------------------------

# Keep installation mechanisms aligned with the Debian/Ubuntu
# and Fedora guide.
manager=''

if command -v apt-get >/dev/null 2>&1; then
    manager=apt
fi

if [ -z "$manager" ] && command -v dnf >/dev/null 2>&1; then
    manager=dnf
fi

# Preserve working installations.
# Install only when the tool is unavailable, then verify again.
if ! git_ver=$(version git) || [ -z "$git_ver" ]; then
    echo 'Installing Git...'

    case "$manager" in
        apt)
            sudo apt-get update && sudo apt-get install git
            ;;
        dnf)
            sudo dnf install git
            ;;
        *)
            echo 'This distribution needs manual Git installation.'
            ;;
    esac

    hash -r
    git_ver=$(version git) || git_ver=''
fi

if [ -n "$git_ver" ]; then
    report PASS 4 'Git is installed successfully.'
else
    report CHECK 4 'Git installation needs attention. The git --version command did not succeed.'
fi

# Install VS Code using the official Microsoft distribution.
install_code() {
    local arch

    case "$(uname -m)" in
        x86_64)
            arch=x64
            ;;
        aarch64|arm64)
            arch=arm64
            ;;
        *)
            echo 'This architecture needs manual VS Code installation.'
            return 1
            ;;
    esac

    case "$manager" in
        apt)
            download \
                "https://update.code.visualstudio.com/latest/linux-deb-$arch/stable" \
                "$work/code.deb" || return 1

            sudo apt install "$work/code.deb" || return 1
            ;;
        dnf)
            download \
                "https://update.code.visualstudio.com/latest/linux-rpm-$arch/stable" \
                "$work/code.rpm" || return 1

            sudo dnf install "$work/code.rpm" || return 1
            ;;
        *)
            echo 'This distribution needs manual VS Code installation.'
            return 1
            ;;
    esac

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

    if download https://astral.sh/uv/install.sh "$work/uv-install.sh"; then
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
printf 'Reopen your file manager to see updated settings.\n'
printf '\n'
printf 'Return to the `Setup` guide linked below to continue your setup and\n'
printf 'configure Git with your user.name and user.email:\n'
printf '\n%s\n' "$base"

pause_for_review

printf 'Close your terminal and VS Code if open.\n'

exit "$needs_check"
