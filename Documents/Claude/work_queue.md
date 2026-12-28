# Work queue: BreakDataIntoLaps   (updated 2026-12-27)
Next IDs: Q010 · S001 · W013 · D012 · T002 · B002 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Confirmed by Sean, 2026-12-27 (D002).*
- **G1 The library finds the right laps in recorded paths, for anyone at IVSG who uses it.** Done when: every test script passes on MATLAB R2025b, and the tests also cover wrong inputs.
- **G2 A new user can install and use the current release from the README alone.** Done when: every README statement matches the released code, and the Name=Value change is in a release.

## Names
- **Name=Value change**: the breaking change in release `BreakDataIntoLaps_2026_12_27`; optional inputs are written `EndZone=...`, and the old positional form no longer works.
- **Release check**: `fcn_DebugTools_testRepoForRelease` from DebugTools; it checks the repo's layout and runs every test script.
- **Panels**: the steps a demo is shown in, in one figure with buttons to go back and forward (template v1.6 and later).

## Priorities
*As of: 2026-12-27 20:03*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first); 7 cards or fewer recommended. Only this repo's own work. Fields and rules: skill session-handoff, cards.md.*

### #1 Users of the library meet no surprises after the Name=Value release
*The release stops old calls that give optional inputs by position. Who makes such calls is not known here.*
- **Status:** Waiting
- **Goal:** G2
- **What:** tell the owners of code with old calls.
- **Why:** an old call stops with an error after the update.
- **How:** read RepoCensus' answer, then one request per repo.
- **Next by:** Claude
- **Next:** read the receipt for REQ_BreakDataIntoLaps_W007 when the start-up text lists it.
- **Sean's part:** Unattended: none
- **Duration:** Claude 30 min (a guess)
- **Can start:** when the receipt is there
- **Waits on:** a receipt or list from RepoCensus in this repo's mailbox
- **As of:** 2026-12-27 20:03 (no receipt yet)
- **W-items:**
  - W007 (Claude, waiting): the repos with old calls are known and their owners told by a request. Resumes when: a receipt or list from RepoCensus is in this repo's mailbox
    - Known so far (2026-12-27): RepoCensus' report of 2026-12-24 lists nine repos that depend on this library; whether they use old calls is not known. All 18 old call forms, in ten functions, stop with the error `MATLAB:TooManyInputs`; calls with only the required inputs still run.

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- none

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
- B001 (closed): **Repro:** `fcn_Laps_breakDataIntoLaps(path, [1 0 3 4])`, or a radius of 0. **Expected:** an error, as the old "Fail conditions" comments say. **Actual:** accepted; a radius of 0 silently gives no laps. **Cause:** the DebugTools type `positive_...` accepts zero, by design (`strictlypositive_...` refuses it), so this library used the wrong type. **Fix:** a check for greater than zero in `fcn_Laps_checkZoneType` and `fcn_Laps_findPointZoneStartStopAndMinimum`. **Guard:** tests 20002, 20010, 20012 and 20001 in the four test scripts; three of them failed before the fix and pass after it.
- W009 (someday): `Images/Laps_MainImage.jpg` is used by no document, and `Documents/Checklist_to_Release_Repo_v2025_10_26_...xlsx` is the checklist of an older release process. Removing either is Sean's choice.
- W009 (someday), names: local variables with underscores (`start_zone_definition`, `lap_cellArrayOfPaths`) stay as they are; the naming rule C1 is a SHOULD, and new code follows it.

## Finished (newest first)
- 2026-12-27 W012 DebugTools was asked, by a request, to correct one description of an input type: it says "strictly positive", but the type accepts zero, on purpose. Nothing here waits for it.
- 2026-12-27 W001 The Name=Value change, with the repo on template v1.10, is prepared, tested and handed over for release; closed by the release `BreakDataIntoLaps_2026_12_27` (after Sean's merge and release).
- 2026-12-27 T001 Passed: Sean looked at the six demos (D011).
- 2026-12-27 W011 The kit's template check passes: one test script lacked the start of its TEST section. Reading against the template also found, and fixed, in ten test scripts and five functions: section titles, empty sections that did not say so, and a missing line before timed loops. The check's next version, which also reads section titles, found two more functions with an old title; fixed. A stray sign at the end of a comment line is gone from four functions. No function's code changed (commit: see git log).
- 2026-12-27 W010 The code meets the style skill's MUST rules, checked file by file: internal helpers named `fcn_INTERNAL_...`, every DEMO case explains its inputs and can be copied, every test script has all its sections, figure numbers are unique and in range (commit: see git log).
- 2026-12-27 W008 The repo follows template v1.10: bootstrap v1.8, `dependencies.json`, six demos as panels with explanation files, the menu, axes handles, input checks with MATLAB's own functions, test scripts that check their own figure, release notes in their own file (commit: see git log).
- 2026-12-27 B001 A point zone with a radius of 0 or with 0 points gives an error (commit dfd168f).
- 2026-12-27 W002 The wrong-input and 3D cases of five test scripts run as tests (commit dfd168f).
- 2026-12-27 W003, W004, W005 The help text, the zone error message and the README match the code, and state the units (commit dfd168f).
- 2026-12-27 W006 The demo installs only what is used (commit dfd168f).
- 2026-12-27 `CLAUDE.md` and these records filled in from the code (skill bc-setup; commit 2564951).
- 2026-12-27 Project set up from Claude_BrennanStarterKit (core, matlab).
