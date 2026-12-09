---
title: "Install Script"
---

<p class="ap-step">PAVE the way by automating some tasks.</p>

# Install Script

Optionally, use a install script to complete the install steps
in the [Setup guide](index.md).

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

If your browser displays the script instead of downloading it,
right-click the link and select **Save link as**.

The commands below assume you saved the script in your new **$HOME/Repos** folder.
If you saved it elsewhere, use its actual path.

Only run scripts from sources you trust.
Review the downloaded script before running it.

## P: Permission

<div class="ap-os" data-os="windows" markdown>

Open PowerShell (not as administrator).

Run each command:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
Unblock-File -LiteralPath "$HOME/Downloads/setup-windows.ps1"
```

If asked to confirm, enter **Y** and press **Enter**.

The first command sets script execution permissions for this terminal session.
The second unblocks the downloaded script.

</div>

<div class="ap-os" data-os="mac" markdown>

Open Terminal.

Run:

```shell
chmod u+x "$HOME/Downloads/setup-mac.sh"
```

</div>

<div class="ap-os" data-os="linux" markdown>

Open your terminal.

Run:

```shell
chmod u+x "$HOME/Downloads/setup-linux.sh"
```

</div>

Individual installers may request administrator approval.
Do not run the entire script as administrator.

If your computer's security policies prevent installation,
contact your IT administrator.

## A: Act

In the same terminal, run:

<div class="ap-os" data-os="windows" markdown>

```powershell
& "$HOME/Downloads/setup-windows.ps1"
```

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

Follow the prompts and keep the terminal open
until the script finishes.

## V: Verify

Review the verification results displayed by the script.

If any check fails or requires manual verification,
follow the corresponding instructions in the [Setup guide](index.md).

Mark each successfully verified step as done.

## E: Exit

Close your terminal and VS Code if open.

<div class="ap-os" data-os="windows" markdown>

Close all PowerShell and Windows Terminal windows.

</div>

<div class="ap-os" data-os="mac" markdown>

Quit Terminal using **Cmd + Q**.

</div>

<div class="ap-os" data-os="linux" markdown>

Close all terminal windows.

</div>

Closing the terminal ends session-specific execution permissions.
A new terminal can pick up updated environment settings.

## Finish your setup

Return to the [Setup guide](index.md)
and complete the remaining instructions.
