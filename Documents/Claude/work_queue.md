# Work queue: CollectStudentSubmissions   (updated 2026-12-08)
Next IDs: Q014 · S001 · W010 · D008 · T001 · B002 · L008 · R001
<!-- Kit v0.9. Read at session start by the startup hook (first ~120 lines), so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. -->

## Now
*What Claude is actively doing; at most two items, each with what "done" looks like.*
- 

## Next
*Ordered. Format: `W### [P1|P2|P3] Title — done when: … — links: Q/D/B IDs`*
- W001 [P1] Fix Exam1 loop bug (line 464) — committed a53e1f5 on claude/2026-12-04-exam1-loop-fix, pushed; waiting on Sean to merge. Still open: rosterTable is only made inside the `if 1==0` block (needs it in Sean's workspace) — links: D002.
- W002 [P1] Set up collection for Week10_Exam2 — Sean owns script_Exam2_CollectSubmissions.m (his, 2026-12-04 02:58; Q003 closed). Claude does not edit it. At 02:58 it still read Week06_EXAM1 (lines 380, 383) and correctAnswers_Exam01 (line 301); pointed out to Sean — links: D003.
- W003 [P3] Bring repo to IVSG template v1.2 (style review 2026-12-04: pre-v1.x installer, no arguments blocks, missing tests for gradeExam/updateLog2, copy-paste headers, Laps/LoadRoster leftovers in README and Documents) — own work item via skill repo-migration; nothing edited yet. 2026-12-04: change list for script_demo_CollectSubmissions.m drafted in chat, using VDCore's script_demo_VDCore.m (bootstrap v1.2) as the model; Installer differs from VDCore's (git diff: +1682/−485). Demo part DONE (D005) and MERGED into main by Sean 2026-12-08 ~03:22 (PR #1, 42196ed); Code Analyzer 2 messages (DEFNU line 412, AGROW line 417, both old code). Rest of W003 (functions' arguments blocks, tests, headers, README) still open — links: D005.
- W004 [P2] fcn_CollectSubmissions_loopOverCollections input bugs — FIXED 2026-12-08 on claude/2026-12-08-clean-house (B001, local commit, not pushed); guard: BUG case 90001 in its test script. Waiting on Sean: push OK and merge.
- W005 [P1] (Sean light) FIXED 2026-12-11 on claude/2026-12-08-clean-house (Q011 A, D007): the grading file name now uses the assignment string; new test script script_test_fcn_CollectSubmissions_gradeExam.m (made-up students in tempdir; DEMO 10001 and BUG 90001 PASSED hidden). Still for Sean (W002): script_Exam2_CollectSubmissions.m line 383 still sets assignmentString = 'Week06_EXAM1'. Original finding: gradeExam line 242 hard-codes the grading file name `SUBMISSION_Week06_EXAM1_<number>_GRADING.txt` and the folder `pwd\Data\CloudMirror`, so Exam 2 grading files would be written under the Exam 1 name (found by the 2026-12-08 sweep; not changed: the name is part of Sean's grading flow). Fix: pass the assignment string in (it is already the 1st input). Needs Sean's OK (Q011) — links: W002, D003.
- W006 [P2] Only 1 of 10 test scripts can run without OneDrive, rclone or Data\ (setRcloneFolder; it passed 2026-12-08). Give each test a small made-up fixture in a temp folder so the suite can run offline and hidden — links: W003.
- W007 [P3] Tidy-ups from the 2026-12-08 Code Analyzer sweep (24 files, 12 messages, list in handoff): archiveChanges lines 225–291 mix tabs and spaces (logic correct); gradeExam line 230 `return` after `error` never runs, and the `if 1==0` block (line 256 on) uses thisAnswerCellArray, which is never set; AGROW notes in old test helpers.
- W008 [P2] (Unattended) Project code KT -> CLLCT in CLAUDE.md line 1 and claude_app_project_instructions.md line 8 (Kit request W067, taken 2026-12-11 02:26). Done 2026-12-11 on claude/2026-12-08-clean-house; no KT- IDs were in use.
- W009 [P2] (Sean light) Move this repo's DebugTools install from DebugTools_2026_12_04 to DebugTools_2026_12_11 (DebugTools request W049, taken 2026-12-11 02:26): the old release shipped DebugTools' own Claude files inside Utilities\. Needs the installer, which downloads from GitHub: Sean runs the demo in his MATLAB while online (guess from the demo's code, lines 476–588: the installer looks up DebugTools by name, not by a pinned release; not yet run), or OKs Claude doing it (Q013). Until then, CLAUDE.md Gotchas says not to follow those files.

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- Q006–Q008: defaults taken 2026-12-08 04:43 on Sean's "GO any items that can be done offline" (D006): Q006 A (steps 1.1–1.4 now; 1.5 release check waits for network), Q007 A, Q008 A (L001–L003). Sean may still override any of them.
- Q010 (asked 2026-12-08 ~04:50, after slip L005; default A taken because Sean is away, on branch claude/2026-12-08-clean-house, uncommitted) Put Data/, Rosters/ and the LoadRoster SECURE_setPassword files on CLAUDE.md's Never-open list, git-ignore Rosters/, and have Sean paste the deny rules from `C:\Users\snb10\Desktop\Claude\Project_CollectStudentSubmissions\scratch\never_open_deny_rules_2026_12_08.txt` into .claude/settings.json? A: yes, as written (Claude then cannot read the exam answer files in Data/) · B: Data/ only · C: Sean edits the list.
- Q011, Q012, Q013: answered 2026-12-11 02:41 (D007): Claude fixes W005; push the branch; Sean runs the demo for W009.
- Q009: closed without an edit. CLAUDE.md line 42 already names the shared Requests folder (fixed by the kit update 549f412, now on main; checked 2026-12-08 04:44).

### Tests to run
*T-step ranges and the design file they are in.*
- 

## Blocked
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- B001 loopOverCollections input handling (W004)   (found 2026-12-04 by Claude; reproduced 2026-12-08)
  Symptom: (1) a 7-input call errors at line 204 (`varargin{1}` read when `3 <= nargin`, but exitCounter is the 8th input); (2) figNum is never set unless a 9th input is given and is not -1 or [], so line 231 `if figNum<-1` errors for 8-input calls, figNum=-1 and figNum=[]; (3) updatedRosterTable is only set inside the loop, so exitCounter=0 or a blocked turn leaves the output unassigned.
  Expected: 7, 8 and 9-input calls run; figNum=-1 means fast mode, [] means no plots; output is always set.
  Repro: `C:\Users\snb10\Desktop\Claude\Project_CollectStudentSubmissions\scratch\claudeRun_B001.m` (exitCounter=0, so no download, archive, grading or email runs). Case (1) cannot be run safely (default exitCounter=inf starts the real loop): fixed by reading.
  Status: closed 2026-12-08. Cause: copied input-check template read the wrong nargin count, and figNum had no default. Fix: Functions/fcn_CollectSubmissions_loopOverCollections.m (8 <= nargin; figNum defaults to [] or -1 in fast mode; output set before the loop). Guard: BUG case 90001 in script_test_fcn_CollectSubmissions_loopOverCollections.m (reproduced 4 of 4 failing before, 4 of 4 passing after; section run hidden, PASSED). No new rule needed.

## Parked / Someday
- 

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- L001 (Claude's slip, recorded 2026-12-08 04:45 per Q008 A default, D006) Times written before reading the clock (12-04 ~02:26 and 16:56/57). Guard: read the clock as the last step before every timed line, including log lines → proposed layer: skill git-workflow (§3a log lines).
- L002 (Claude's slip, recorded 2026-12-08 04:45, D006) Fetch and push under 30 s apart (12-04 16:55). Guard: after a fetch, wait 30 s before the push; log both times → proposed layer: skill git-workflow (§3a).
- L003 (Claude's slip, recorded 2026-12-08 04:45, D006) Demo passed 'SUBMISSION_Week01_HW01_' to loopOverCollections without reading how the function uses assignmentString; fixed 3843e5f. Guard: read the callee's handling of each input before writing a call → proposed layer: skill matlab-ivsg-style.
- L004 (Sean, 2026-12-08 01:53) "Estimates as clock times, please." Claude had written "1–2 hour" in Q006; the global rule already says Eastern clock start–end times. Guard: no durations in questions or work-queue text → proposed layer: global (already there; consider a check in the session-handoff skill).
- L007 (Claude's slip, Sean 2026-12-11 02:41: "Sean is confused why push is requested if Claude is in branch mode. No context given at all (???)") Claude asked to push its own claude/ branch, which branch mode already allows, and the question did not say why it was asked (Claude had held the push only because D006 read "offline" as no network). Guard: in branch mode, push claude/ branches after each batch without asking; if a push is held back, the question says why → proposed layer: skill git-workflow §3.
- L006 (Sean, 2026-12-11 02:40) "If session ever stops with open questions, please post open questions in clickable interface." Guard: every turn that ends with questions still open posts them (up to three, same IDs and entries) with the question tool, even when they were posted before → proposed layer: global (Questions from Claude).
- L005 (Claude's slip, 2026-12-08 ~04:45, reported to Sean at once) Two Glob calls (`**/*.m`, then `*.m`, which this tool also runs through subfolders) from the repo root listed file names inside Data\Archive and Data\CloudMirror, which hold student submission folders named by student number. Nothing was opened; the names are not copied into any file or message. Cause: Data\ is not on this repo's Never-open list (that section is still the template placeholder), and Claude searched from the repo root. Guard: (1) Glob/Grep only in Functions\ or with a path to a named file, never from the repo root; (2) put Data/ on the Never-open list with deny rules (Q010) → proposed layer: project CLAUDE.md + skill folder-access ("Glob patterns search subfolders; never search from a repo root that holds student data").

## Done (last two weeks)
- 2026-12-04 Untracked Data/roster_2026_01_06.csv (D004), e3dbd13 on claude/2026-12-04-untrack-roster, pushed; waiting on Sean to merge.
- 2026-12-04 Project set up from Claude_BrennanStarterKit (core, matlab).
