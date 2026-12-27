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
State: `main` holds a breaking change (optional inputs became Name=Value pairs) that is in no release tag yet. (from git log, 2026-12-27; README.md:413 calls it "upcoming")

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (the kit's start-up hook, installed on each computer, shows Claude the top of the handoff and the open work at session start).
- Paths on this computer (where this repo is, Claude's work folder `Project_BreakDataIntoLaps`, git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_BreakDataIntoLaps_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
None of these was run during setup. For Claude's runs, skill `matlab-from-claude` first; see Gotchas for what the demo changes.
- Demo: `script_demo_Laps` in the repo root. It also installs the dependencies and sets the path, so it comes first in a new MATLAB session. (from script_demo_Laps.m:349-355)
- One test: `script_test_fcn_Laps_<name>`, one script for each of the 10 functions. (from Functions/)
- All tests and the release check: `fcn_DebugTools_testRepoForRelease('_Laps_', 999999)` from the repo root, after the demo. Slow; it only prints test results, so read them. (from script_demo_Laps.m:360-366; `fcn_DebugTools_testRepoForRelease.m`:446-465 in the installed DebugTools)
- Rebuild or batch command: none found.

## Layout (only what differs from the profile's standard)
- `Data/`: only a template README; the sample paths are made in code by `fcn_Laps_fillSampleLaps`. (from Data/README_DATA.md and Functions/fcn_Laps_fillSampleLaps.m)
- `Utilities/`: made by the demo, git-ignored, one folder per installed library. Never edit it. (from .gitignore:35)
- `dependencies.json`: written by RepoCensus, not by hand. (from commit fea6c32)

## Single sources ("one list in one place")
- Repo settings, path folders and the dependencies the demo installs: "Settings for this repo (EDIT HERE)" in the demo. (from script_demo_Laps.m:269-312)
- Settings for installed libraries (PlotRoad's reference point): the second "EDIT HERE" section. (from script_demo_Laps.m:315-328)
- Zone detection and lap matching: `fcn_Laps_breakDataIntoLapIndices`; `fcn_Laps_breakDataIntoLaps` only slices the path by its indices. (from fcn_Laps_breakDataIntoLaps.m:14-18)
- Zone formats (point or segment) and the 3D-to-2D flattening: `fcn_Laps_checkZoneType`. (from fcn_Laps_checkZoneType.m:168-218)
- Install code: the "IVSG BOOTSTRAP" block is copied verbatim from Errata_MATLAB_Templates; never edit it here. (from script_demo_Laps.m:673-678)   <!-- Other files point to the list instead of copying it (example: "what never goes to the student repo: README.md, 'What stays in this repo'"). -->

## Conventions for this repo
- Units: UNCONFIRMED, waiting on Sean (Q002). The sample laps are in meters; the lap functions themselves name no unit and only compare distances. (from fcn_Laps_fillSampleLaps.m:243-244 and 679-680)
- Coordinates: columns [X Y] or [X Y Z]; laps are found from X and Y only, and Z is kept in the outputs. (from fcn_Laps_breakDataIntoLaps.m:58-61) Axis directions: UNCONFIRMED, waiting on Sean (Q002).
- Point zone: `[radius num_points X Y]`; points must be strictly inside the radius. (from fcn_Laps_breakDataIntoLaps.m:28-32)
- Segment zone: `[X_start Y_start; X_end Y_end]`; a crossing counts only in one direction: seen along the path's travel, the segment starts on the right and ends on the left. (from fcn_Laps_findSegmentZoneStartStop.m:25-29 and 263)
- Optional inputs are Name=Value (`EndZone`, `ExcursionZone`, `MinPointsInZone`, `PlotStyle`, `FigNum`), always written in full. `FigNum=-1` is fast mode. (from README.md:319-334, checked in the arguments blocks)
- MATLAB: tested release R2025b; needs R2021a or later. (from script_demo_Laps.m:279 and README.md:114)

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- Errata_Tutorials_DebugTools: input checks, debug printing, the installer and the release check. (from Functions/ and Installer/)
- PathPlanning_PathTools_PathClassLibrary: `fcn_Path_findProjectionHitOntoPath` finds segment crossings; `fcn_Path_fillRandomPathsAboutPath` makes the sample laps. (from fcn_Laps_findSegmentZoneStartStop.m:232, fcn_Laps_fillSampleLaps.m:253)
- PathPlanning_PathTools_GetUserInputPath and FieldDataCollection_VisualizingFieldData_PlotRoad: installed by the demo, but no code here calls them (Q003). (from script_demo_Laps.m:302-312 and a search of Functions/)
- Errata_MATLAB_Templates: the source of the bootstrap block. (from script_demo_Laps.m:674)
- Repos that use this one: waiting on Sean (Q005).

## Glossary
- Lap: the points from a start zone to the next end zone, both ends included. (from README.md:386)
- Zone: a place that triggers a condition, either a point zone (circle) or a segment zone (line). (from README.md:364-376)
- Excursion zone: a zone that must be reached after the start before an end counts. (from README.md:382)
- Entry, exit: the path before the first lap and after the last one; with no laps, the entry is the whole path. (from fcn_Laps_breakDataIntoLaps.m:101-108)
- Fast mode: `FigNum=-1`, no input checks by the called function, no debugging, no plots. (from README.md:327)

## Gotchas
- Running the demo changes files: the installer deletes a library folder in `Utilities/` that is not the latest release, downloads the new one, and may copy itself over the tracked `Installer/fcn_DebugTools_autoInstallRepos.m`. (from Installer/fcn_DebugTools_autoInstallRepos.m:514, 532, 583)
- The demo waits for a key press (`pause`) on any MATLAB release other than R2025b, or if the repo's path has a space or a minus sign; an unattended run would hang there. (from script_demo_Laps.m:892-925)
- The demo also changes the current folder, sets `MATLABFLAG_LAPS_...` and `MATLABFLAG_PLOTROAD_...` environment variables, and clears global `FLAG_*` variables. (from script_demo_Laps.m:267, 320-328, 850, 881-882)
- `fcn_Laps_fillSampleLaps` calls `rng(123)`, which resets the caller's random numbers. (from fcn_Laps_fillSampleLaps.m:237)
- Consecutive laps share points when the start and end zones are the same: replicate data, on purpose. (from README.md:386)
- The zone type is always checked, even in fast mode, so DebugTools is needed there too. (from fcn_Laps_checkZoneType.m:168-204)
- Git leaves the line endings of `Functions/fcn_Laps_breakDataIntoLaps.m` alone (`git ls-files --eol` shows `-text`), so an editor that changes them makes a whole-file diff; the cause was not found.
