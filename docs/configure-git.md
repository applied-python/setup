---
title: "7. Configure Git"
---

<!-- markdownlint-disable MD046 MD034 -->
<!-- WHY: MD046: admonition bodies read as indented code. MD034: example emails are not links. -->

<p class="ap-step">Step 7 of 7 · about 5 minutes</p>

## Configure Git

Git records a name and email with every change you save.
In a public repository, anyone can see them,
so use GitHub's private **noreply** address instead of your personal email.

### Get your noreply address from GitHub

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

### Tell Git who you are

!!! note "Choose your name"

    The name (or alias) is publicly attached to everything you push.
    GitHub is part of my professional portfolio, so I use "Denise Case".
    You are never required to use your real name.

--8<-- "new-terminal.md"

<span class="ap-os" data-os="windows">Press the **Windows** key, type **PowerShell**, and press **Enter**.</span>
<span class="ap-os" data-os="mac">Press **Cmd** + **Space**, type **Terminal**, and press **Return**.</span>
<span class="ap-os" data-os="linux">Press **Ctrl** + **Alt** + **T**.</span>

Edit each command **before** you run it:

- Replace **Your Name** with your name or alias. Keep the quotes.
- Replace **ID+USERNAME@users.noreply.github.com**
  with the address you copied. Keep the quotes.

```shell
git config --global user.name "Your Name"
git config --global user.email "ID+USERNAME@users.noreply.github.com"
git config --global init.defaultBranch main
```

<!-- markdownlint-enable MD034 -->

The third command names the first branch of new projects **main**,
matching GitHub. Run it as is.

<details markdown class="show-me" open>
<summary>Show me (Windows example)</summary>

![Running git config commands in PowerShell](images/configure_git.png)

</details>

## Verify

In the same terminal, run each command:

```shell
git --version
git config --global user.name
git config --global user.email
```

- [ ] **git --version** shows a version number.
- [ ] **user.name** shows the name you chose.
- [ ] **user.email** ends in **users.noreply.github.com**.

If the name or email is wrong, run its **git config** command again
with the corrected value.

<details markdown class="show-me" open>
<summary>Show me (Windows example)</summary>

![Verifying git config in PowerShell](images/verify_git.png)

</details>

<details markdown>
<summary>Later: push rejected because it would expose a private email?</summary>

A commit made before this setup may still carry an old email.
After configuring Git as above, update the most recent commit and push again:

```shell
git commit --amend --reset-author --no-edit
```

This fixes only the most recent commit.

</details>
