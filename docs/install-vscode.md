---
title: "5. Install VS Code"
---

<p class="ap-step">Step 5 of 7 · about 10 minutes</p>

# Install VS Code

**Visual Studio Code** (VS Code) is the editor you will use to open,
edit, and run files.
It includes a built-in terminal, so commands run in the same window.
You also need the **code** command, which opens a folder
in VS Code from any terminal.

<details markdown>
<summary>Why?</summary>

VS Code is free, runs on every operating system, and is widely used
for professional Python work.
Its integrated terminal lets you edit files and run commands in one place,
and the **code** command makes it easy to open any folder.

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
5. Click **Install**.
6. If **Launch Visual Studio Code** is checked, uncheck it.
   Click **Finish**.
   If it opens by accident, feel free to look around.
   When done exploring, close VS Code.

</div>

<div class="ap-os" data-os="mac" markdown>

1. Go to <https://code.visualstudio.com/> and click **Download for Mac**.
2. Open your **Downloads** folder.
   Double-click the downloaded **.dmg** or **.zip** file
   to access **Visual Studio Code.app**.
3. **Drag Visual Studio Code.app into the Applications folder.**
   Do not run it from Downloads; updates and the **code** command
   depend on it living in Applications.
4. Open VS Code from **Applications** (or press **Cmd** + **Space**,
   type **Visual Studio Code**, and press **Return**).
   Click **Open** if macOS asks to confirm.

### Add the code command

macOS does not add the **code** command automatically.
This one-time step makes it available from your terminal.

1. In VS Code, press **Cmd** + **Shift** + **P** to open the Command Palette.
2. Type **shell command**.
3. Select the **Shell Command** option to install **code** in PATH.
4. If asked to also install GitHub Copilot CLI, choose **No**.
5. Enter your Mac password if asked.
6. Quit VS Code completely with **Cmd** + **Q**.

Official instructions:
<https://code.visualstudio.com/docs/setup/mac#_configure-the-path-with-vs-code>

</div>

<div class="ap-os" data-os="linux" markdown>

--8<-- "open-terminal.md"

1. Paste this and press **Enter** to identify your processor architecture:

   ```shell
   uname -m
   ```

2. Go to <https://code.visualstudio.com/download>.
   Select the package that matches your Linux distribution and processor:
   - Ubuntu or Debian: **.deb**.
   - Fedora or RHEL: **.rpm**.
   - **x86_64**: x64.
   - **aarch64**: ARM64.

   Save the package in your **Downloads** folder.
   If Downloads contains older VS Code installers of the same package type,
   move those installers to another folder before continuing.

   Change directory (cd into) your **Downloads** folder.
   In the same terminal, paste this and press **Enter**:

   ```shell
   cd "$HOME/Downloads"
   ```

3. In the same terminal, paste the command for your package and press **Enter**.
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

Leave VS Code closed for now.

<span class="ap-os" data-os="mac">If **code** is not found, repeat **Add the code command** above,
then open a new terminal.</span>
<span class="ap-os" data-os="windows">If **code** is not found, close all open terminal windows and VS Code,
open PowerShell, and try again.
If it still fails, restart Windows.</span>
<span class="ap-os" data-os="linux">If **code** is not found, open a new terminal and try again.
If it still fails, see <https://code.visualstudio.com/docs/setup/linux>.</span>
