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

## D006 · 2026-12-08 04:43 ET · Sean Brennan
"GO any items that can be done offline". Claude read "offline" as: work that needs neither Sean nor the network (no fetch, push or GitHub release check). Open questions were not answered, so Claude takes the recommended defaults (global rule "the user away: proceed on the default"): Q006 A (clean-house plan, steps 1.1–1.4; step 1.5 release check waits, it needs GitHub), Q007 A (callers = scripts in this repo only), Q008 A (record L001–L003), Q009 A (Claude corrects CLAUDE.md "Related repos" line on the claude/ branch). Commits stay local until Sean says to push.  ← Q006, Q007, Q008, Q009 (defaults)
Why: Sean away; these items need no input from him.
Affects: branch claude/2026-12-08-clean-house, CLAUDE.md, work_queue.md, W004

## D007 · 2026-12-11 02:41 ET · Sean Brennan
Q012 "(A) Sean is confused why push is requested if Claude is in branch mode. No context given at all (???)": push claude/2026-12-08-clean-house. Q013 "A: Sean runs the demo" (DebugTools update, W009). Q011 "A: Claude fixes it" (gradeExam grading-file name, W005).  ← Q011, Q012, Q013
Why: branch mode already lets Claude push its own claude/ branches; the question was not needed (L007).
Affects: W005, W009, branch claude/2026-12-08-clean-house

## D008 · 2026-12-11 02:45 ET · Sean Brennan
Q010: "This is a private repo designed to collect answers. Walling off student answers is not correct function." Data/ and Rosters/ come off the Never-open list (they had been added on Q010's default, D006); the deny rules drafted for them are not to be pasted. The LoadRoster SECURE password files stay on the list (not part of Sean's answer). Rosters/ stays git-ignored.  ← Q010 (supersedes the Q010 default in D006)
Why: the repo's job is collecting and grading student answers.
Affects: CLAUDE.md "Never open", W005, W006 (tests may use Data/ when needed)
