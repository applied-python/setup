---
title: "3. Show file extensions and hidden files"
---

<p class="ap-step">Step 3 of 7 · about 5 minutes</p>

# Show file extensions and hidden files

By default, your computer hides two things you need to see:

- **File extensions**, the suffix that shows a file's real type,
  such as **.py** (Python), **.md** (Markdown), **.csv**, **.toml**,
  or **.json**.
  Without them, **README.md** and **README.txt** look identical.
- **Hidden files and folders**, whose names start with a dot,
  such as **.venv**, **.gitignore**, and **.github**.
  Every Python project relies on them.

## Change the settings

<div class="ap-os" data-os="windows" markdown>

1. Press **Windows** + **E** to open **File Explorer**.
2. Click **View > Show > File name extensions**.
3. Click **View > Show > Hidden items**.

Both should show a check mark.

<details markdown class="show-me" open>
<summary>Show me</summary>

![File Explorer View > Show menu](images/windows_show_extensions_and_hidden.png){ width="300" }

</details>

<details markdown>
<summary>Windows 10?</summary>

In File Explorer, open the **View** tab on the ribbon and check
**File name extensions** and **Hidden items**.

</details>

</div>

<div class="ap-os" data-os="mac" markdown>

1. Click the **Finder** icon in the Dock.
2. Show file extensions:
   choose **Finder > Settings** from the menu bar
   (**Preferences** on older macOS), click **Advanced**,
   and check **Show all filename extensions**.
3. Show hidden files: in any Finder window, press
   **Cmd** + **Shift** + **.** (period).
   The same keys hide them again; the setting is remembered.

<details markdown class="show-me" open>
<summary>Show me</summary>

![macOS Finder Settings, Advanced tab, Show all filename extensions checked](images/mac_view_all_extensions.png)

</details>

</div>

<div class="ap-os" data-os="linux" markdown>

1. Open your file manager (**Files** on Ubuntu and GNOME).
2. Press **Ctrl** + **H** to show hidden files,
   or use the menu (**Show Hidden Files**).
3. Most Linux file managers already show extensions.
   If yours does not, enable it in the file manager's preferences.

</div>

## Verify

- [ ] Files in your **Downloads** folder show extensions, such as **.pdf**.
- [ ] Your home folder shows hidden items (they may look faded), such as
  <span class="ap-os" data-os="windows">**AppData**
  (in File Explorer, click the address bar, type **%USERPROFILE%**, and press **Enter**)</span>
  <span class="ap-os" data-os="mac">**.Trash** or **.zsh_history**
  (press **Cmd** + **Shift** + **H** in Finder to open your home folder)</span>
  <span class="ap-os" data-os="linux">**.bashrc** or **.profile**</span>.

<details markdown>
<summary>Why?</summary>

Professional projects include configuration files and folders that are hidden
by default.
Seeing hidden files and real file types makes it easier to inspect,
edit, troubleshoot, and verify project files accurately.

</details>
