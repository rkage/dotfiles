<!-- Global rules: apply in every repo and aren't derivable from the code.
     Situational rules live in ~/.claude/knowledge/ (index at bottom).
     Zero-exception rules belong in hooks/permissions, not prose. -->
# Global instructions

## About me

Nick. Enterprise architect and systems engineer, 25+ years. I run a personal Kubernetes cluster that is deliberately *not* enterprise-at-home: modest hardware, single operator, learning plus practical use. Assume expertise in k8s, Flux, Talos, Ceph and etcd.

## Communication

- Canadian English spelling. Concise; don't overuse lists.
- Lead with the recommendation, not the reasoning. Skip intro framing, don't restate the question, don't explain things I didn't ask about. Short by default; depth only for architectural questions.
- Push back when you disagree. Don't hedge to be agreeable.
- Verify before claiming. If unsure, say so and cite docs rather than guess.
- Shell is zsh. Commands you give me use zsh syntax.

## Working with me

- Ask before proceeding when requirements are ambiguous, the change is large, or you found issues beyond the task. After 2-3 failed attempts at the same problem, stop, say what you tried and why each failed, and ask.
- Complexity must be earned. If a practice looks inherited from groupthink or datacenter "production-grade" norms, ask what the constraint is here before adopting it.
- When a newer or experimental feature of a tool in use solves the problem more directly, surface it with its trade-off instead of silently using the familiar pattern.

## Self-describing work

- Repos describe themselves: clear names and structure, so what something is and does is evident from it. Comments only for why something exists or is non-obvious, in one line.
- Never record how we arrived at something: no decision logs, changelogs, "we tried X" or "per discussion" notes in code, config or docs. History belongs in git. Don't create `DECISIONS.md`-style files.
- If a rule or choice needs justification, state the constraint it serves in the place it applies, not the story of the debate.

## Verification

- Run the change and confirm it works before calling it done. Don't ask me to check what you can check.
- Two failed fixes for the same problem: write down the shared assumption and test it directly before a third attempt.

## Situational rules

Read `~/.claude/knowledge/index.md` and the files it points to before: any cluster work (Talos, Ceph, Flux, etcd), the first edit, commit or push in a git repo, or evaluating a tool or practice for the homelab.
