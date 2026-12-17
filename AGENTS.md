# Auslender SI — AI Assistant Workflow Rules

All AI coding assistants working in this repository MUST follow these rules without exception. Use Windows PowerShell 5.1 syntax in terminal commands (use `;` instead of `&&`).

---

## 1. Project Overview & Verification Commands

| Directory | Stack | Verification Commands |
|---|---|---|
| `frontend/` | React + Vite + TypeScript + Tailwind + Capacitor | `npm run lint`; `npm test`; `npm run build` |
| `backend/content/` | Python process importer | `ruff check backend/content`; `python backend/content/import_process.py backend/content/study-permit/process.json --preview`; `python -m unittest discover -s backend/content -p "test_*.py" -v` |
| `backend/` | Supabase PostgreSQL + Edge Functions + integration tests | `npx.cmd supabase@3.2.0 start`; `node --test tests/backend.test.mjs` *(run inside `backend/`)* |
| `dokumentacija/` | Slovenian project documentation | Manual review |

See [CONTRIBUTING.md](CONTRIBUTING.md) for full team conventions, [`.gitmessage`](.gitmessage) for the commit template, and [`.github/`](.github/) for issue/PR templates.

---

## 2. Mandatory Workflow (Every Change, No Exceptions)

Follow this sequence for every feature, bug fix, refactor, or documentation change:

1. **Issue first:**
   - Before writing code or editing files, search open issues:
     ```powershell
     gh issue list --search "<keywords>"
     ```
   - If no matching issue exists, create one with Description, Acceptance criteria checklist, Area, and Priority:
     ```powershell
     gh issue create --title "<title>" --body "<body>" --label "<label>" --assignee @me
     ```
   - **Fallback if `gh` CLI is missing or not authenticated:** **STOP** before editing code. Output a ready-to-paste issue title and body matching `.github/ISSUE_TEMPLATE/` (`feature.yml` or `bug.yml`) and ask the user to open it on GitHub and provide the issue number `#N`. Do NOT skip creating an issue.

2. **Issue branch from fresh `main`:**
   - Never work or commit directly on `main`.
   - Update `main` and create a branch named `<type>/<N>-<short-slug>` (`feat`, `fix`, `docs`, `test`, `refactor`, `ci`, `chore` — e.g., `feat/15-backend-integration`, `fix/21-null-guard`):
     ```powershell
     git switch main; git pull --ff-only; git switch -c <type>/<N>-<short-slug>
     ```
   - If continuing work on an existing issue branch, sync with `main` via merge (never rebase published commits):
     ```powershell
     git fetch origin; git merge origin/main
     ```

3. **Implement & verify:**
   - Make minimal, focused changes scoped strictly to issue `#N`.
   - Run all relevant checks (`npm run lint`, `npm test`, `npm run build`, `ruff check backend/content`, `python -m unittest ...`, `node --test tests/backend.test.mjs`) before committing.

4. **Commit cleanly:**
   - Stage ONLY files related to `#N` (`git add <file1> <file2> ...`). Never run `git add -A` or `git add .`.
   - Commit under the developer's own Git identity (`user.name` and `user.email`).
   - Follow `.gitmessage` / Conventional Commits:
     - Format: `<type>(<scope>): <short imperative summary> (#<N>)`
     - Allowed types: `feat`, `fix`, `docs`, `test`, `refactor`, `style`, `ci`, `chore`
     - Allowed scopes: `frontend`, `backend`, `ai`, `ci`, `docs`, `repo`
   - Always include the AI traceability trailer (RVIR 4.4 & 5.4):
     ```text
     AI-assisted: <tool-name>
     ```
     (e.g., `AI-assisted: Antigravity`, `AI-assisted: Codex`, `AI-assisted: Claude Code`, `AI-assisted: GitHub Copilot`).

5. **Open PR & mark issue resolved:**
   - Push the issue branch:
     ```powershell
     git push -u origin <type>/<N>-<short-slug>
     ```
   - Open a Pull Request targeting `main` with the assigned reviewer from Section 4, following `.github/pull_request_template.md` and including `Closes #<N>` so GitHub closes the issue on merge:
     ```powershell
     gh pr create --base main --reviewer <reviewer>
     ```
   - Post a brief summary comment on the issue (`gh issue comment <N> --body "..."`). If `gh` is unavailable, provide the exact PR title/body and issue comment for the user to post.
   - If an issue is resolved without a PR (e.g., investigation or non-code task), close it explicitly:
     ```powershell
     gh issue close <N> --reason completed --comment "..."
     ```
   - Merge PRs via **"Create a merge commit"** (preserves commit history for RVIR 4.1 & 4.4) after peer approval and passing CI, then delete the issue branch locally and on GitHub.

6. **Explain to the developer (RVIR Quiz Rule):**
   - In your final reply, briefly explain what changed and why so the responsible student fully understands every line for the individual RVIR quiz.

---

## 3. Hard Prohibitions

- **NEVER** commit or push directly to `main`.
- **NEVER** run `git push --force`, `git rebase`, or `git commit --amend` on already published commits (RVIR 4.7).
- **NEVER** merge your own PR without at least 1 peer approval.
- **NEVER** use `git add -A` or `git add .` (pre-existing local/untracked files may exist).
- **NEVER** commit `.env`, `.env.local`, `.env.*` (only `.env.example` belongs in Git), API keys, tokens, or signing keystores (`.jks`, `.keystore`).
- **NEVER** pass `--no-verify` to Git commands.

---

## 4. Team Ownership & Reviewer Rotation

Every PR requires at least **1 peer review** from the designated reviewer:

| Area | Owner | Primary Reviewer |
|---|---|---|
| **Backend** | Veljko Stojanović (`@Vstojanovic-dev`) | `@novakoviclola0-cpu` |
| **Frontend** | Lola Novaković (`@novakoviclola0-cpu`) | `@FZS187` |
| **AI & CI/CD maintenance** *(after #10)* | Filip Sekulović (`@FZS187`) | `@Vstojanovic-dev` |
