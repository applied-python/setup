---
title: "2. Create a Repos folder"
---

<!-- markdownlint-disable MD046 -->
<!-- WHY: The admonition body is indented and reads as an indented code block. -->

<p class="ap-step">Step 2 of 7 · about 5 minutes</p>

# Create a Repos folder

Create one folder named **Repos** in your home directory.
All later instructions assume this location.

!!! warning "Two rules"

    - **Capitalization matters.** Use **Repos**, not **repos**.
    - **Do not use a synced folder.**
      Desktop and Documents are often synced by OneDrive or iCloud.
      Each project contains a **.venv** folder with thousands of files,
      and syncing it causes slowdowns and file errors.
      GitHub stores your pushed project files.

## Create the folder

--8<-- "open-terminal.md"

Run each command one at a time.

```shell
mkdir "$HOME/Repos"
cd "$HOME/Repos"
pwd
```

If **mkdir** reports that the folder already exists, that is fine.

## Verify

- [ ] **pwd** shows the **Repos** folder in your home directory.
- [ ] The folder is not inside a synced location.

<details markdown>
<summary>Optional: organize with subfolders</summary>

Subfolders by course or topic are fine,
such as **Repos/datafun** or **Repos/streaming**.
Clone each project into the subfolder that fits.

</details>

<details markdown>
<summary>Why one fixed location?</summary>

One predictable location makes instructions and troubleshooting easier.
A project's **.venv** can hold thousands of files and hundreds of MB,
which is why it must stay out of cloud-synced folders.

</details>
