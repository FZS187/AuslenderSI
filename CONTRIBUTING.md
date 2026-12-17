# Contributing to Auslender SI

This guide defines the team's Git workflow, branching model, commit conventions, code review rotation, and AI traceability practices.

---

## 1. One-Time Local Setup

Run these commands in **Windows PowerShell** from the repository root (`d:\AuslenderSI` or your local clone):

```powershell
git config user.name "Your Name"
git config user.email "your-github-email@example.com"
git config commit.template .gitmessage
```

Verify your configuration:

```powershell
git config --list --local
```

> **Optional (`gh` CLI):** If you use the GitHub CLI to create issues and PRs from the terminal, authenticate once with:
> ```powershell
> gh auth login
> ```

---

## 2. Team Roles & Reviewer Rotation

Every pull request requires **at least 1 peer review** from the designated reviewer before merging into `main`:

| Area | Owner | Primary Reviewer |
|---|---|---|
| **Backend** | Veljko Stojanović (`@Vstojanovic-dev`) | `@novakoviclola0-cpu` |
| **Frontend** | Lola Novaković (`@novakoviclola0-cpu`) | `@FZS187` |
| **AI & CI/CD maintenance** *(after #10)* | Filip Sekulović (`@FZS187`) | `@Vstojanovic-dev` |

---

## 3. Step-by-Step Development Workflow

We use a **branch-per-issue** workflow. Every code or documentation change starts from a tracked GitHub Issue.

### Step 1: Create or pick an Issue
- Open a GitHub Issue using the **Feature** or **Bug report** form before writing code.
- Note the issue number `#<N>` (e.g., `#15`).

### Step 2: Update `main` and create an issue branch
Always branch from an up-to-date `main`:

```powershell
git switch main
git pull --ff-only
git switch -c <type>/<N>-<short-slug>
```

Allowed branch `<type>` prefixes: `feat`, `fix`, `docs`, `test`, `refactor`, `ci`, `chore`.

Examples:
- `feat/15-backend-integration`
- `fix/45-login-error`
- `ci/10-github-actions-and-templates`

### Step 3: Implement and make small, focused commits
- Stage only the files relevant to your change (avoid `git add -A` or `git add .` when untracked local files exist).
- Commit using the [Conventional Commits](#4-commit-message-convention) format below.

### Step 4: Sync with `main` if needed
If `main` has moved forward while you worked on your branch, merge `origin/main` into your branch (do not rebase published branches):

```powershell
git fetch origin
git merge origin/main
```

### Step 5: Push and open a Pull Request
```powershell
git push -u origin <type>/<N>-<short-slug>
```

Open a PR targeting `main`:
- Complete every section of `.github/pull_request_template.md`.
- Link the issue with `Closes #<N>`.
- Request review from your assigned peer reviewer (see the rotation table above).

### Step 6: Merge and clean up
- After **1 peer approval** and passing CI checks, merge using **"Create a merge commit"** (this preserves individual commit history required for RVIR 4.1 & 4.4).
- Delete the issue branch on GitHub and locally after merge:

```powershell
git switch main
git pull --ff-only
git branch -d <type>/<N>-<short-slug>
```

---

## 4. Commit Message Convention

We follow **Conventional Commits** tied to GitHub issue numbers:

```text
<type>(<scope>): <short imperative summary> (#<issue>)
```

- **Types:** `feat`, `fix`, `docs`, `test`, `refactor`, `style`, `ci`, `chore`
- **Scopes:** `frontend`, `backend`, `ai`, `ci`, `docs`, `repo`
- **Subject line:** imperative mood, max ~72 characters, always end with `(#<issue>)`
- **Optional body:** explain *why* the change is needed when non-obvious
- **Optional footers:** `Closes #<issue>`, `Refs #<issue>`, `AI-assisted: <tool>`

### Good Examples

```text
feat(backend): add residency permit steps endpoint (#15)
```

```text
fix(frontend): prevent crash when session token expires (#45)
```

```text
ci(repo): add commit template, contributing guide, and templates (#10)

AI-assisted: Antigravity
```

### Bad Examples (Avoid)

- `page - postopki` *(missing type, scope, imperative summary, and issue number)*
- `package lock` *(vague description, no type/scope/issue reference)*

---

## 5. AI-Assisted Code Traceability (RVIR 4.4 & 5.4)

Using AI coding assistants is allowed, provided attribution and ownership remain transparent:

1. **Commit under your own Git identity:** Never commit under a bot or generic name—`user.name` and `user.email` must be yours.
2. **Add the commit trailer:** Whenever an AI tool helped draft or modify a commit, include:
   ```text
   AI-assisted: <tool>
   ```
   (for example, `AI-assisted: Antigravity`, `AI-assisted: GitHub Copilot`, or `AI-assisted: Claude Code`).
3. **Fill the PR *AI Usage* section:** Briefly state which parts were AI-assisted and who reviewed/verified them.
4. **Own every line:** You must understand all committed code and be able to explain it during peer review and the individual quiz.

---

## 6. Hard Rules

- **No direct pushes to `main`:** All changes must go through a Pull Request with at least 1 peer review.
- **No force-push or history rewriting:** Never run `git push --force` on shared branches or rewrite published commit history.
- **No secrets or `.env*` files:** Never commit API keys, tokens, signing keystores (`.jks`, `.keystore`), or `.env` / `.env.local` files. Only `.env.example` belongs in Git.
