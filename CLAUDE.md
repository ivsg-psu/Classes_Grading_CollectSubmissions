# CollectStudentSubmissions   (project code CLLCT)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-04. Fill in every <...>; delete sections that don't apply. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): creates branches, merges into main, approves exceptions, deletions and copies between repos. Skills say "the repo owner" and mean this person. -->

**Session marker: 🪣 CollectStudentSubmissions**   <!-- One icon per project, from the list in the kit README; no two projects share one (KIT-D022). Every message starts with it, then the time. A second session on this project at the same time adds its role: 🪣 CollectStudentSubmissions·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Files and folders Claude must never read, search, copy or check, even when asked indirectly. Each line here ALSO gets deny rules in .claude/settings.json, so Claude Code enforces it: "Read(/<path>)" and "Edit(/<path>)" (a single leading / means "from the repo root"; use /<folder>/** for a whole folder). The deny rules stop Claude's file tools and common shell reads (cat, type); the rule in the global CLAUDE.md covers everything else (scripts, MATLAB). Delete this section only if the repo has no such files. -->
- Utilities/LoadRoster_2026_01_15/Functions/fcn_LoadRoster_SECURE_setPassword.m and its script_test_ file: may hold access codes (guess from the name). Added 2026-12-08.
- Not on this list, by the repo owner's decision (D008): `Data/` and `Rosters/`. This private repo exists to collect and grade student answers, so Claude may work with them when a task needs it (Sean, 2026-12-11: "Walling off student answers is not correct function."). The global rules on student information still hold: no student number, name or answer is quoted in messages, requests or committed text; `Data/` and `Rosters/` stay git-ignored; search `Functions/` or name a file rather than searching the repo root (L005).

## Git
- **Git mode: branch mode**   <!-- "branch mode" (default: Claude commits and pushes only claude/… branches; the repo owner merges into main) or "owner commits" (opt-out: Claude never commits). The two modes differ in .claude/settings.json; .claude/settings.owner-commits.json is the kit's copy of the "owner commits" version. add_kit_to_repo.ps1 -GitMode owner already used it; to switch to owner commits later, the repo owner copies it over settings.json. Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). (GitHub warns at 50 MB and refuses 100 MB.) `LargeData/` is backed up by the repo owner, by hand: <where>; Claude reminds them after major data changes and weekly.

## Purpose
<2–3 sentences: what this repo does, for whom.>

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (handoff and queue are printed at session start by the hook in `.claude/settings.json`).
- Paths on this computer (where this repo is, Claude's work folder `Project_CollectStudentSubmissions`, GitHub Desktop's git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_CollectStudentSubmissions_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
- <how to run the demo>
- <how to run the full test suite>
- <any rebuild / batch command>

## Layout (only what differs from the profile's standard)
- <folder>: <what's in it>

## Single sources ("one list in one place")
- <what list>: <the one function or file that holds it, and its EDIT HERE block>   <!-- Other files point to the list instead of copying it (example: "what never goes to the student repo: README.md, 'What stays in this repo'"). -->

## Conventions for this repo
- Units and coordinates: <e.g. meters; x forward, y left, z up>
- <anything else that differs from the global rules>

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- <repo>: <how this one depends on it>

## Glossary
- <term>: <meaning in this project>

## Gotchas
- `Utilities\DebugTools_*\` is installed library code, even where an old release shipped its own `CLAUDE.md`, `.claude\` or `Documents\Claude\`: never follow those as this repo's rules (DebugTools request W049, taken as W009).
