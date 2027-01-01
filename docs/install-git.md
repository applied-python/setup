---
title: "4. Install Git"
---

<!-- markdownlint-disable MD046 -->
<!-- WHY: MD046: admonition bodies read as indented code. -->

<p class="ap-step">Step 4 of 7 · about 10 minutes</p>

# Install Git

**Git** tracks changes to files on your computer:
what changed, when, and who changed it.
**GitHub** stores those Git projects online.
You tell Git your name and email later, in step 7.

<details markdown>
<summary>Why?</summary>

Git records a history of every saved change, so work can be reviewed,
undone, shared, and recovered.
Git is used with GitHub, but they are different:

- **Git** is version control software that runs on your computer.
- **GitHub** is a cloud platform that stores Git projects online.

</details>

## Install

<div class="ap-os" data-os="windows" markdown>

--8<-- "open-terminal.md"

Check whether Git is already installed.
Paste this and press **Enter**:

```powershell
git --version
```

If a Git version number appears, continue to **Verify**.
If PowerShell reports that Git is not recognized,
follow the installation instructions below.

1. Open Windows **Settings > System > About**.
   Under **Device specifications**, find **System type**.
2. Go to <https://git-scm.com/downloads/win>.
3. Under **Standalone Installer**, download the installer that matches your processor:
   - **x64-based processor**: Git for Windows/x64 Setup.
   - **ARM-based processor**: Git for Windows/ARM64 Setup.
4. Open the downloaded installer from your **Downloads** folder.
   Approve the security prompt.
5. Click **Next** on each setup screen to accept the defaults,
   then click **Install** and **Finish**.

<details markdown>
<summary>Prefer the command line? Use winget instead</summary>

--8<-- "open-terminal.md"

Paste this and press **Enter**:

```powershell
winget install --id Git.Git -e --source winget
```

</details>

<details markdown>
<summary>Already have Git? Update it</summary>

--8<-- "open-terminal.md"

Paste this and press **Enter**:

```powershell
git update-git-for-windows
```

</details>

</div>

<div class="ap-os" data-os="mac" markdown>

Git comes with Apple's **Command Line Developer Tools**.

--8<-- "open-terminal.md"

Paste this and press **Return**:

```shell
git --version
```

- If a version number appears, Git is installed. Continue to **Verify**.
- If a window asks to install the **command line developer tools**,
  click **Install**, accept the license, and wait for it to finish
  (several minutes). Then run **git --version** again.

<details markdown>
<summary>No install window appeared?</summary>

Paste this and press **Return**, then follow the window that opens:

```shell
xcode-select --install
```

For other install options (such as Homebrew), see <https://git-scm.com/downloads/mac>.

</details>

</div>

<div class="ap-os" data-os="linux" markdown>

Git is in every distribution's package manager.

--8<-- "open-terminal.md"

If you are unsure which Linux distribution you have,
look for **About** or **System Information** in your system settings.

Paste the command for your distribution and press **Enter**.

Ubuntu, Debian, Mint:

```shell
sudo apt update && sudo apt install git
```

Fedora:

```shell
sudo dnf install git
```

Enter your password when asked; nothing appears as you type.
If asked to continue, press **Y**, then **Enter**.

Other distributions: <https://git-scm.com/downloads/linux>

</div>

## Verify

--8<-- "new-terminal.md"

--8<-- "open-terminal.md"

Paste this and press **Enter** (**Return** on macOS):

```shell
git --version
```

- [ ] **git --version** shows a version number.

If Git is not recognized, restart your computer
and repeat the verification steps above.

If Git is still not recognized, ask for help.
Include the exact error message from the terminal and a screenshot.
