# Release automation

This tap keeps packages up to date with GitHub Actions. Both packages are
updated through pull requests; no update workflow commits directly to `main`.

## Workflows

| Workflow | Trigger | Purpose |
| --- | --- | --- |
| `ci.yml` | Push to `main`, pull requests, manual dispatch | Ruby syntax validation, Kaumite Formula and WallSwitch Cask style/audit/download checks. |
| `update-wallswitch.yml` | `repository_dispatch` (`wallswitch-release`), manual dispatch with optional `tag`, and a schedule every 6 hours | Resolves the latest stable WallSwitch release, verifies and downloads the official DMG, updates `Casks/wallswitch.rb`, validates it, and opens a pull request. |
| `update-kaumite.yml` | `repository_dispatch` (`kaumite-release`), manual dispatch with a `version` | Resolves the stable Kaumite release, verifies and downloads the official arm64 binary, updates `Formula/kaumite.rb`, validates it, and opens a pull request. |

## WallSwitch update flow

1. The trigger supplies a release tag, or the workflow reads the latest stable
   release from `https://api.github.com/repos/julien7518/WallSwitch/releases/latest`.
2. Only non-draft, non-prerelease releases with strict stable semantic versions
   (`vMAJOR.MINOR.PATCH`, no `-beta`, `-rc`, or build suffix) are processed.
   Non-stable tags are ignored.
3. The workflow requires exactly one asset named
   `WallSwitch-<version>-macOS.dmg` with the expected GitHub Releases download
   URL and state `uploaded`. Missing or unexpected assets fail the workflow.
4. The DMG is downloaded over HTTPS, verified with `hdiutil verify`, hashed with
   SHA-256, and compared with the asset digest reported by GitHub when present.
   A mismatch stops the workflow before anything is committed.
5. The DMG is mounted read-only to confirm `WallSwitch.app` has bundle identifier
   `com.julien.WallSwitch` and `CFBundleShortVersionString` equal to the release
   version.
6. Only the `version` and `sha256` lines of `Casks/wallswitch.rb` are updated.
7. The updated Cask is validated with `ruby -c`, `brew style --cask`,
   `brew audit --cask --online`, and `brew fetch --cask --force` (which verifies
   the checksum).
8. A pull request is opened from `automation/wallswitch-v<version>` to `main`
   with the release notes and validation details. Open pull requests for the
   same version are never duplicated, and the workflow never pushes to `main`.

Scheduled checks are a fallback so updates are picked up even if the
cross-repository notification is not configured.

## Kaumite update flow

1. The `kaumite-release` dispatch (sent by `julien7518/kaumite`) or a manual
   run supplies the release tag.
2. Only stable `vMAJOR.MINOR.PATCH` tags from non-draft, non-prerelease
   releases are processed.
3. The workflow requires exactly one `kaumite-<tag>-macos-arm64` asset with the
   expected GitHub Releases URL and state `uploaded`.
4. The binary is downloaded over HTTPS, checked as an arm64 Mach-O with `lipo`,
   hashed with SHA-256, and compared with the asset digest reported by GitHub
   when present.
5. Only the `url` and `sha256` lines of `Formula/kaumite.rb` are updated.
6. The Formula is validated with `ruby -c`, `brew style --formula`,
   `brew audit --formula --online`, and `brew fetch --formula --force --arch=arm`.
7. A pull request is opened from `automation/kaumite-<tag>` to `main` with the
   release notes. Existing open pull requests for the same tag are not
   duplicated.

## Required configuration in `julien7518/homebrew-tap`

Both update workflows use the repository `GITHUB_TOKEN` with job-level
permissions `contents: write` and `pull-requests: write`. No repository secret
is required.

GitHub blocks `GITHUB_TOKEN` from creating pull requests by default. Enable
**Settings → Actions → General → Workflow permissions → Allow GitHub Actions to
create and approve pull requests**, or run (requires admin):

```bash
gh api --method PUT repos/julien7518/homebrew-tap/actions/permissions/workflow \
  -f default_workflow_permissions=read \
  -F can_approve_pull_request_reviews=true
```

The other workflow permissions remain read-only.

## Optional instant notifications from `julien7518/WallSwitch`

To trigger the tap immediately after a stable release is published, configure
the WallSwitch repository:

1. Create a fine-grained personal access token with access to
   `julien7518/homebrew-tap` and repository permission **Contents: Read and
   write** (needed for the repository dispatch endpoint).
2. Add it as an Actions secret named `HOMEBREW_TAP_TOKEN` in
   `julien7518/WallSwitch`:

   ```bash
   gh secret set HOMEBREW_TAP_TOKEN -R julien7518/WallSwitch
   ```

3. Add `.github/workflows/notify-homebrew-tap.yml` in `julien7518/WallSwitch`:

   ```yaml
   name: Notify Homebrew Tap

   on:
     release:
       types: [published]

   permissions:
     contents: read

   jobs:
     notify:
       runs-on: ubuntu-latest
       steps:
         - name: Dispatch stable release to homebrew-tap
           env:
             HOMEBREW_TAP_TOKEN: ${{ secrets.HOMEBREW_TAP_TOKEN }}
             TAG: ${{ github.event.release.tag_name }}
             IS_PRERELEASE: ${{ github.event.release.prerelease }}
           run: |
             set -euo pipefail
             if [[ "$IS_PRERELEASE" == "true" ]]; then
               echo "Skipping prerelease $TAG."
               exit 0
             fi
             if [[ ! "$TAG" =~ ^v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$ ]]; then
               echo "Skipping non-stable tag $TAG."
               exit 0
             fi
             curl --fail --silent --show-error \
               --request POST \
               --header "Accept: application/vnd.github+json" \
               --header "Authorization: Bearer ${HOMEBREW_TAP_TOKEN}" \
               --header "X-GitHub-Api-Version: 2022-11-28" \
               "https://api.github.com/repos/julien7518/homebrew-tap/dispatches" \
               --data "$(jq -n --arg tag "$TAG" '{event_type: "wallswitch-release", client_payload: {tag: $tag}}')"
   ```

The tap workflow also accepts a manual run with a `tag` input when a release
needs to be processed again.
