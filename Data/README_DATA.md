# README_DATA.md
Last update:  2026-12-27 by S. Brennan (drafted with Claude)

IVSG template: README_DATA v1.0 (2026-11-29)

## Description

This repo has no data files. The paths used by the demos and the tests are made in code, by `Functions/fcn_Laps_fillSampleLaps.m`: eight are calculated shapes, and one is a course drawn by hand, whose points are written in that function. They are in meters.

The one file that may appear here is `answersSoFar_Laps_demo.mat`. The demo menu makes it, to remember which demos were shown. It is not part of the repo (it is in .gitignore), and it can be deleted at any time.

## Getting Started

* To see the sample paths, run `script_demo_Laps` and choose "Nine sample paths to try the library on".
* To use them: `sampleLaps = fcn_Laps_fillSampleLaps;`

## Adding data

Small data files (under 20 MB) go in this folder, each described here: what it holds, its units, who recorded it, when, and which code uses it. Larger files go in /LargeData, which is not part of the repo.
