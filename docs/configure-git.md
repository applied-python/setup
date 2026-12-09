---
title: "7. Configure Git"
---

<!-- markdownlint-disable MD046 MD034 -->
<!-- WHY: MD046: admonition bodies read as indented code. MD034: example emails are not links. -->

<p class="ap-step">Step 7 of 7 · about 5 minutes</p>

# Configure Git

Git records a name and email with every change you save.
In a public repository, anyone can see them,
so use GitHub's private **noreply** address instead of your personal email.

This step needs your GitHub account (step 1) and Git (step 4).

## Get your noreply address from GitHub

1. Sign in to <https://github.com/>.
2. Click your profile picture (top right), then **Settings**.
3. In the left sidebar, click **Emails**.
4. Check **Keep my email addresses private**.
5. Check **Block command line pushes that expose my email**.
6. Copy the address ending in **users.noreply.github.com**.
   It appears in the description under **Keep my email addresses private**,
   and looks like **12345678+username@users.noreply.github.com**.

<details markdown class="show-me" open>
<summary>Show me</summary>

![GitHub Settings, Emails page, showing the noreply address](images/configure-git-with-noreply-email.png)

</details>

## Tell Git who you are

!!! note "Choose your name"

    The name (or alias) is publicly attached to everything you push.
    GitHub is part of my professional portfolio, so I use "Denise Case".
    You are never required to use your real name.

--8<-- "new-terminal.md"

--8<-- "open-terminal.md"

Run the three commands below one at a time.

The first two need your details. For each one:

1. Click the copy button on the command, paste it into the terminal,
   and **do not press Enter yet**.
2. Use the **Left Arrow** key to move into the placeholder in quotes,
   delete it with **Backspace**, and type your own value.
   Keep the quotes.
3. Press **Enter** (**Return** on macOS).

Your name: replace **Your Name** with your name or alias.

```shell
git config --global user.name "Your Name"
```

Your email: replace **ID+USERNAME@users.noreply.github.com**
with the noreply address you copied.

```shell
git config --global user.email "ID+USERNAME@users.noreply.github.com"
```

<!-- markdownlint-enable MD034 -->

The last one needs no changes. Paste it and press **Enter** (**Return** on macOS).

Name the first branch of new projects **main**, matching GitHub:

```shell
git config --global init.defaultBranch main
```

<details markdown class="show-me" open>
<summary>Show me (Windows example)</summary>

![Running git config commands in PowerShell](images/configure_git.png)

</details>

## Verify

In the same terminal, paste each command and press **Enter** (**Return** on macOS).

```shell
git config --global user.name
```

```shell
git config --global user.email
```

- [ ] **user.name** shows the name you chose.
- [ ] **user.email** ends in **users.noreply.github.com**.

If a value is wrong, run its **git config** command again
with the corrected value.

<details markdown class="show-me" open>
<summary>Show me (Windows example)</summary>

![Verifying git config in PowerShell](images/verify_git.png)

</details>

<details markdown>
<summary>Later: push rejected because it would expose a private email?</summary>

A commit made before this setup may still carry an old email.
After configuring Git as above, in the project's terminal,
paste this and press **Enter** (**Return** on macOS),
then push again:

```shell
git commit --amend --reset-author --no-edit
```

This fixes only the most recent commit.

</details>
