# Contributing to Gesta

Thank you for helping make agent operations observable, governable, and
verifiable.

## Before you start

- Use an existing issue for substantial changes, or open one before investing
  in an implementation.
- Keep a pull request focused on one problem.
- Never include credentials, customer data, transcripts, or other sensitive
  evidence in issues, commits, fixtures, or screenshots.

## Commit identity

All commits must be authored with a `@cloudpilot.ai` work email and signed off
for Developer Certificate of Origin compliance.

```bash
git config user.email "you@cloudpilot.ai"
git commit -s -m "Describe the change"
```

See [the commit identity policy](docs/commit-email-policy.md) for setup and
troubleshooting.

## Pull requests

- Use English for code, identifiers, comments, commits, branch names, and pull
  request content.
- Submit exactly one signed-off commit per pull request.
- Run the repository's full build and test suite locally before opening a pull
  request.
- Open pull requests ready for review; do not use draft pull requests.
- Do not reuse a branch from a merged pull request.

To squash a branch to one signed-off commit:

```bash
git reset --soft origin/main
git commit -s -m "Describe the change"
```

Repository-specific contributing guides take precedence when they add stricter
requirements.
