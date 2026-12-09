<!-- markdownlint-disable-file MD041 -->
<!-- Snippet included by docs pages; not a standalone page. -->

<div class="ap-os ap-howto" data-os="windows" markdown>

**Windows: paste this and press Enter first, every time.** It prevents Smart App Control
from blocking Python, and does nothing when Smart App Control is off.

```powershell
if ((Get-ItemProperty HKLM:\SYSTEM\CurrentControlSet\Control\CI\Policy -ErrorAction SilentlyContinue).VerifiedAndReputablePolicyState -in 1,2) { $env:UV_PYTHON_PREFERENCE = "only-system"; "Smart App Control is on: uv will use Python from python.org. If uv finds no Python, install it from https://www.python.org/downloads/windows/ and reopen the terminal." }
```

If it prints a message and uv then reports that no Python was found,
install Python from [python.org](https://www.python.org/downloads/windows/)
(the version in **.python-version**, if the project has one),
close and reopen the terminal, and paste this again.

</div>
