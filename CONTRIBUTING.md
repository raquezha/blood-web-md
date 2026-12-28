# Contributing

This is an independent, experimental Blood package. Bug reports, small reproductions, and pull requests are welcome.

## Development

Use Blood 0.0.25 and Clang 16+.

```sh
blood pkg fetch --frozen
blood check --frozen
blood test --frozen
bash scripts/test-consumer.sh
```

For a rendering change, include a minimal Markdown input, expected output, and a regression test. Prefer improvements to Blood's existing packages over duplicating upstream features. Avoid unrelated changes, hidden dependencies, and claims of complete Markdown or security conformance. Do not include credentials, private site content, or unreviewed generated artifacts.

## Release process

1. Open a PR with the changes, tests, and any version bump in `package.blood`. For a release, add the matching section to `CHANGELOG.md`.
2. CI checks and tests the exact candidate. Review the PR and merge it to `main` only after checks pass.
3. The workflow checks whether the manifest version has already been released. If not, it waits in the protected `release` environment for a separate maintainer approval.
4. Approve the release job in GitHub Actions. It creates the matching `vX.Y.Z` tag and GitHub Release for that tested commit. It never replaces an existing tag.
5. If a run fails, fix the issue through another PR or rerun the workflow on `main`. Never reuse a released version for different contents.

The release environment needs required reviewers configured in repository settings; a workflow declaration alone does not configure them. For a personal repository with one maintainer, keep self-review allowed for the environment, but require PRs and CI for main. Do not grant write permissions to PR jobs or use `pull_request_target` to run contributor code.

Version 0.x is deliberately experimental. Breaking API changes may happen before 1.0; document them.
