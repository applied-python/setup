---
title: "2. Create a Repos folder"
---

<!-- markdownlint-disable MD046 -->
<!-- WHY: The admonition body is indented and reads as an indented code block. -->

<p class="ap-step">Step 2 of 7 · about 5 minutes</p>

# Create a Repos Folder for Projects

Create one folder named **Repos** in your home directory.
This provides a common place to store your professional Python projects.

All later instructions will assume this location.

!!! warning "Two rules"

    - **Capitalization matters.** Use **Repos**, not **repos**.
    - **Do not use a synced folder.**
      Desktop and Documents are often synced by OneDrive or iCloud.
      Syncing thousands of files causes slowdowns and file errors.

## Create the Folder

--8<-- "open-terminal.md"

Run these three commands one at a time.
Paste each one, then press **Enter** (**Return** on macOS).
The same commands work on Windows, macOS, and Linux.
Paste them exactly as shown.
The terminal replaces **$HOME** with your home folder automatically.

Make directory (mkdir) to create the **Repos** folder:

```shell
mkdir "$HOME/Repos"
```

If **mkdir** reports that the folder already exists, that's fine.
If **mkdir** reports any other error, stop and ask for help.

Change directory (cd into) the **Repos** folder:

```shell
cd "$HOME/Repos"
```

Creating or changing folders may produce no output.
That is normal.

Print working directory (pwd) to show the folder you are in:

```shell
pwd
```

## Verify

- [ ] **pwd** shows your **Repos** location inside your home folder, such as
  <span class="ap-os" data-os="windows">**C:\Users\yourname\Repos**</span>
  <span class="ap-os" data-os="mac">**/Users/yourname/Repos**</span>
  <span class="ap-os" data-os="linux">**/home/yourname/Repos**</span>.
- [ ] The path does not include **OneDrive**, **iCloud**, **Dropbox**,
  **Desktop**, or **Documents**.

<details markdown>
<summary>Optional: organize with subfolders</summary>

Once you've done this a few times,
it's fine to create subfolders by topic or organization,
such as **Repos/datafun** or **Repos/streaming**.

</details>

<details markdown>
<summary>Why one fixed location?</summary>

One predictable location makes instructions and troubleshooting easier.

Choosing a different location is fine, too.
All related instructions assume this location,
so just remember to substitute your location
(and ensure it is not cloud-synced).

</details>
