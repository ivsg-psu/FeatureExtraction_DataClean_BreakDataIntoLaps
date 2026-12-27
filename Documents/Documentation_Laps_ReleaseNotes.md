# Laps: release notes

*What changed in each release of FeatureExtraction_DataClean_BreakDataIntoLaps, newest first. The README and the demo script point here; the full notes are kept nowhere else.*

## BreakDataIntoLaps_2026_12_27: Name=Value inputs (breaking change)

**What may break**

* Optional inputs are now Name=Value pairs (EndZone, ExcursionZone, MinPointsInZone, PlotStyle, FigNum). Optional inputs given by position stop with an error. Leave out any option you gave as `[]`. MATLAB R2021a or later is required. Change old calls like this:

  | Old call | New call |
  |---|---|
  | `fcn_Laps_breakDataIntoLaps(path, startZone, endZone, excursionZone, 1)` | `fcn_Laps_breakDataIntoLaps(path, startZone, EndZone=endZone, ExcursionZone=excursionZone, FigNum=1)` |
  | `fcn_Laps_breakDataIntoLapIndices(path, startZone, endZone, excursionZone, 1)` | `fcn_Laps_breakDataIntoLapIndices(path, startZone, EndZone=endZone, ExcursionZone=excursionZone, FigNum=1)` |
  | `fcn_Laps_findPointZoneStartStopAndMinimum(path, center, radius, 4, 1)` | `fcn_Laps_findPointZoneStartStopAndMinimum(path, center, radius, MinPointsInZone=4, FigNum=1)` |
  | `fcn_Laps_findSegmentZoneStartStop(path, segment, 1)` | `fcn_Laps_findSegmentZoneStartStop(path, segment, FigNum=1)` |
  | `fcn_Laps_plotZoneDefinition(zone, 'g', 1)` | `fcn_Laps_plotZoneDefinition(zone, PlotStyle='g', FigNum=1)` |
  | `fcn_Laps_plotLapsXY(laps, 1)` | `fcn_Laps_plotLapsXY(laps, FigNum=1)` |
  | `fcn_Laps_fillSampleLaps(-1)` | `fcn_Laps_fillSampleLaps(FigNum=-1)` |

  `fcn_Laps_plotPointZoneDefinition` and `fcn_Laps_plotSegmentZoneDefinition` change like `fcn_Laps_plotZoneDefinition`.
* Error IDs and texts for wrong inputs are new. The functions no longer use DebugTools' input checks. The same wrong inputs are still errors, now each with its own ID, `Laps:<function>:<what>` (for example `Laps:checkZoneType:badZone`). Code that catches these errors by their old ID (`MyFunction:fileNotFound`) or by their text must be changed.

**What is new**

* Demos as panels: script_demo_Laps opens a menu of six demos, each played step by step in one figure, with buttons to step back and forward. Each has an explanation file, `Documents/Documentation_Laps_DemoExplanation_<topic>.md`. They replace the examples that ran one after the other in script_demo_Laps.
* Paths can be in any flat X-Y frame and any one unit of length, as long as the zones use the same. fcn_Laps_plotLapsXY no longer labels its axes in meters.
* A smaller install: only PathClass and what it needs. GetUserInputPath and PlotRoad are no longer installed, as the library does not use them.
* The help texts state the units, and where a lap starts and ends for each kind of zone.
* Fast mode is FigNum=-1. Input checks can also be turned off with the MATLABFLAG_LAPS_FLAG_CHECK_INPUTS environment variable.
* The repo follows IVSG template v1.10. Releases are installed from GitHub only; the old zip files are gone.

**Fixed**

* A point zone with a radius of 0, or with 0 points, was accepted. Both now give an error.
* The error message for a wrong zone gave the wrong sizes.
* In hidden runs a plot could land in another figure. Every plotting call now names its axes.
* Wrong inputs and 3D zones are now tested; before, those tests never ran. Five test cases that checked a plot never asked for one.

**As before**

* Laps are found from X and Y only. A zone given in 3D is used as a 2D zone, with a warning.

## 2026_11_18 (released under the name BreakDataIntoLaps_2025_11_18)

* fcn_Laps_breakDataIntoLaps now calls fcn_Laps_breakDataIntoLapIndices (about 400 duplicated lines removed). N x 3 paths now work with point zones.
* When no laps are found, fcn_Laps_breakDataIntoLapIndices returns the whole path as the entry.
* Plotting functions plot into the current figure when no FigNum is given, and accept row cell arrays. Legends are labeled.
* Fixed: excursion-zone check, debug-mode crash in segment zones, demo zone centers. Tests tightened, including true 3D tests.

