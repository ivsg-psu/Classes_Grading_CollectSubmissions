# Decisions: CollectStudentSubmissions
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-04 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

## D002 · 2026-12-04 02:23 ET · Sean Brennan
"Q001 (A)": Sean runs the collection in his own MATLAB; Claude first fixes the line-464 bug on a claude/ branch.  ← Q001
Why: the roster and the rclone sign-in already live in Sean's MATLAB.
Affects: W001, script_Exam1_CollectSubmissions.m

## D003 · 2026-12-04 02:24 ET · Sean Brennan
"The assignment we are working on is Week10_Exam2"  ← Q002
Why: current assignment.
Affects: W001, W002

## D004 · 2026-12-04 02:56 ET · Sean Brennan
"Q004 (A)": untrack Data/roster_2026_01_06.csv with git rm --cached on a claude/ branch; the file stays on disk and in old history.  ← Q004
Why: student data should not be in git; Data/ is already git-ignored.
Affects: Data/roster_2026_01_06.csv, branch claude/2026-12-04-untrack-roster (e3dbd13)

## D005 · 2026-12-04 11:42 ET · Sean Brennan
"Question 005, a, please proceed!": apply the full change list (1.1–1.9) to script_demo_CollectSubmissions.m on a claude/ branch, including copying the newer installer (repo owner's OK for the copy between repos).  ← Q005
Why: bring the demo to IVSG bootstrap v1.2, with VDCore's script_demo_VDCore.m as the model.
Affects: W003, script_demo_CollectSubmissions.m, Installer/fcn_DebugTools_autoInstallRepos.m, branch claude/2026-12-04-demo-bootstrap-v1.2 (19262a3)
