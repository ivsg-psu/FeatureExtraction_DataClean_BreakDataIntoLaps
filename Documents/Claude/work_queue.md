# Work queue: BreakDataIntoLaps   (updated 2026-12-27)
Next IDs: Q008 · S001 · W009 · D007 · T001 · B002 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Confirmed by Sean, 2026-12-27 (D002).*
- **G1 The library finds the right laps in recorded paths, for anyone at IVSG who uses it.** Done when: every test script passes on MATLAB R2025b, and the tests also cover wrong inputs.
- **G2 A new user can install and use the current release from the README alone.** Done when: every README statement matches the released code, and the Name=Value change is in a release.

## Names
- **Name=Value change**: the breaking change in release `BreakDataIntoLaps_2026_12_27`; optional inputs are written `EndZone=...`, and the old positional form no longer works.
- **Release check**: `fcn_DebugTools_testRepoForRelease` from DebugTools; it checks the repo's layout and runs every test script.

## Priorities
*As of: 2026-12-27 04:40*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first); 7 cards or fewer recommended. Only this repo's own work. Fields and rules: skill session-handoff, cards.md.*

### #1 Users of the library meet no surprises after the Name=Value release
*The release stops old calls that give optional inputs by position. Who makes such calls is not known here. The demo's install code is an older version of the lab's template.*
- **Status:** Someday
- **Goal:** G2
- **What:** tell the owners of code with old calls, and move the demo to the current template.
- **Why:** an old call stops with an error after the update, and newer template releases carry improvements to the installer.
- **How:** read RepoCensus' answer; for the template, skill `repo-migration`.
- **Next by:** Claude
- **Next:** read the receipt for REQ_BreakDataIntoLaps_W007 when the start-up text lists it.
- **Sean's part:** Light: review one merge for the template
- **Duration:** Claude 1 h, Sean 10 min (both guesses)
- **Can start:** when the receipt is there
- **As of:** 2026-12-27 04:40
- **W-items:**
  - W007 (Claude, waiting): the repos with old calls are known and their owners told by a request. Resumes when: a receipt or list from RepoCensus is in this repo's mailbox
  - W008 (Claude, someday): the demo follows the current template release; next: compare the demo (v1.2) with the Templates repo's current release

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
- B001 (closed): **Repro:** `fcn_Laps_breakDataIntoLaps(path, [1 0 3 4])`, or a radius of 0. **Expected:** an error, as the old "Fail conditions" comments say. **Actual:** accepted; a radius of 0 silently gives no laps. **Cause:** the DebugTools type `positive_...` accepts zero. **Fix:** `strictlypositive_...` in `fcn_Laps_checkZoneType` and `fcn_Laps_findPointZoneStartStopAndMinimum`. **Guard:** tests 20002, 20010, 20012 and 20001 in the four test scripts; three of them failed before the fix and pass after it.

## Finished (newest first)
- 2026-12-27 W001 The Name=Value change is tested and released: closed by the release `BreakDataIntoLaps_2026_12_27`.
- 2026-12-27 B001 A point zone with a radius of 0 or with 0 points gives an error: closed by the release `BreakDataIntoLaps_2026_12_27`.
- 2026-12-27 W002 The wrong-input and 3D cases of five test scripts run as tests (commit: see git log).
- 2026-12-27 W003, W004, W005 The help text, the zone error message and the README match the code, and state the units (commit: see git log).
- 2026-12-27 W006 The demo installs only DebugTools and PathClass (commit: see git log).
- 2026-12-27 `CLAUDE.md` and these records filled in from the code (skill bc-setup; commit 2564951).
- 2026-12-27 Project set up from Claude_BrennanStarterKit (core, matlab).
