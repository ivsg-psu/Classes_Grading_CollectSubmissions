# Handoff — 2026-12-11 02:50 ET
Latest (2026-12-11): Sean answered Q011 A, Q012 A, Q013 A (D007). Branch claude/2026-12-08-clean-house pushed (9777266, f150813) plus W005 fix (gradeExam file name, new test script). W009 waits on Sean running the demo online (DebugTools update). Exam2 script line 383 still says Week06_EXAM1 (Sean's file, W002). Reading a file under Utilities\DebugTools_2026_12_04 loads that folder's own CLAUDE.md: ignore it (W009).

# Earlier handoff — 2026-12-08 04:47 ET
Was doing: Sean's "GO any items that can be done offline" (04:43, D006). Defaults taken: Q006 A (steps 1.1–1.4), Q007 A, Q008 A (L001–L003). Q009 closed (CLAUDE.md line 42 was already right on main).
Branch: claude/2026-12-08-clean-house (from main 42196ed, --no-track). One local commit (this batch); NOT pushed: "offline" read as no network; Sean says when to push.
Done this batch:
  - W004/B001 fixed in Functions/fcn_CollectSubmissions_loopOverCollections.m; guard BUG case 90001 in its test script (4/4 failing before, 4/4 passing after; section run hidden, PASSED; Code Analyzer 0 messages on the function).
  - Step 1.2 sweep: Code Analyzer on 24 files (Functions\ + demo + Exam1/Exam2 read only): 12 messages; real ones -> W005 (gradeExam names grading files Week06_EXAM1 for every exam, P1, Q011) and W007 (tidy-ups).
  - Step 1.3: only script_test_fcn_CollectSubmissions_setRcloneFolder can run without OneDrive/rclone/Data; it PASSED hidden. Others -> W006 (offline fixtures).
  - Slip L005: two Glob calls from the repo root listed names inside Data\ (student-number folders). Reported to Sean at once. Guard: CLAUDE.md Never-open now lists Data/, Rosters/ and the LoadRoster SECURE files, plus "never search from the repo root"; Rosters/ git-ignored. Deny rules for Sean to paste: Project_CollectStudentSubmissions\scratch\never_open_deny_rules_2026_12_08.txt (Q010).
  - Step 1.1 partial: loopOverCollections callers = demo line 403 and its own test; no interface changed, so the full caller table was not needed this batch.
Not done: step 1.5 release check (needs GitHub). Full caller table for all 11 functions (needed before W003 arguments-block work).
Note for Sean: Data/roster_2026_01_06.csv is still tracked on main; claude/2026-12-04-untrack-roster (e3dbd13) removes it when merged.
Branches pushed, still waiting on Sean to merge: claude/2026-12-04-exam1-loop-fix (a53e1f5, W001), claude/2026-12-04-untrack-roster (e3dbd13, D004).
Running now: nothing
Next step: Sean's answers to Q010 (Never-open list) and Q011 (gradeExam file name); push OK for claude/2026-12-08-clean-house. Then W005 if Q011 A, W006 fixtures.
Requests (2026-12-11 02:26): four received and receipted. Kit W067 (code CLLCT) -> W008, Done f150813 (local). Kit W078 (commit files renamed by hook) -> Done, no such rule. Kit W064 (survey) -> answered. DebugTools W049 (old DebugTools install holds its Claude files) -> W009 Taken; install update waits on Sean (Q013).
Gotchas: Glob `*.m` searches subfolders too (L005). Every test script except setRcloneFolder's reaches OneDrive or Data\: never run them from Claude. loopOverCollections with exitCounter=0 runs no turn: a safe way to test its input handling.
Helper scripts (scratch): claudeRun_B001.m, claudeRun_B001_testSection.m, claudeRun_sweep.m, claudeRun_safeTests.m.
