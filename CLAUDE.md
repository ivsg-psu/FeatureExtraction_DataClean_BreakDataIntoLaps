# BreakDataIntoLaps   (project code LAPS)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-27. Fill in every <...>; delete sections that don't apply. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): reviews and merges into main (in branch mode Claude makes its own claude/ branches, KIT-D053; in owner-commits mode the owner makes them), approves exceptions, deletions and copies between repos. Skills say "the repo owner" and mean this person. -->

**Session marker: 🏁 BreakDataIntoLaps**   <!-- One icon per project, from the list in the kit README; no two projects share one (KIT-D022). Every message starts with it, then the time. A second session on this project at the same time adds its role: 🏁 BreakDataIntoLaps·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Files and folders Claude must never read, search, copy or check, even when asked indirectly. Each line here ALSO gets deny rules in .claude/settings.json, so Claude Code enforces it: "Read(/<path>)", "Edit(/<path>)" and "Bash(*<distinctive part of the name>*)" (a single leading / means "from the repo root"; use /<folder>/** for a whole folder). Never "//C:/...": with the colon it matches nothing (sandbox test 2026-12-07). The Read rule stops Claude's file tools and cat; only the Bash rule stops Windows type and Get-Content; the rule in the global CLAUDE.md covers everything else (scripts, MATLAB, wildcard names). Delete this section only if the repo has no such files. -->
- (none: Sean Brennan, 2026-12-27)

## Git
- GitHub: ivsg-psu/FeatureExtraction_DataClean_BreakDataIntoLaps
- **Git mode: branch mode**   <!-- "branch mode" (default: Claude commits and pushes only claude/… branches; the repo owner merges into main) or "owner commits" (opt-out: Claude never commits). The two modes differ in .claude/settings.json. To switch modes, the repo owner runs the kit's update_repo_kit.ps1 -GitMode branch (or owner): it changes this line and the settings together, keeping the repo's own rules. Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). (GitHub warns at 50 MB and refuses 100 MB.) No `LargeData/` folder yet.

## Purpose
A MATLAB library that cuts a recorded path (N x 2 or N x 3 points) into "laps": every portion that meets a start zone, then an optional excursion zone, then an end zone. It returns the laps as paths or as row indices, plus the parts before the first and after the last lap. (from README.md, checked against `Functions/fcn_Laps_breakDataIntoLaps.m`)
It is for IVSG field data, where a vehicle drives the same area many times in one recording, such as laps of the Larson Test Track. (from README.md, "About The Project")
State: release `BreakDataIntoLaps_2026_12_27` adds Name=Value optional inputs; the older form, by position, still works. The repo follows IVSG template v1.10. (from Documents/Documentation_Laps_ReleaseNotes.md and the header of script_demo_Laps.m)

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (the kit's start-up hook, installed on each computer, shows Claude the top of the handoff and the open work at session start).
- Paths on this computer (where this repo is, Claude's work folder `Project_BreakDataIntoLaps`, git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_BreakDataIntoLaps_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
For Claude's runs, skill `matlab-from-claude` first; see Gotchas for what the demo changes.
- Demo: `script_demo_Laps` in the repo root. It also installs the dependencies and sets the path, so it comes first in a new MATLAB session; then it opens the demo menu. Without a person: `setenv('MATLABFLAG_LAPS_DEMO_MENU_RESPONSES','1|2|3|4|5|6|q')` first. (from script_demo_Laps.m, "The demo menu")
- One test: `script_test_fcn_Laps_<name>`, one script for each of the 13 functions. (from Functions/)
- All tests and the release check: `fcn_DebugTools_testRepoForRelease('_Laps_', 999999)` from the repo root, after the demo. It does not stop at a failure: read its last lines, "TEST RESULTS". (from script_demo_Laps.m, "Check if repo is ready for release")
- Rebuild or batch command: none.

## Layout (only what differs from the profile's standard)
- `Data/`: no data files; the sample paths are made in code by `fcn_Laps_fillSampleLaps`. (from Data/README_DATA.md)
- `DemoScripts/`: six demos played as panels, each with `Documents/Documentation_Laps_DemoExplanation_<topic>.md`. (from script_demo_Laps.m, `demoList`)
- Documents about the code are named `Documentation_Laps_...`, after the short name, as the template does. (from Documents/)
- `Utilities/`: made by the demo, git-ignored, one folder per installed library. Never edit it. (from .gitignore:35)
- `dependencies.json`: first written by RepoCensus (commit fea6c32), now by hand: only PathClass, the one library this repo's code calls.

## Single sources ("one list in one place")
- Repo settings and path folders: "Settings for this repo (EDIT HERE)" in the demo. (from script_demo_Laps.m)
- Dependencies: `dependencies.json`. The list of demos: `demoList` (EDIT HERE) in the demo. (from script_demo_Laps.m)
- Release notes: `Documents/Documentation_Laps_ReleaseNotes.md`; the README and the demo's revision history only point to it.
- `fcn_Laps_demoPanels`, `fcn_Laps_demoMenu`, `fcn_Laps_demoIcon` and their tests are renamed copies from Errata_MATLAB_Templates: a fix goes to that repo first.
- Zone detection and lap matching: `fcn_Laps_breakDataIntoLapIndices`; `fcn_Laps_breakDataIntoLaps` only slices the path by its indices. (from fcn_Laps_breakDataIntoLaps.m:14-18)
- Zone formats (point or segment) and the 3D-to-2D flattening: `fcn_Laps_checkZoneType`. (from its "Main code")
- Install code: the "IVSG BOOTSTRAP" block is copied verbatim from Errata_MATLAB_Templates; never edit it here. (from the first lines of that block)   <!-- Other files point to the list instead of copying it (example: "what never goes to the student repo: README.md, 'What stays in this repo'"). -->

## Conventions for this repo
- Units and frame: any flat X-Y frame in any one unit, as long as the zones use the same. (D003) The sample laps and the demos are in meters. (from fcn_Laps_fillSampleLaps.m)
- Coordinates: columns [X Y] or [X Y Z]; laps are found from X and Y only, and Z is kept in the outputs. (from fcn_Laps_breakDataIntoLaps.m:58-63)
- Point zone: `[radius num_points X Y]`; radius and num_points are greater than zero, and points must be strictly inside the radius. (from fcn_Laps_breakDataIntoLaps.m:28-32, fcn_Laps_checkZoneType.m)
- Segment zone: `[X_start Y_start; X_end Y_end]`; a crossing counts only in one direction: seen along the path's travel, the segment starts on the right and ends on the left. (from the header of fcn_Laps_findSegmentZoneStartStop.m)
- Optional inputs are Name=Value (`EndZone`, `ExcursionZone`, `MinPointsInZone`, `LineSpec`, `FigNum`), always written in full. The older form, by position, is kept for existing callers. `FigNum=-1` is fast mode. (from README.md, "Calling Convention", checked in the arguments blocks)
- Inputs are checked with MATLAB's own functions, each error with its own ID, `Laps:<function>:<what>`. (from Functions/)
- MATLAB: tested release R2025b; needs R2021a or later. (from `ExpectedRelease` in script_demo_Laps.m, and README.md, "Installation")

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- Errata_Tutorials_DebugTools: the installer and the release check only; the functions here do not call it. (from Installer/ and a search of Functions/)
- PathPlanning_PathTools_PathClassLibrary: `fcn_Path_findProjectionHitOntoPath` finds segment crossings; `fcn_Path_fillRandomPathsAboutPath` makes the sample laps. (from fcn_Laps_findSegmentZoneStartStop.m, fcn_Laps_fillSampleLaps.m)
- Errata_MATLAB_Templates: the source of the bootstrap block, the demo functions and the rules for demos. (from script_demo_Laps.m)
- Repos that use this one: nine, by RepoCensus' report of 2026-12-24.

## Glossary
- Lap: the points from a start zone to the next end zone, both ends included. (from README.md, "Definition of Endpoints")
- Zone: a place that triggers a condition, either a point zone (circle) or a segment zone (line). (from the same section)
- Excursion zone: a zone that must be reached after the start before an end counts. (from the same section)
- Entry, exit: the path before the first lap and after the last one; with no laps, the entry is the whole path. (from the header of fcn_Laps_breakDataIntoLaps.m)
- Fast mode: `FigNum=-1`, no input checks by the called function, no debugging, no plots. (from README.md, "Calling Convention")

## Gotchas
- Running the demo changes files: the installer deletes a library folder in `Utilities/` that is not the latest release, downloads the new one, and may copy itself over the tracked `Installer/fcn_DebugTools_autoInstallRepos.m`. (from the `rmdir`, `websave` and `copyfile` calls in Installer/fcn_DebugTools_autoInstallRepos.m)
- The demo waits for a key press on any MATLAB release other than R2025b, or if the repo's path has a space or a minus sign; under `matlab -batch` it goes on by itself. (from `fcn_INTERNAL_waitForKey` in script_demo_Laps.m)
- The demo also changes the current folder, sets the `MATLABFLAG_LAPS_...` environment variables, clears global `FLAG_*` variables, and takes folders off the path that hide this repo's functions. (from the bootstrap block in script_demo_Laps.m)
- `fcn_Laps_fillSampleLaps` calls `rng(123)`, which resets the caller's random numbers. (from fcn_Laps_fillSampleLaps.m)
- Consecutive laps share points when the start and end zones are the same: replicate data, on purpose. (from README.md, "Definition of Endpoints")
- DebugTools' input types `positive_...` accept zero. (B001)
- Git leaves the line endings of `Functions/fcn_Laps_breakDataIntoLaps.m` alone (`git ls-files --eol` shows `-text`), so an editor that changes them makes a whole-file diff; the cause was not found.
