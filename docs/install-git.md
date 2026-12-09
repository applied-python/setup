---
title: "4. Install Git"
---

<!-- markdownlint-disable MD046 -->
<!-- WHY: MD046: admonition bodies read as indented code. -->

<p class="ap-step">Step 4 of 7 · about 10 minutes</p>

# Install Git

**Git** tracks changes to project files on your computer:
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

1. Go to <https://git-scm.com/downloads/win>.
2. Under **Standalone Installer**, download
   **Git for Windows/x64 Setup**
   (or **ARM64** on an ARM laptop, such as Snapdragon).
3. Open the downloaded file from your Downloads folder.
   Approve the security prompt.
4. Click **Next** on every screen to accept the defaults,
   then click **Install** and **Finish**.
   The defaults are correct.

<details markdown>
<summary>Prefer the command line? Use winget instead</summary>

In PowerShell, paste this and press **Enter**:

```powershell
winget install --id Git.Git -e --source winget
```

</details>

<details markdown>
<summary>Already have Git? Update it</summary>

In PowerShell, paste this and press **Enter**:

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
