---
title: "5. Install VS Code"
---

<p class="ap-step">Step 5 of 7 · about 10 minutes</p>

# Install VS Code

**Visual Studio Code** (VS Code) is the editor you will use to open,
edit, and run project files.
It includes a built-in terminal, so project commands run in the same window.
You also need the **code** command, which opens a project folder
in VS Code from any terminal.

<details markdown>
<summary>Why?</summary>

VS Code is free, runs on every operating system, and is widely used
for professional Python work.
Its integrated terminal lets you edit and run a project in one place,
and the **code** command makes it easy to open any project folder.

</details>

## Install

<div class="ap-os" data-os="windows" markdown>

1. Go to <https://code.visualstudio.com/> and click **Download for Windows**.
2. Open the downloaded **VSCodeUserSetup** file from your Downloads folder.
3. Accept the agreement and click **Next**.
4. On **Select Additional Tasks**, make sure
   **Add to PATH** is checked (it is by default).
   This creates the **code** command.
   Optionally check both **Add "Open with Code" action** boxes.
5. Click **Install**, then **Finish**.

</div>

<div class="ap-os" data-os="mac" markdown>

1. Go to <https://code.visualstudio.com/> and click **Download for Mac**.
2. Open your **Downloads** folder.
   If the download is a **.zip**, double-click it to extract
   **Visual Studio Code.app**.
3. **Drag Visual Studio Code.app into the Applications folder.**
   Do not run it from Downloads; updates and the **code** command
   depend on it living in Applications.
4. Open VS Code from **Applications** (or press **Cmd** + **Space**,
   type **Visual Studio Code**, and press **Return**).
   Click **Open** if macOS asks to confirm.

### Add the code command

macOS does not add the **code** command automatically.

1. In VS Code, press **Cmd** + **Shift** + **P** to open the Command Palette.
2. Type **shell command**.
3. Select **Shell Command: Install 'code' command in PATH**.
4. Enter your Mac password if asked.

Official instructions:
<https://code.visualstudio.com/docs/setup/mac#_configure-the-path-with-vs-code>

</div>

<div class="ap-os" data-os="linux" markdown>

1. Go to <https://code.visualstudio.com/> and download
   the **.deb** (Ubuntu, Debian) or **.rpm** (Fedora, RHEL) package.
2. Open a terminal (**Ctrl** + **Alt** + **T**).
   Paste this and press **Enter** to go to your Downloads folder:

    ```shell
    cd "$HOME/Downloads"
    ```

3. Paste the command for your package and press **Enter**.
   Enter your password when asked; nothing appears as you type.

    Ubuntu, Debian (**.deb**):

    ```shell
    sudo apt install ./code_*.deb
    ```

    Fedora, RHEL (**.rpm**):

    ```shell
    sudo dnf install ./code-*.rpm
    ```

    Answer **Yes** if asked to add Microsoft's repository;
    it keeps VS Code updated.

The package adds the **code** command automatically.
Other distributions and Snap: <https://code.visualstudio.com/docs/setup/linux>

</div>

## Verify

--8<-- "new-terminal.md"

--8<-- "open-terminal.md"

Paste this and press **Enter** (**Return** on macOS):

```shell
code --version
```

- [ ] A version number appears.

Then paste this and press **Enter** (**Return** on macOS):

```shell
code
```

- [ ] VS Code opens. Close it when done.

<span class="ap-os" data-os="mac">If **code** is not found, repeat **Add the code command** above,
then open a new terminal.</span>
<span class="ap-os" data-os="windows">If **code** is not found, close all terminals and try again.
If it still fails, restart Windows.</span>
<span class="ap-os" data-os="linux">If **code** is not found, open a new terminal and try again.
If it still fails, see <https://code.visualstudio.com/docs/setup/linux>.</span>

<details markdown>
<summary>Optional: recommended extensions</summary>

Many projects recommend their extensions automatically:
when you open one, VS Code offers to install them.
To add them now, press
<span class="ap-os" data-os="windows linux">**Ctrl** + **Shift** + **X**</span>
<span class="ap-os" data-os="mac">**Cmd** + **Shift** + **X**</span>
to open Extensions, then search and install:

- **Python** (ms-python.python): run, debug, and test Python code
- **Ruff** (charliermarsh.ruff): linting, formatting, and import cleanup
- **ty** (astral-sh.ty): fast type checking

More options: [VS Code extensions](tools/vscode/extensions.md).

</details>
