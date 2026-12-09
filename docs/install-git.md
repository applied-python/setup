---
title: "4. Install and configure Git"
---

<!-- markdownlint-disable MD046 MD034 -->
<!-- WHY: MD046: admonition bodies read as indented code. MD034: example emails are not links. -->

<p class="ap-step">Step 4 of 7 · about 10 minutes</p>

# Install Git

**Git** tracks changes to project files on your computer:
what changed, when, and who changed it.
**GitHub** stores those Git projects online.
Git is not ready to use until you tell it your name and email,
so this step has two parts.

<details markdown>
<summary>Why?</summary>

Git records a history of every saved change, so work can be reviewed,
undone, shared, and recovered.
Git is used with GitHub, but they are different:

- **Git** is version control software that runs on your computer.
- **GitHub** is a cloud platform that stores Git projects online.

</details>

## Part 1. Install Git

<div class="ap-os" data-os="windows" markdown>

1. Go to <https://git-scm.com/downloads/win>.
2. Under **Standalone Installer**, download
   **Git for Windows/x64 Setup**
   (or **ARM64** on an ARM laptop, such as Snapdragon).
3. Open the downloaded file from your Downloads folder.
   Approve the security prompt.
4. Click **Next** on every screen to accept the defaults,
   then click **Install** and **Finish**.
   The defaults are correct for this course.

<details markdown>
<summary>Prefer the command line? Use winget instead</summary>

In PowerShell:

```powershell
winget install --id Git.Git -e --source winget
```

</details>

<details markdown>
<summary>Already have Git? Update it</summary>

In PowerShell:

```powershell
git update-git-for-windows
```

</details>

</div>

<div class="ap-os" data-os="mac" markdown>

Git comes with Apple's **Command Line Developer Tools**.

--8<-- "open-terminal.md"

Run:

```shell
git --version
```

- If a version number appears, Git is installed. Continue to Part 2.
- If a window asks to install the **command line developer tools**,
  click **Install**, accept the license, and wait for it to finish
  (several minutes). Then run **git --version** again.

<details markdown>
<summary>No install window appeared?</summary>

Run this, then follow the window that opens:

```shell
xcode-select --install
```

For other install options (such as Homebrew), see <https://git-scm.com/downloads/mac>.

</details>

</div>

<div class="ap-os" data-os="linux" markdown>

Git is in every distribution's package manager.

--8<-- "open-terminal.md"

Run the command for your distribution:

```shell
# Ubuntu, Debian, Mint
sudo apt update && sudo apt install git

# Fedora
sudo dnf install git
```

Other distributions: <https://git-scm.com/downloads/linux>

</div>

## Verify

In the same terminal, run command:

```shell
git --version
```

- [ ] **git --version** shows a version number.

<details markdown class="show-me" open>
<summary>Show me (Windows example)</summary>

![Verifying git config in PowerShell](images/verify_git.png)

</details>

<details markdown>
<summary>Later: push rejected because it would expose a private email?</summary>

A commit made before this setup may still carry an old email.
After configuring Git as above, update the most recent commit and push again:

```shell
git commit --amend --reset-author --no-edit
```

This fixes only the most recent commit.

</details>
