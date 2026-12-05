## Stacked PRs

### How It Works

Stacked PRs model branches as a **dependency chain**. Each branch knows its *parent branch*:

```
main ← feature-a ← feature-b ← feature-c
```

Each PR targets the branch below it, not main.

### `git stack` (primary)

Lightweight stack management using `git` + `gh`. No third-party services or extra auth.

**How it works:** Parent relationships are stored in `git config branch.<name>.stack-parent`. The `gh-merge-base` config key is also set so `gh pr create` auto-picks the correct base.

**Important:** `git stack submit` uses `--force-with-lease` when pushing. If someone else pushed to a stacked branch, fetch and reconcile first.

### Plain `gh` + `git` (fallback)

When `git stack` isn't installed, use `gh` CLI + `git` directly.

**Creating a stacked branch:**
```bash
git checkout -b feature/layer-2 feature/layer-1   # branch off parent, not main
git push -u origin feature/layer-2
gh pr create --base feature/layer-1 --title "Layer 2: ..."
```

### Merging a stack

`/pr merge` handles this. Merge bottom-up, one PR at a time, and verify each child retargeted (`gh pr view <PR> --json baseRefName -q '.baseRefName'` must print `main`) before merging the next.

**Do NOT use `--delete-branch`.** GitHub's auto-retarget is a repo setting, not a default. Deleting a base branch auto-closes child PRs, and GitHub won't let you reopen a PR whose base branch no longer exists. Recovery: push current main to the deleted branch name, `gh pr reopen <PR>`, retarget to main, then delete the temporary branch.

**Rebase and squash rewrite SHAs**, so child branches must be rebased onto main before merging; a merge commit preserves SHAs and children recognize parent commits as already merged, so they need nothing. When rebasing, seed `git rebase --onto` from the parent branch's **recorded pre-rebase tip** — before starting, record every branch's tip (`git rev-parse origin/<branch>`) and use those SHAs throughout. Never derive the boundary as `origin/<branch>~1`: that assumes one commit per branch and points mid-slice on a multi-commit PR, so the rebase silently drops commits.

### Norms

- Default to small, focused PRs; stack only when the slices are dependent.
- When starting non-trivial work, propose the stack upfront: list the slices you plan to ship and confirm before implementing.
- A diff-size nudge toward `/pr` is a prompt to reflect on splitting, not a hard rule. Thresholds live in `PR_NUDGE_LINES` / `PR_NUDGE_FILES`.
- Use `git stack` when available. Otherwise use `gh` CLI + `git` for stack management. Standard GitHub PRs are the review surface — reviewers need nothing installed.
- When asking a teammate to review a stack, link the top PR and say "stacked — review bottom-up."
