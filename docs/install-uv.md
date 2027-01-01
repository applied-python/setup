---
title: "6. Install uv"
---

<!-- markdownlint-disable MD046 -->
<!-- WHY: The admonition body is indented and reads as an indented code block. -->

<p class="ap-step">Step 6 of 7 · about 5 minutes</p>

# Install uv

**uv** installs and manages Python.
In this step, install only uv.

!!! note "Do not install Python separately"

    uv will install Python later, when you need it.
    A Python you installed earlier can stay.

<details markdown>
<summary>Why not pip?</summary>

**pip** is an older tool for installing Python packages.
We use **uv** because it:

- is fast
- uses the same commands on Windows, macOS, and Linux
- installs and manages Python
- replaces several separate setup tools with one

--8<-- "learn-more.md"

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
