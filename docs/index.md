---
title: Get Ready
hide:
  - navigation
  - toc
---

<!-- On a page that could be read aloud,
use two asterisks instead of backticks
for code. -->

<div class="ap-hero">

<!-- A chart getting ready: axes, then gridlines, then the first bars. -->
<svg class="ap-art"
     viewBox="340 6 312 162"
     preserveAspectRatio="xMaxYMid meet"
     xmlns="http://www.w3.org/2000/svg"
     aria-hidden="true"
     focusable="false">
  <g class="ap-cycle">
    <path class="ap-draw" style="--s: 1" pathLength="100" d="M370 20 V146"/>
    <path class="ap-draw" style="--s: 10" pathLength="100" d="M370 146 H648"/>
    <path class="ap-draw" style="--s: 20" pathLength="100" d="M370 104 H648"/>
    <path class="ap-draw" style="--s: 26" pathLength="100" d="M370 62 H648"/>
    <path class="ap-draw" style="--s: 32" pathLength="100" d="M370 20 H648"/>
    <rect class="ap-bar" style="--s: 42" x="396" y="112" width="32" height="34" rx="2" fill="var(--ap-c1)"/>
    <rect class="ap-bar" style="--s: 50" x="452" y="90" width="32" height="56" rx="2" fill="var(--ap-c2)"/>
    <rect class="ap-bar" style="--s: 58" x="508" y="66" width="32" height="80" rx="2" fill="var(--ap-c3)"/>
  </g>
</svg>

<div class="ap-hero-text">
  <p class="ap-kicker"><a href="https://github.com/professional-analytics">Professional Analytics</a></p>
  <h1>Get ready.</h1>
  <p class="ap-lede">PAVE the way for EPIC projects.</p>
  <p class="ap-lede">Once per computer; takes about an hour.</p>
</div>

<button type="button" class="ap-animation-toggle" hidden>Pause animation</button>

</div>

<div class="ap-os-picker"></div>

Confirm that the selected operating system matches the computer you are setting up.

## Steps

Work in order. Each step ends with a verification check.
Return to this checklist to mark completed steps.
Mark a step done only after its verification check passes.

Check marks are saved in this browser only.
Use **Clear all** to start over, for example on a new computer.

<div class="ap-setup-progress" markdown="1">

<div class="ap-progress-summary" hidden>
  <strong>Your progress</strong>
  <span class="ap-progress-count" aria-live="polite">0/7</span>
  <progress value="0" max="7" aria-label="Setup progress"></progress>
  <button type="button" class="ap-progress-clear">Clear all</button>
</div>

<!-- markdownlint-disable MD029 (ordered list rule) -->

### Get Ready

1. [Create a GitHub account](create-github-account.md) <span class="ap-time">10 min</span>
2. [Create a **Repos** folder](create-repos-folder.md) <span class="ap-time">5 min</span>
3. [Show file extensions and hidden files](view-hidden-files-and-extensions.md)
   <span class="ap-time">5 min</span>

### Install Just 3 Tools

4. [Install Git](install-git.md) <span class="ap-time">10 min</span>
5. [Install VS Code](install-vscode.md) <span class="ap-time">10 min</span>
6. [Install **uv**](install-uv.md) <span class="ap-time">5 min</span>

### Configure Your Git Identity

7. [Configure Git](configure-git.md) <span class="ap-time">5 min</span>

<!-- markdownlint-enable MD029 -->

</div>

## Before You Start

- **Use a computer you can install software on.**
  Work-managed computers often block installers.
  If yours does, use a personal computer or ask IT to install
  Git, VS Code, and uv for you.
- **Have access to your email account.**
  GitHub requires email verification and two-factor authentication.
- **Use a reliable internet connection.**
  The setup process downloads software.
- **Keep this guide open** in one window
  and do the work in another.
- **Copy and paste commands** rather than retyping them.
  Every code block has a copy button in its top-right corner.
- **Stop if a verification check fails.**
  If you cannot resolve the problem, ask for help.
  Include the step number, your operating system, and the exact error message.
  Do not include passwords or recovery codes.

## 🛈 Optional: Automate Steps 2 to 6

An [install script](installs.md) creates the **Repos** folder,
shows file extensions and hidden files, and installs Git, VS Code, and uv.
Steps 1 and 7 are always done by hand.

<details markdown>
<summary>Why these tools?</summary>

Professional Python projects depend on several tools working together:

- **GitHub** stores projects online; **Git** tracks changes on your computer.
- **VS Code** is the editor where you open, edit, and run project files.
- **uv** installs Python and each project's packages.

Organized local folders and careful setup prevent most problems later.

</details>

<details markdown>
<summary>New to terminals, files and folders, or Git?</summary>

Read [Applied Computing Foundations](foundations/index.md) first.
It makes every step above easier.

</details>
