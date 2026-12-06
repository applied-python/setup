---
title: "Windows Smart App Control"
---

<p class="ap-step">Windows only · Known issue</p>

# Windows Smart App Control

**Smart App Control** is a Windows 11 security feature.
When it is **On** or in **Evaluation**, it blocks the Python that uv downloads,
with an error like:

```text
An Application Control policy has blocked this file.
```

Python from **python.org** is allowed.
The command below tells uv to use it instead.

## 1. Install Python from python.org

Needed only if Smart App Control is **On** or in **Evaluation**.

1. Open [python.org/downloads/windows](https://www.python.org/downloads/windows/).
2. Download and run the installer for the latest Python release (64-bit).
3. Finish the installer, then close and reopen any terminals.

A project may name a different version in its **.python-version** file.
If **uv sync** reports that no installed Python matches,
install that version from python.org too.

## 2. Paste This Before Python Commands

In PowerShell or a VS Code terminal,
paste this before commands that run Python, such as **uv sync** or **uv run**:

```powershell
if ((Get-ItemProperty HKLM:\SYSTEM\CurrentControlSet\Control\CI\Policy -ErrorAction SilentlyContinue).VerifiedAndReputablePolicyState -in 1,2) { $env:UV_PYTHON_PREFERENCE = "only-system"; "Smart App Control is on: uv will use Python from python.org." }
```

- When Smart App Control is **Off**, it does nothing.
- When it is **On** or in **Evaluation**, it prints a message and tells uv
  to use Python from python.org in this terminal.

It is safe to paste any time.

## 3. Verify

Paste the command above, then:

```powershell
uv python find
```

- [ ] A Python path appears.
- [ ] If the message printed, the path is not inside a **uv\python** folder.

If a project's **.venv** was created while Python was being blocked,
paste the command above, delete the **.venv** folder, and run **uv sync** again.

<details markdown>
<summary>On an organization-managed computer</summary>

Security policy may block Python even from python.org.
Ask your organization's IT team for help.

</details>
