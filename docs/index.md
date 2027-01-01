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

<svg class="ap-network"
     viewBox="0 0 1200 220"
     preserveAspectRatio="xMaxYMid slice"
     xmlns="http://www.w3.org/2000/svg"
     aria-hidden="true"
     focusable="false">
<defs>
<filter id="ap-glow" x="-50%" y="-50%" width="200%" height="200%">
<feGaussianBlur stdDeviation="3" result="blur"/>
<feMerge>
<feMergeNode in="blur"/>
<feMergeNode in="blur"/>
<feMergeNode in="SourceGraphic"/>
</feMerge>
</filter>
</defs>

  <g class="ap-links">
    <path d="M440 130 L560 40 L720 60 L860 90 L1060 80 L1200 110"/>
    <path d="M500 220 L600 200 L640 120 L800 160 L980 150 L1120 180 L1200 160"/>
    <path d="M560 40 L640 120 L700 190"/>
    <path d="M720 60 L800 160 L900 210"/>
    <path d="M860 90 L940 30 L1020 20 L1160 40 L1200 20"/>
    <path d="M940 30 L980 150 L1060 80 L1160 40"/>
    <path d="M800 160 L860 90"/>
    <path d="M1060 80 L1120 180"/>
    <path d="M700 190 L800 160"/>
    <path d="M640 120 L720 60"/>
  </g>

  <g class="ap-pulses" filter="url(#ap-glow)">
    <path pathLength="100" style="--d: 7s; --t: 0s"
          d="M440 130 L560 40 L720 60 L860 90 L1060 80 L1200 110"/>
    <path pathLength="100" style="--d: 9s; --t: -3s"
          d="M500 220 L600 200 L640 120 L800 160 L980 150 L1120 180 L1200 160"/>
    <path pathLength="100" style="--d: 6s; --t: -1.5s"
          d="M860 90 L940 30 L1020 20 L1160 40 L1200 20"/>
    <path pathLength="100" style="--d: 5s; --t: -4s"
          d="M940 30 L980 150 L1060 80 L1160 40"/>
    <path pathLength="100" style="--d: 4s; --t: -2s"
          d="M720 60 L800 160 L900 210"/>
  </g>

  <g class="ap-nodes">
    <circle cx="560" cy="40" r="2.5"/>
    <circle cx="640" cy="120" r="2.5"/>
    <circle cx="720" cy="60" r="2.5"/>
    <circle cx="800" cy="160" r="2.5"/>
    <circle cx="860" cy="90" r="2.5"/>
    <circle cx="940" cy="30" r="2.5"/>
    <circle cx="980" cy="150" r="2.5"/>
    <circle cx="1060" cy="80" r="2.5"/>
    <circle cx="1120" cy="180" r="2.5"/>
    <circle cx="1160" cy="40" r="2.5"/>
    <circle cx="700" cy="190" r="2.5"/>
    <circle cx="600" cy="200" r="2.5"/>
    <circle cx="1020" cy="20" r="2.5"/>
  </g>
</svg>

<div class="ap-hero-text">
  <p class="ap-kicker">Professional Analytics</p>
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
