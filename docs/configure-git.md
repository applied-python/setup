---
title: "7. Configure Git"
---

<!-- markdownlint-disable MD046 MD034 -->
<!-- WHY: MD046: admonition bodies read as indented code. MD034: example emails are not links. -->

<p class="ap-step">Step 7 of 7 · about 5 minutes</p>

# Configure Git

Git records a name and email with every change you commit.
In a public repository, anyone can see them,
so use GitHub's private **noreply** address instead of your personal email.

This step needs your GitHub account (step 1) and Git (step 4).

## Get Your noreply Address from GitHub

1. Sign in to <https://github.com/>.
2. Click your profile picture (top right), then **Settings**.
3. In the left sidebar, click **Emails**.
4. Check **Keep my email addresses private**.
5. Check **Block command line pushes that expose my email**.
6. Find the address ending in **users.noreply.github.com**.
   It appears in the description under **Keep my email addresses private**,
   and looks like **12345678+username@users.noreply.github.com**.
7. Keep this GitHub page open so you can copy the email address when needed.

<details markdown class="show-me" open>
<summary>Show me</summary>

![GitHub Settings, Emails page, showing the noreply address](images/configure-git-with-noreply-email.png)

</details>

## Configure Your Credentials

Now you just need to tell Git who you are.

!!! note "Choose your user.name"

    The user.name (or alias) is publicly attached to everything you push.
    If your GitHub is part of your professional portfolio, you can use your name (e.g., "Denise Case").
    You are **never** required to use your real name.

--8<-- "new-terminal.md"

--8<-- "open-terminal.md"

Run the commands below one at a time.

The first two need your details. For each one:

1. Click the copy button on the command, paste it into the terminal,
   and **do not press Enter yet**.
2. Press the **Left Arrow** key once to move before the closing quote.
   Use **Backspace** to delete the placeholder, keeping both quotes.
3. For your name, type your name or alias.
   For your email, return to GitHub's **Emails** page, copy your noreply
   address, then return to the terminal and paste it between the quotes.
4. Press **Enter** (**Return** on macOS).

Your name: replace **Your Name** with your name or alias in the command below:

```shell
git config --global user.name "Your Name"
```

Your email: replace **ID+USERNAME@users.noreply.github.com**
with your actual noreply address from GitHub:

```shell
git config --global user.email "ID+USERNAME@users.noreply.github.com"
```

<!-- markdownlint-enable MD034 -->

The last one needs no changes.
Just paste it and press **Enter** (**Return** on macOS).
It sets the default branch name to **main**, to match GitHub:

```shell
git config --global init.defaultBranch main
```

<details markdown class="show-me" open>
<summary>Show me (Windows example)</summary>

![Running git config commands in PowerShell](images/configure_git.png)

</details>

## Verify

In the same terminal (PowerShell on Windows), paste each command and press **Enter** (**Return** on macOS).

```shell
git config --global user.name
```

```shell
git config --global user.email
```

```shell
git config --global init.defaultBranch
```

- [ ] **user.name** shows the name you chose.
- [ ] **user.email** matches your GitHub **noreply** address exactly.
- [ ] **init.defaultBranch** shows **main**.

If a value is wrong, run its **git config** command again
with the corrected value.

<details markdown class="show-me" open>
<summary>Show me (Windows example)</summary>

![Verifying git config in PowerShell](images/verify_git.png)

</details>
