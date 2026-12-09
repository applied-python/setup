---
title: "6. Install uv"
---

<!-- markdownlint-disable MD046 -->
<!-- WHY: The admonition body is indented and reads as an indented code block. -->

<p class="ap-step">Step 6 of 7 · about 5 minutes</p>

# Install uv

**uv** installs Python and the packages each project needs.
It reads a project's **pyproject.toml** and builds a private environment
in the project's **.venv** folder, so projects never interfere with each other.

!!! note "Do not install Python separately"

    uv installs the right Python version for each project automatically.
    A Python you installed earlier can stay; uv keeps projects separate from it.
    One exception: Windows computers with Smart App Control turned on
    (checked at the end of this page).

<details markdown>
<summary>Why uv instead of pip and venv?</summary>

Older Python projects used **pip** to install packages and **venv** to create
the **.venv** environment. We use **uv** because it:

- is fast
- uses the same commands on Windows, macOS, and Linux
- creates and updates the project's **.venv** environment
- installs and manages the project's Python version
- replaces several separate setup tools with one

</details>

## Install

We use the official **standalone installer** from Astral, the maker of uv.
These commands match the official page:
<https://docs.astral.sh/uv/getting-started/installation/>

--8<-- "open-terminal.md"

<div class="ap-os" data-os="windows" markdown>

Paste this and press **Enter**:

```powershell
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

</div>

<div class="ap-os" data-os="mac linux" markdown>

Paste this and press **Enter** (**Return** on macOS):

```shell
curl -LsSf https://astral.sh/uv/install.sh | sh
```

</div>

<div class="ap-os" data-os="linux" markdown>

If **curl** is not installed, paste this instead and press **Enter**:

```shell
wget -qO- https://astral.sh/uv/install.sh | sh
```

</div>

The installer finishes with **everything's installed!**

## Verify

--8<-- "new-terminal.md"

--8<-- "open-terminal.md"

Paste this and press **Enter** (**Return** on macOS):

```shell
uv --version
```

- [ ] A version number appears.

<div class="ap-os" data-os="windows" markdown>

## Check Smart App Control

Windows **Smart App Control** blocks the Python that uv downloads.
The project guides show this command before every Python command.
Run it now to see whether it applies to this computer.

</div>

--8<-- "windows-sac-guard.md"

<div class="ap-os" data-os="windows" markdown>

- [ ] No message printed, or Python from python.org is installed.

If a message printed, follow [Windows Smart App Control](windows-smart-app-control.md).

</div>
