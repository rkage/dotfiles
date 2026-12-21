# Parallel sessions: one worktree each

Sessions share one git index and working tree, so commits and edits collide (2026-10-01: a commit landed under another session's message).

- Before the first edit in a git repo, run ListAgents. If another session is in the same repo (names start with the repo directory name), use EnterWorktree and work there.
- Ship from the worktree: for `rkage/*`, `git fetch && git rebase origin/main && git push origin HEAD:main`; for other owners, push the branch and open a PR (see `git-workflow.md`). Push promptly; an unpushed worktree drifts.
- Gitignored files (credentials, tfvars) come from the main checkout via `.worktreeinclude`. Change them only there.
- Never touch another session's files or staged changes. Outside a worktree, commit with explicit paths: `git commit -- <paths>`.
- When done, remove the worktree. ExitWorktree `remove` refuses when commits are on `origin/main` but not local `main` (always true after `push origin HEAD:main`); once `git branch -r --contains HEAD` lists `origin/main` and `git status` is clean, pass `discard_changes: true`. The SessionStart hook `worktree-hygiene.sh` removes finished worktrees after an hour idle.
