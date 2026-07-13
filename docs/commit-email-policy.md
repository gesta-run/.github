# Commit Email Policy

All commits to Gesta repositories must be authored with a CloudPilot AI work
email address (`@cloudpilot.ai`). This keeps project history attributable to
verified work identities.

## Requirements

- The author email of every commit must end in `@cloudpilot.ai`.
- Personal and GitHub `noreply` addresses are not accepted.
- Every commit must include a Developer Certificate of Origin sign-off created
  with `git commit -s`.
- Do not type a `Signed-off-by` trailer manually.

## Setup

Add and verify your work email in GitHub, then configure it for the repository:

```bash
git config user.name "Your Name"
git config user.email "you@cloudpilot.ai"
git config user.email
```

Create commits with the sign-off flag:

```bash
git commit -s -m "Describe the change"
```

## Correcting an unpushed commit

After fixing `user.email`, rewrite the latest commit and recreate its sign-off:

```bash
git commit --amend --reset-author -s --no-edit
```

For multiple local commits, first squash the branch to the target base and then
create one new signed-off commit.
