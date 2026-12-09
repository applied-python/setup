# Changelog

<!-- markdownlint-disable MD024 -->

All notable changes to this project will be documented in this file.

The format is based on **[Keep a Changelog](https://keepachangelog.com/en/1.1.0/)**
and this project adheres to **[Semantic Versioning](https://semver.org/spec/v2.0.0.html)**.

---

## [Unreleased]

---

## [0.2.0] - 2026-12-09

### Added

- Install scripts.
- `Clear all` option on the Home page checklist.
- Install script page in site navigation.
- OS-specific examples in Verify sections (Repos path, hidden items).

### Changed

- Uses $HOME/Repos instead of C:/Repos or ~/Repos for cross platform consistency.
- One command per code block, each with where to paste it and which key to press.
- Verify sections open a new terminal before checking a newly installed tool.
- Setup steps number 1 to 7 across all checklist groups.
- Install script page and scripts agree on the Downloads location.
- Wording works for all professional Python users.

### Fixed

- Home page last step links to **Configure Git**.
- Install Git page title and text match the step (configure moved to step 7).
- Duplicate shebang in setup-mac.sh.
- Smart App Control links point to the Smart App Control page.

### Removed

- Sbom experiments in .github/workflows.
- git config core.editor setting.

---

## [0.1.0] - 2026-12-06

### Added

- Established Applied Python Setup as an independent resource.
- Preserved machine setup instructions from the Guide to Professional Python.
- Applied Python landing page and visual identity
  (neutral palette, animated network header).
- Light, dark, and system appearance options (system by default).
- Seven-step setup guide with one page per step:
  GitHub account, Repos folder, file extensions and hidden files,
  Git, VS Code, uv, and verification.
- Operating system picker (Windows, macOS, Linux) that guesses the reader's
  system, remembers the choice, and shows only matching instructions.
- Explicit per-OS instructions for opening a terminal and pasting commands.
- Verification checklists, progress tracking, copy buttons on code blocks,
  and Previous/Next step navigation.
- Git configuration for default branch **main** and VS Code as Git's editor.
- Troubleshooting for "command not found" on the Verify page.

---

## Notes on Versioning and Releases

- We use **SemVer**:
  - **MAJOR** - breaking changes
  - **MINOR** - backward-compatible
  - **PATCH** - fixes, documentation, tooling
- Versions are driven by git tags. Tag `vX.Y.Z` to release.
- Docs are deployed per version tag and aliased to **latest**.

## One-Time Repository Configuration

- Configure GitHub Pages to deploy using GitHub Actions.
- Configure Google Analytics following
  [SET-UP-GOOGLE-ANALYTICS.md](./SET-UP-GOOGLE-ANALYTICS.md).
- Verify all deployment workflows succeed before tagging.

## Release Procedure (Required)

Follow these steps exactly when creating a new release.

### Task 1. Update release metadata (manual edits)

1.1. `CITATION.cff` - update `version` and `date-released`
1.2. `pyproject.toml` - update `fallback-version`
1.3. CHANGELOG.md: add section, move unreleased entries, update links

### Task 2. Set Up & Validate

Recommended on Windows. Keep tools updated and check Markdown (requires extra tooling).

```shell
git update-git-for-windows
uv self update
npx markdownlint-cli2 --fix
```

Required:

1. Update GitHub Actions and pin all action references to specific vx.y.z immutable SHAs.
2. Then audit the resulting GitHub configuration for security findings (informational/ignored and some suppressed are still fine)
3. Validate CITATION.cff.
4. Validate pyproject.toml.

```shell
uvx gha-tools@latest autoupdate --pin=all -s specific --write .github/workflows
uvx zizmor@latest .github/
uvx cffconvert --validate
uvx --with packaging validate-pyproject pyproject.toml
```

Always last. Get situated for release.
If Mac/linux, use `bash sit.sh`.

```shell
./sit.ps1
```

Preview documentation site. Click the provided web address (http://localhost:8000).
Hit CTRL+c to quit.

```shell
uv run python -m zensical serve
```

### Task 4. Commit, push, tag

```shell
git add .
git commit -m "Prepare X.Y.Z"
git push -u origin main
```

Verify actions run on GitHub. After success:

```shell
git tag vX.Y.Z -m "X.Y.Z"
git push origin vX.Y.Z
```

## Only As Needed (delete a tag)

```shell
git tag -d vX.Z.Y
git push origin :refs/tags/vX.Z.Y
```

## Links

[Unreleased]: https://github.com/applied-python/setup/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/applied-python/setup/releases/tag/v0.2.0
[0.1.0]: https://github.com/applied-python/setup/releases/tag/v0.1.0

<!-- markdownlint-enable MD024 -->
