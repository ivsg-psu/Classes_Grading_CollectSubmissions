# Handoff — 2026-12-08 01:45 ET
Was doing: nothing active. Last work (2026-12-04): demo moved to IVSG bootstrap v1.2 (W003 part, D005), then a pre-merge fix; Sean tested the install (runs well, 12-04 16:55). Then proposed a 1–2 hour "clean house" plan (Q006).
Files touched (uncommitted): all kit files untracked (CLAUDE.md, .claude/*, Documents/Claude/*, Documents/Documentation_CollectStudentSubmissions_template.md); .gitignore modified (kit entries); Installer/fcn_DebugTools_autoInstallRepos.m modified by Sean's 12-04 install run, now identical to Utilities/DebugTools_2026_12_04 (checked 12-08 01:45). All covered by the ready commit message below. Sean's own script_Exam2_CollectSubmissions.m is untracked and left out; Claude never edits it.
Branches pushed, waiting on Sean to merge (all from origin/main, different files):
  - claude/2026-12-04-exam1-loop-fix (a53e1f5): W001, line-464 fix
  - claude/2026-12-04-untrack-roster (e3dbd13): D004
  - claude/2026-12-04-demo-bootstrap-v1.2 (19262a3, 3843e5f): D005; PR link https://github.com/ivsg-psu/Classes_Grading_CollectSubmissions/pull/new/claude/2026-12-04-demo-bootstrap-v1.2
  Checkout is on claude/2026-12-04-demo-bootstrap-v1.2.
Running now: nothing
Next step: when Q006 is answered, start the clean-house plan step 1.1: list signatures/defaults of the 10 functions in Functions/ and every call site (demo, script_Exam1/Exam2 read only, test scripts). Then 1.2 static sweep (Code Analyzer on all 21 files via matlab -batch claudeRun_, pattern search), 1.3 hidden test runs (read each test first; never run ones that reach OneDrive/rclone or could email: confirmSubmissions, confirmGrades, loopOverCollections), 1.4 fixes with failing tests on claude/2026-12-04-latent-bugs (W004 included), 1.5 release check (latest GitHub release vs main).
Open questions: Q006, Q007, Q008, Q009 (all in work_queue.md, Waiting on the user)
Waiting on the user: Q006–Q009; merging the three branches above
Requests: none sent, none received (shared folder Requests\CollectStudentSubmissions: nothing new at 12-07 21:30)
Gotchas found this session: no L-items yet (Q008 asks whether to record three of Claude's own slips). Data\ is now off the MATLAB path (ProjectFolders = Functions only): any code that found a Data file by bare name will now fail. loopOverCollections expects assignmentString as the bare name ('Week10_EXAM2'), it adds 'SUBMISSION_' and '_' itself; it errors if Rosters\ is missing.
Commit message ready: Project_CollectStudentSubmissions\commits\CollectStudentSubmissions\commit_message_CollectStudentSubmissions_2026_12_08_0145_PASTE_THIS.txt (kit files + .gitignore + Installer refresh; not yet committed; intended for the current branch claude/2026-12-04-demo-bootstrap-v1.2 unless Sean says otherwise; leave out script_Exam2 and anything git-ignored)
Context not carried over: the 12-04 sessions were compacted once; details are in this file, work_queue.md, decisions.md and Project_CollectStudentSubmissions\commits\git_operations_log.txt. Helper scripts: Project_CollectStudentSubmissions\scratch\bootstrap_tools.py (md5/splice of the bootstrap block), claudeRun_checkDemo.m (Code Analyzer).