## 2026_02_10

* Added release-readiness check to script_demo_Laps; removed script_test_all_functions.

## 2025_11_21

* Standardized revision lists; renamed fig_num to figNum throughout.

## 2025_11_13

* Updated header flags for fast checking.

## 2025_11_12

* Installer now uses fcn_DebugTools_autoInstallRepos.
* Removed clc/clear all from scripts; README cleanup.

## 2025_07_04

* Inputs changed from traversals to paths (cell arrays of paths).
* Plotting and assertion cleanup across tests; PathClass dependency updated.

## 2025_04_25

* Global debug and input-check flags; fast mode (-1) and no-plot tests in all test scripts; PlotRoad dependency added.

## 2023_02_08 and 2023_02_01

* Web-based installs (zip files in a Releases folder, since removed).

## 2022

* Initial development: point and segment zones, excursion zones, index-based output.

## The demo script's revision history up to 2026_12_27, word for word

Moved here from script_demo_Laps.m, which now has one line per release.

```
% REVISION HISTORY:
% 
% 2022_03_27 by Sean Brennan, sbrennan@psu.edu
% - Created a demo script of core debug utilities
% 
% 2022_04_02 by Sean Brennan, sbrennan@psu.edu
% - Added sample path creation
% 
% 2022_04_04 by Sean Brennan, sbrennan@psu.edu
% - Added minor edits
% 
% 2022_04_10 by Sean Brennan, sbrennan@psu.edu
% - Added comments, plotting utilities for zone definitions
% 
% 2022_05_21 by Sean Brennan, sbrennan@psu.edu
% - More cleanup
% 
% 2022_07_23 by Sean Brennan, sbrennan@psu.edu
% - Enable index-based look-up
% 
% 2023_02_01 by Sean Brennan, sbrennan@psu.edu
% - Enable web-based installs
% 
% 2025_04_25 by Sean Brennan, sbrennan@psu.edu
% - Updated header structure to enable global flagging from main script
% - Added global flags for setting test conditions and plotting in fcns
% - Updated DebugTools_v2024_12_18 dependency
% - Updated PathClass_v2024_03_14 dependency
% - Updated GetUserInputPath_v2025_04_27 dependency
% - Added PlotRoad_v2025_04_12 dependency
% - Updated headers in all functions
% - Added no-plot and fast-mode tests in all test scripts
% - Added global test script
% 
% 2025_07_02 by Sean Brennan, sbrennan@psu.edu
% -  Updated PathClass_v2025_07_02 dependency
% 
% 2025_07_04 by Sean Brennan, sbrennan@psu.edu
% -  Cleaned up plotting and assertion testing throughout
% (new release)
%
% 2025_11_12 by Sean Brennan, sbrennan@psu.edu
% - Updated installer to use fcn_DebugTools_autoInstallRepos
% - Updated script_test_all_functions to current release from DebugTools
% - Cleared out clc / clear all commands in scripts and functions:
%   % * script_test_fcn_Laps_breakDataIntoLapIndices
%   % * script_test_fcn_Laps_breakDataIntoLaps
%   % * script_test_fcn_Laps_findPointZoneStartStopAndMinimum
%   % * script_test_fcn_Laps_findSegmentZoneStartStop
% - Fixed missing "warning('backtrace','on');" in several files
% - Fixed extra "figure(figNum);" that was in Input section of all fcns
% - Cleaned up README.md a bit including lint, simplification of commands.
% (new release)
%
% 2025_11_13 by Sean Brennan, sbrennan@psu.edu
% - Updated script_test_all_functions
% - Updated header flags for clearing path, to do fast checking without
%   % skipping
% (new release)
%
% 2025_11_21 by Sean Brennan, sbrennan@psu.edu
% - Updated rev list on files to standard format
% - Replaced all fig+_num with figNum
% (new release)
%
% 2026_02_10 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_Laps
%   % * Added check if repo is ready for release
%   % * Removed script_test_all_functions
% (new release)
%
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_Laps
%   % * Did a code review in prep for new release to the class (Claude CLI)
%   % * Updated installer
% - In script_test_fcn_Laps_breakDataIntoLaps
%   % * Fixed comments into standard form
% - In script_test_fcn_Laps_breakDataIntoLaps
%   % * Fixed comments into standard form
%   % * Added 3D test case, including data loading function
% - In fcn_Laps_breakDataIntoLaps
%   % * Standardized header comments into current convention
%   % * Below function changes are via Claude CLI:
%   % * Refactored to call fcn_Laps_breakDataIntoLapIndices and slice the
%   %   % path by the returned indices, removing ~400 lines of code that
%   %   % duplicated the zone detection and lap matching logic
%   % * Fixed crash for N x 3 paths with point zones (zone detection now uses
%   %   % only the XY columns, while outputs keep all columns)
%   % * Removed unused INTERNAL_plot_circle
% - In script_test_fcn_Laps_breakDataIntoLapIndices
%   % * Fixed comments into standard form
% - In fcn_Laps_breakDataIntoLapIndices
%   % * Standardized header comments into current convention
%   % * Fixed case where no laps are found. Previously, returned empty cell
%   %   but now returns all indices for the whole path as the entry.
%   % * Fixed bug where the segment-type excursion branch tests
%   %   start_zone_start_indices when it should test
%   %   excursion_zone_start_indices
% - In script_test_fcn_Laps_findPointZoneStartStopAndMinimum
%   % * Standardized header comments into current convention
% - In fcn_Laps_findPointZoneStartStopAndMinimum
%   % * Standardized header comments into current convention
%   % * Fixed issue where the input check (line 182) accepts 3 columns, but
%   %   % lines 233 and 323 assume 2. The header says 3D "is not yet supported",
%   %   % so the input check should reject 3 columns with a clear message rather
%   %   % than fail later with a cryptic one. This is now checked at input.
% - In script_test_fcn_Laps_findSegmentZoneStartStop
%   % * Standardized header comments into current convention
% - In fcn_Laps_findSegmentZoneStartStop
%   % * Standardized header comments into current convention
%   % * Fixed issue where INTERNAL_print_results(distance, location, ...).
%   %   % That function was commented out (lines 392–439), and location was
%   %   % thrown away with ~ on line 198. So anyone who sets
%   %   % MATLABFLAG_LAPS_FLAG_DO_DEBUG=1 gets an error. This is now fixed.
%   % * Fixed line 250: had three %d but only two arguments, so the newline
%   %   % was dropped.
% - In script_test_fcn_Laps_plotZoneDefinition
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Test case 10002 titled "defaults to last figure", but its 
%   %   % assertion actually checks that a new figure opened, 
%   %   % so the test is incorrect. This is fixed.
%   % * Added tests of cellArrayOfPlotHandles
% - In fcn_Laps_plotZoneDefinition
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Fixed issue where plotSegmentZoneDefinition called without a figNum
%   %   % opens an empty figure and draws nothing. flag_do_plots defaults
%   %   % to 0 (line 141), while plotPointZoneDefinition defaults to 1. 
%   %   % If the caller asks for the output, it also errors because cellArrayOfPlotHandles
%   %   % is never assigned. This is now fixed.
%   % * Fixed bug where, if figNum is empty, does not plot.
%   % * Changed output handles to cell array of rows
%   % * Initialize a default output
% - In script_test_fcn_Laps_plotPointZoneDefinition
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Added tests for the plot handle cell array outputs
% - In fcn_Laps_plotPointZoneDefinition
%   % * Fixed errors in comments
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Fixed issue where plotSegmentZoneDefinition called without a figNum
%   %   % opens an empty figure and draws nothing. flag_do_plots defaults
%   %   % to 0 (line 141), while plotPointZoneDefinition defaults to 1. 
%   %   % If the caller asks for the output, it also errors because cellArrayOfPlotHandles
%   %   % is never assigned. This is now fixed.
%   % * Fixed bug where, if figNum is empty, does not plot.
%   % * Changed output handles to cell array of rows
%   % * Initialize a default output
% - In script_test_fcn_Laps_plotSegmentZoneDefinition
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Added tests for the plot handle cell array outputs
% - In fcn_Laps_plotSegmentZoneDefinition
%   % * Fixed errors in comments
%   % * Moved variables away from underscore convention
%   % * Standardized header comments into current convention
% - In script_test_fcn_Laps_plotLapsXY
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Added tests for the plot handle cell array outputs
% - In fcn_Laps_plotLapsXY
%   % * Fixed errors in comments
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Fixed bug where, if figNum is empty, does not plot in current
%   %   % figure
%   % * Changed output handles to cell array of rows
%   % * Initialize a default output
% - In script_test_fcn_Laps_checkZoneType
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Added tests for the plot handle cell array outputs
% - In fcn_Laps_checkZoneType
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
% - In script_demo_Laps
%   % * Fixed point-zone demos that passed 1x3 zone centers (the third
%   %   % value was a leftover radius); these now fail the 2-column check
%   %   % in fcn_Laps_findPointZoneStartStopAndMinimum
% - In fcn_Laps_plotLapsXY, fcn_Laps_plotPointZoneDefinition,
%   % fcn_Laps_plotSegmentZoneDefinition, fcn_Laps_plotZoneDefinition
%   % * All four now plot into the current figure when figNum is empty
%   %   % or omitted, and when figNum is -1 (input checks skipped)
%   % * Lines carry DisplayName labels; helper markers are hidden from
%   %   % legends
% - In fcn_Laps_plotLapsXY
%   % * Fixed error with 1 x N (row) cell array inputs
%   % * Returns one handle per input cell, including empty cells
% - In fcn_Laps_breakDataIntoLaps
%   % * Fixed legend showing "data1, data2, ..." entries
% - In the script_test_fcn_Laps_plot* and breakDataIntoLaps tests
%   % * Tightened handle assertions; added no-figNum, -1, row-cell,
%   %   % legend, and true 3D (N x 3) test cases
% - In all fcn_Laps_ functions (pilot for the other repos)
%   % * Changed optional inputs from positional arguments to Name=Value
%   %   % pairs, declared in a bare arguments block that only names the
%   %   % inputs and sets defaults. Input checks stay in the gated section
%   %   % and are skipped with FigNum=-1 or with the
%   %   % MATLABFLAG_LAPS_FLAG_CHECK_INPUTS environment variable.
%   % * Clean break: positional optional inputs no longer work. Option
%   %   % names are EndZone, ExcursionZone, MinPointsInZone, PlotStyle,
%   %   % and FigNum. MATLAB accepts partial and lower-case option names;
%   %   % write full names by convention
%   % * Fixed the point zone format in the comments ([radius num_points X Y])
%   % * Fixed 2025_04_25 date typo in this revision history
% - In README.md
%   % * Dependencies are installed from GitHub, not included in the repo
%   % * Corrected zone formats, lap boundaries, input types, and MATLAB
%   %   % version; fixed table of contents, links, and image paths
%   % * Added release notes
% - In script_demo_Laps and all test scripts
%   % * Converted all calls to the Name=Value style
%   % * Speed comparisons also time checks turned off by environment
%   %   % variable
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_Laps
%   % * Moved to IVSG template v1.1: settings this repo changes are in
%   %   % the "EDIT HERE" sections near the top; the install code is the
%   %   % verbatim "IVSG BOOTSTRAP" block at the end of this file
%   % * Expected MATLAB release (2025b) is now a setting; any other
%   %   % release, including 2025a, gets a warning
% - In fcn_Laps_breakDataIntoLaps
%   % * Renamed internal functions to the fcn_INTERNAL_ prefix
% - Removed the Releases folder (2023 zip files). Releases are installed
%   % from GitHub only, so old code cannot bypass version control
% - .gitignore: added LargeData/ and Office lock files
% - Bootstrap v1.2 (from the template): ProjectFolders is the only list
%   % of folders put on the path; no change for this repo
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_Laps
%   % * No longer installs GetUserInputPath and PlotRoad, and no longer
%   %   % sets PlotRoad's flags: nothing in this repo calls them
%   % * Comments give the unit of every length. The library itself works
%   %   % in any one unit
% - In fcn_Laps_checkZoneType, fcn_Laps_findPointZoneStartStopAndMinimum
%   % * Fixed bug where a point zone with a radius of 0, or with 0 points,
%   %   % was accepted. Both now give an error
% - In fcn_Laps_plotLapsXY
%   % * Axis labels no longer say meters
% - In fcn_Laps_breakDataIntoLapIndices, fcn_Laps_breakDataIntoLaps,
%   % fcn_Laps_findSegmentZoneStartStop
%   % * Headers state the units and the lap boundaries of point zones
% - In five test scripts
%   % * Wrong inputs and 3D zones are now tested; before, these cases were
%   %   % listed under Fail conditions and never ran
% (new release)
```

Its TO-DO list at that time, answered by the demos as panels:

```
% TO-DO:
% - 2025_11_12 by Sean Brennan, sbrennan@psu.edu
%   % * Main code runs, but could use some better outputs to workspace via
%   %   % fprintf.
%   % * Not the greatest money plot outputs in main script - these could
%   %   % be more clear.
```
