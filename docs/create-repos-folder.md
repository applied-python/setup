---
title: "2. Create a Repos folder"
---

<!-- markdownlint-disable MD046 -->
<!-- WHY: The admonition body is indented and reads as an indented code block. -->

<p class="ap-step">Step 2 of 7 · about 5 minutes</p>

# Create a Repos folder

Create one folder named **Repos** to hold every project.
All later instructions assume this exact location.

!!! warning "Two rules"

    - **Capitalization matters.** Use **Repos**, not **repos**.
      Some systems treat them as different folders.
    - **Do not use a synced folder.**
      Desktop and Documents are often synced by OneDrive or iCloud.
      Each project contains a **.venv** folder with thousands of files,
      and syncing it causes slowdowns and file errors.
      GitHub is your backup.

## Create the folder

--8<-- "open-terminal.md"

Run each command one at a time.

<div class="ap-os" data-os="windows" markdown>

```powershell
mkdir C:\Repos
cd C:\Repos
pwd
```

If **mkdir** reports that the folder already exists, that is fine.

</div>

<div class="ap-os" data-os="mac linux" markdown>

```shell
mkdir -p ~/Repos
cd ~/Repos
pwd
```

</div>

## Verify

<div class="ap-os" data-os="windows" markdown>

- [ ] **pwd** shows **C:\Repos**.
- [ ] The path does **not** contain **OneDrive**.

</div>

<div class="ap-os" data-os="mac" markdown>

- [ ] **pwd** shows **/Users/your-name/Repos**.
- [ ] The path does **not** contain **Desktop**, **Documents**,
  or **iCloud**.

</div>

<div class="ap-os" data-os="linux" markdown>

- [ ] **pwd** shows **/home/your-name/Repos**.
- [ ] The path is not inside a synced folder (Dropbox, Nextcloud, etc.).

</div>

<details markdown>
<summary>Optional: organize with subfolders</summary>

Subfolders by course or topic are fine,
such as **Repos/datafun** or **Repos/streaming**.
Clone each project into the subfolder that fits.

</details>

<details markdown>
<summary>Why one fixed location?</summary>

One predictable location makes instructions and troubleshooting easier:
everyone's paths look the same.
A project's **.venv** can hold thousands of files and hundreds of MB,
which is why it must stay out of cloud-synced folders.

</details>
