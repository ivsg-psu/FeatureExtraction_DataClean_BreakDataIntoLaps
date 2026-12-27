# Work queue: BreakDataIntoLaps   (updated 2026-12-27)
Next IDs: Q006 · S001 · W007 · D002 · T001 · B001 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 (draft) The library finds the right laps in recorded paths, for anyone at IVSG who uses it.** Done when: every test script passes on MATLAB R2025b, and the tests also cover wrong inputs.
- **G2 (draft) A new user can install and use the current release from the README alone.** Done when: every README statement matches the released code, and the Name=Value change is in a release.

## Names
- **Name=Value change**: the breaking change of November 2026; optional inputs are now written `EndZone=...`, and the old positional form no longer works.
- **Fail conditions**: the last section of each test script, which holds calls that should give errors.
- **Release check**: `fcn_DebugTools_testRepoForRelease` from DebugTools; it checks the repo's layout and runs every test script.

## Priorities
*As of: 2026-12-27 04:16*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first); 7 cards or fewer recommended. Only this repo's own work. Fields and rules: skill session-handoff, cards.md.*

### #1 The Name=Value change is tested and released
*The breaking change is on `main`, but no release tag holds it, so users who install the library still get the old positional inputs. The README calls the release "upcoming".*
- **Status:** Waiting
- **Goal:** G2
- **What:** run all tests on the current `main`, then prepare the release request.
- **Why:** the README on GitHub already describes the new inputs, while an installed release accepts only the old ones.
- **How:** the release check in a hidden MATLAB run, then skill `merge-and-release`.
- **Then:** Sean makes the release on GitHub.
- **Next by:** Sean
- **Next:** answer Q004 (release now or not).
- **Sean's part:** Light: one answer, then making the release
- **Duration:** Claude 30 min, Sean 10 min (both guesses)
- **Can start:** after Q004
- **Waits on:** Sean's answer to Q004
- **As of:** 2026-12-27 04:16
- **W-items:**
  - W001 (Claude, waiting): every test passes on the current `main` and the release request is ready. Resumes when: Q004 is answered

### #2 The tests also cover wrong inputs
*The "Fail conditions" sections are switched off with `if 1==0`, so no test shows that wrong inputs give a clear error.*
- **Status:** Now
- **Goal:** G1
- **What:** turn the switched-off cases into tests that expect an error.
- **Why:** a broken input check would go unnoticed today.
- **How:** one try/catch test per case; the cases in the two breakData scripts need new input data, since they use a variable that is never made.
- **Next by:** Claude
- **Next:** list the switched-off cases in the five test scripts that have them.
- **Sean's part:** Unattended: none
- **Duration:** Claude 45 min (a guess)
- **Can start:** now
- **As of:** 2026-12-27 04:16
- **W-items:**
  - W002 (Claude, now): the switched-off fail cases run as tests; next: list them (details under Item notes)

### #3 The help text, the README and the dependency list match the code
*Reading the code against its documents found statements that are out of date. None changes a result.*
- **Status:** Now
- **Goal:** G2
- **What:** correct three groups of statements, and settle which libraries the demo installs.
- **Why:** a reader of the help text would expect other lap boundaries than the code gives.
- **How:** small edits to comments, one error message and README lines; no change in behavior.
- **Next by:** Claude
- **Next:** correct the header of `Functions/fcn_Laps_breakDataIntoLapIndices.m`.
- **Sean's part:** Light: answer Q003, review the changes at the merge
- **Duration:** Claude 30 min, Sean 5 min (both guesses)
- **Can start:** now
- **As of:** 2026-12-27 04:16
- **W-items:**
  - W003 (Claude, now): the help text of `fcn_Laps_breakDataIntoLapIndices` states the lap boundaries the code uses; next: edit lines 25-36
  - W004 (Claude, now): the zone error message in `fcn_Laps_checkZoneType.m:203` gives the right sizes; next: correct it to 1x4, 1x5, 2x2, 2x3
  - W005 (Claude, now): README lines 157, 298 and 422 match the code; next: propose the new wording
  - W006 (Claude, waiting): the demo installs only the libraries that are used. Resumes when: Q003 is answered

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to. The Kit puts these to Sean, in its own chat.*
- **Q001** Are the two draft goals for BreakDataIntoLaps right: (G1) it finds the right laps in recorded paths, shown by passing tests that also cover wrong inputs, and (G2) a new user can install and use the current release from the README alone? (A) Yes, both. (B) Only G1. (C) Other: Sean says what the repo is for.
- **Q002** Which units and axes do the paths given to BreakDataIntoLaps use? The code names none; only its sample laps say meters. (A) Meters, in a local East-North-Up frame (X east, Y north, Z up). (B) Any flat X-Y frame in any one unit, as long as the zones use the same. (C) Other.
- **Q003** The BreakDataIntoLaps demo installs GetUserInputPath and PlotRoad, but no code in the repo calls them, and `dependencies.json` does not list them. (A) Drop both from the demo and the README: a faster install. (B) Keep both: they are there for users or planned work. (C) Drop only one; Sean says which.
- **Q004** May Claude test BreakDataIntoLaps and then ask Sean for a release of the Name=Value change? The newest tag, `BreakDataIntoLaps_2025_11_18`, is on a commit of 2026-11-18, so its year looks like a typo. (A) Yes; the new release gets a 2026 date and the old tag stays. (B) Not yet; Sean says what must come first. (C) Yes, and Sean also corrects the old tag.
- **Q005** Which IVSG repos call BreakDataIntoLaps? The Name=Value change breaks their old calls. (A) RepoCensus looks it up. (B) Sean names them. (C) None that matter.

### Tests to run
*T-step ranges and the design file they are in.*
- none

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- none

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- W001: tag `BreakDataIntoLaps_2025_11_18` is commit a1bc2dd (2026-11-18); the Name=Value change is commit e2f6983, after it.
- W002: switched-off cases: `script_test_fcn_Laps_breakDataIntoLapIndices.m:1196`, `..._breakDataIntoLaps.m:987`, `..._checkZoneType.m:247`, `..._findPointZoneStartStopAndMinimum.m:728`, `..._findSegmentZoneStartStop.m:560`. The first two pass `single_lap.traversal{1}`, which no running line defines, so they would fail for the wrong reason.
- W003: the header says a lap starts at the point just before the start condition and ends just after the end condition. The code does that for segment zones; for point zones a lap runs from the first point inside the start zone to the last point inside the end zone (lines 594 and 603; README.md:386 is right). The comments at lines 361-363 and 509-518 have the old wording too.
- W005: README.md:157 says PlotRoad's plotting is used by the library (no call found); README.md:298 says every test script times its function three ways (the four plot test scripts do not); README.md:422 says template v1.1 (the demo is at v1.2, script_demo_Laps.m:12).

## Finished (newest first)
- 2026-12-27 `CLAUDE.md` and these records filled in from the code (skill bc-setup; commit: see git log).
- 2026-12-27 Project set up from Claude_BrennanStarterKit (core, matlab).
