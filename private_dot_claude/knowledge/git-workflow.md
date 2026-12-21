# Git workflow

- Fetch before making changes. Check `git remote get-url origin` before the first commit.
- Commit messages and PR titles: `feat: Summary`, `fix: Summary`, or `chore: Summary` (summary starts uppercase; `chore:` for non-user-facing).
- Ship by owner:
  - `github.com/rkage/*`: commit to main and push without being asked. PRs only when I ask, as drafts.
  - `github.com/mcfio/*` and anything else: branch, commit, push the branch, open a PR for every change, even small ones. Never push to main.
- Several sessions in one repo: see `worktree-workflow.md`.
