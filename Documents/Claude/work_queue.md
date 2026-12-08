# Work queue: CollectStudentSubmissions   (updated 2026-12-08)
Next IDs: Q010 · S001 · W005 · D006 · T001 · B001 · L001 · R001
<!-- Kit v0.9. Read at session start by the startup hook (first ~120 lines), so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. -->

## Now
*What Claude is actively doing; at most two items, each with what "done" looks like.*
- 

## Next
*Ordered. Format: `W### [P1|P2|P3] Title — done when: … — links: Q/D/B IDs`*
- W001 [P1] Fix Exam1 loop bug (line 464) — committed a53e1f5 on claude/2026-12-04-exam1-loop-fix, pushed; waiting on Sean to merge. Still open: rosterTable is only made inside the `if 1==0` block (needs it in Sean's workspace) — links: D002.
- W002 [P1] Set up collection for Week10_Exam2 — Sean owns script_Exam2_CollectSubmissions.m (his, 2026-12-04 02:58; Q003 closed). Claude does not edit it. At 02:58 it still read Week06_EXAM1 (lines 380, 383) and correctAnswers_Exam01 (line 301); pointed out to Sean — links: D003.
- W003 [P3] Bring repo to IVSG template v1.2 (style review 2026-12-04: pre-v1.x installer, no arguments blocks, missing tests for gradeExam/updateLog2, copy-paste headers, Laps/LoadRoster leftovers in README and Documents) — own work item via skill repo-migration; nothing edited yet. 2026-12-04: change list for script_demo_CollectSubmissions.m drafted in chat, using VDCore's script_demo_VDCore.m (bootstrap v1.2) as the model; Installer differs from VDCore's (git diff: +1682/−485). Demo part DONE (D005): 19262a3 on claude/2026-12-04-demo-bootstrap-v1.2, pushed; bootstrap md5 matches template; Code Analyzer 2 messages (DEFNU line 412, AGROW line 417, both old code). Install tested by Sean in his MATLAB, runs well (2026-12-04 16:55). Pre-merge review 16:55: fixed assignmentString format ('Week01_HW01', not 'SUBMISSION_…_') and Rosters/ creation, 3843e5f, pushed. Waiting on Sean: merge. Rest of W003 (functions' arguments blocks, tests, headers, README) still open — links: D005.
- W004 [P2] fcn_CollectSubmissions_loopOverCollections input bugs (found 2026-12-04, not fixed): line 203 checks `3 <= nargin` before reading varargin{1} (exitCounter is the 8th input, so a 7-input call errors); figNum is never set when not given, so line 231 `if figNum<-1` errors. Fix via skill debugging, with a test.

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- Q006 (asked 2026-12-04 17:00) Approve the 1–2 hour "clean house" plan (caller contract, static sweep, hidden test runs, fixes with tests, release check)? A: as proposed · B: sweep and tests only, fixes later · C: Sean edits the plan.
- Q007 (asked 2026-12-04 17:00) Which other repos or scripts call CollectSubmissions functions? A: only the scripts in this repo · B: Sean names them.
- Q008 (asked 2026-12-07 21:30) Record Claude's three unrecorded slips as L-items? (1) times written before reading the clock, 12-04 ~02:26 and 16:56/57; (2) fetch and push under 30 s apart, 12-04 16:55; (3) demo passed 'SUBMISSION_Week01_HW01_' to loopOverCollections without reading how it uses assignmentString, fixed 3843e5f. A: as L001–L003, layer "skill" (git-workflow for 1–2, matlab-ivsg-style for 3) · B: leave them out.
- Q009 (asked 2026-12-08 00:24) The Kit session (KIT-D052) asks to correct CLAUDE.md line 42 ("Related repos"), which still says change requests go to `<that repo>\Documents\Claude\requests\` (KIT-D049); new home is the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<repo folder>\` (skill change-requests). Claude does not edit CLAUDE.md on another session's request alone. A: Claude corrects that one line on a claude/ branch, Sean merges · B: Sean edits it himself.

### Tests to run
*T-step ranges and the design file they are in.*
- 

## Blocked
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- 

## Parked / Someday
- 

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- 

## Done (last two weeks)
- 2026-12-04 Untracked Data/roster_2026_01_06.csv (D004), e3dbd13 on claude/2026-12-04-untrack-roster, pushed; waiting on Sean to merge.
- 2026-12-04 Project set up from Claude_BrennanStarterKit (core, matlab).
