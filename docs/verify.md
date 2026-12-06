---
title: "7. Verify your setup"
hide:
  - footer
---

<p class="ap-step">Step 7 of 7 · about 5 minutes</p>

# Verify your setup

One final check that everything works together.

--8<-- "new-terminal.md"

--8<-- "open-terminal.md"

## Check the tools

Run each command:

```shell
git --version
code --version
uv --version
```

- [ ] Each command shows a version number. Numbers will differ from the example.

<details markdown class="show-me" open>
<summary>Show me (Windows example)</summary>

![Version numbers for git, code, and uv in PowerShell](images/verify_tools_windows.png)

</details>

## Check Git

```shell
git config --global user.name
git config --global user.email
```

- [ ] The first shows your chosen name or alias.
- [ ] The second ends in **users.noreply.github.com**.

## Check the Repos folder

<div class="ap-os" data-os="windows" markdown>

```powershell
cd C:\Repos
pwd
```

</div>

<div class="ap-os" data-os="mac linux" markdown>

```shell
cd ~/Repos
pwd
```

</div>

- [ ] The path ends in **Repos** and is not in a synced folder.

## Done

Your computer is ready for professional Python projects.
If every box is checked, return to the [setup page](index.md)
and mark step 7 complete.

<details markdown>
<summary>Video: verify your setup</summary>

<iframe
width="100%"
style="aspect-ratio: 16 / 9; max-width: 800px; border: 0;"
src="https://www.youtube-nocookie.com/embed/mAXZbNQUvZM?si=kXwcemMDwIWeWHPU"
allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
referrerpolicy="strict-origin-when-cross-origin"
allowfullscreen
loading="lazy"></iframe>

</details>

## If a command is not found

Work through these in order:

1. **Open a new terminal.** Close every terminal and VS Code first.
   This fixes most problems.
2. **Restart the computer.**
   <span class="ap-os" data-os="windows">Windows sometimes applies PATH changes only after a restart.</span>
   <span class="ap-os" data-os="mac linux">Or simply log out and back in.</span>
3. **Repeat the install step** for the tool that failed:
   [Git](install-git.md), [VS Code](install-vscode.md), or [uv](install-uv.md).

<div class="ap-os" data-os="windows" markdown>

<details markdown>
<summary>Still failing? Check PATH on Windows</summary>

A command is found only if its folder is listed in **PATH**.

```powershell
Get-Command git
Get-Command code
Get-Command uv
$env:Path -split ';'
```

To inspect PATH in Windows settings:

1. Press the **Windows** key, type **environment variables**,
   and select **Edit the system environment variables**.
2. Click **Environment Variables...**
3. Check **Path** under both **User variables** and **System variables**.
   uv lives in **C:\Users\your-name\.local\bin**.

After any change, close and reopen all terminals and VS Code.
Details: [Windows: shells and PATH](tools/terminals/terminals-shells-windows.md).

</details>

<details markdown>
<summary>"Running scripts is disabled" or "not digitally signed"</summary>

PowerShell's execution policy can block **.ps1** scripts.
The uv install command above bypasses it for that one command only.
If a project script is blocked later, see
[Windows: shells and PATH](tools/terminals/terminals-shells-windows.md#powershell-script-execution-errors).

</details>

</div>

<div class="ap-os" data-os="mac linux" markdown>

<details markdown>
<summary>Still failing? Check PATH on macOS and Linux</summary>

A command is found only if its folder is listed in **PATH**.

```shell
echo $SHELL
command -v git
command -v code
command -v uv
echo $PATH
```

uv installs to **~/.local/bin** and adds that folder to your shell's
startup file. If **uv** is still not found in a new terminal, run:

```shell
source $HOME/.local/bin/env
```

Details: [macOS and Linux: shells and PATH](tools/terminals/terminals-shells-mac-linux.md).

</details>

</div>

<details markdown>
<summary>Works in one terminal but not another (such as VS Code)?</summary>

Each terminal inherits its environment from the program that started it.
If VS Code was open during an install, it has the old PATH:
quit VS Code completely and reopen it.
Background: [Terminals, shells, and environments](tools/terminals/terminals-shells-envs.md).

</details>
