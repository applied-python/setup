# Changelog

<!-- markdownlint-disable MD024 -->

All notable changes to this project will be documented in this file.

The format is based on **[Keep a Changelog](https://keepachangelog.com/en/1.1.0/)**
and this project adheres to **[Semantic Versioning](https://semver.org/spec/v2.0.0.html)**.

---

## [Unreleased]

---

## [0.1.0] - 2026-12-05

- Established Applied Python Setup as an independent resource.
- Preserved machine setup instructions from the Guide to Professional Python.
- Added Applied Python landing page and visual identity.
- Added light, dark, and system appearance options.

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

```shell
git add -A

git update-index --chmod=+x .github/scripts/sbom_conversion.py
git update-index --chmod=+x .github/scripts/sbom_generate.py
git update-index --chmod=+x .github/scripts/sbom_generation_comparison.py

./sit.ps1

# Update GitHub Actions and pin all action references to immutable SHAs
uvx gha-tools autoupdate --pin=all --write .github/workflows

# Then audit the resulting GitHub configuration for security findings
uvx zizmor@latest .github/
# one informational/ignored and some supressed are still fine

uvx cffconvert --validate
npx markdownlint-cli2 --fix

uv lock --upgrade
uv sync

uvx --with packaging validate-pyproject pyproject.toml

uv run ty check
uv run python -m pytest
uv run python -m zensical build

git add -A
git commit -m "your message here"
git push -u origin main
```

### Task 4. Commit, push, tag

```shell
git add -A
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

[Unreleased]: https://github.com/applied-python/setup/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/applied-python/setup/releases/tag/v0.1.0

<!-- markdownlint-enable MD024 -->
