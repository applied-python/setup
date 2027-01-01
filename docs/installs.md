---
title: "Install Script"
---

<p class="ap-step">Optional · PAVE the way by automating steps 2 to 6</p>

# Install Script

An install script can do steps 2 to 6 of the [Setup guide](index.md) for you:

- 2: create the **Repos** folder
- 3: show file extensions and hidden files
- 4 to 6: install Git, VS Code, and uv (tools already installed are left as they are)

Steps 1 (GitHub account) and 7 (Configure Git) are always done by hand.
The script is safe to run again.

## Download

Download the install script for your operating system.

<div class="ap-os" data-os="windows" markdown>

[Download setup-windows.ps1](assets/scripts/setup-windows.ps1)

</div>

<div class="ap-os" data-os="mac" markdown>

[Download setup-mac.sh](assets/scripts/setup-mac.sh)

</div>

<div class="ap-os" data-os="linux" markdown>

[Download setup-linux.sh](assets/scripts/setup-linux.sh)

</div>

If your browser shows the script instead of downloading it,
right-click the link and choose **Save link as**
(**Download Linked File** in Safari).

Save it in your **Downloads** folder, the usual default.
The commands below assume that location.

Only run scripts from sources you trust.
Review the downloaded script before running it.

## P: Permission

--8<-- "open-terminal.md"

Do not open the terminal as administrator, and do not use **sudo**.
Individual installers ask for approval when they need it.

<div class="ap-os" data-os="windows" markdown>

Paste each command and press **Enter**.

Allow scripts in this PowerShell window only:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
```

If asked to confirm, type **Y** and press **Enter**.

Unblock the downloaded script:

```powershell
Unblock-File -LiteralPath "$HOME/Downloads/setup-windows.ps1"
```

</div>

<div class="ap-os" data-os="mac" markdown>

Change mode (chmod) to make the script runnable.
Paste this and press **Return**:

```shell
chmod u+x "$HOME/Downloads/setup-mac.sh"
```

</div>

<div class="ap-os" data-os="linux" markdown>

Change mode (chmod) to make the script runnable.
Paste this and press **Enter**:

```shell
chmod u+x "$HOME/Downloads/setup-linux.sh"
```

</div>

If your computer's security policies prevent installation,
contact your IT administrator.

## A: Act

In the same terminal (PowerShell on Windows), paste this and press **Enter** (**Return** on macOS):

<div class="ap-os" data-os="windows" markdown>

```powershell
& "$HOME/Downloads/setup-windows.ps1"
```

![Windows install script running in PowerShell](images/install_script_on_windows.png)

</div>

<div class="ap-os" data-os="mac" markdown>

```shell
"$HOME/Downloads/setup-mac.sh"
```

</div>

<div class="ap-os" data-os="linux" markdown>

```shell
"$HOME/Downloads/setup-linux.sh"
```

</div>

Follow the prompts and keep the terminal open until the script finishes.
If asked for your computer password, type it and press **Enter** (**Return** on macOS);
nothing appears as you type.

## V: Verify

The script displays **SETUP RESULTS**:

- **Congratulations!**: mark the listed steps complete on the
  [Setup guide](index.md) checklist.
- **These steps still need attention**: follow the instructions
  for those steps in the Setup guide.

Always reopen your file manager and
[verify step 3](view-hidden-files-and-extensions.md#verify)
to confirm that file extensions and hidden files are visible.

## E: Exit

Press **Enter** (**Return** on macOS) when prompted.

Close all terminal windows
(on macOS, quit Terminal with **Cmd** + **Q**).
New terminals see the newly installed tools,
and the Windows script permission ends.

## Finish your setup

Return to the [Setup guide](index.md),
finish any steps that still need attention,
then do step 7, [Configure Git](configure-git.md).
