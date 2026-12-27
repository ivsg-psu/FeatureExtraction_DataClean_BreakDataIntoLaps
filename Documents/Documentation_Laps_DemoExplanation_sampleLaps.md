# Demo: nine sample paths to try the library on

*Script `DemoScripts/script_demo_Laps_sampleLaps.m`; it uses `fcn_Laps_fillSampleLaps`. Menu option 6 of `script_demo_Laps`.*

## How to run it

After `script_demo_Laps` has run once (it sets the path), type:
```
script_demo_Laps_sampleLaps
```
To open it at a panel, for example panel 3:
```
demoStartPanel = 3; script_demo_Laps_sampleLaps
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 4 | The goal: see the paths that come with the library | Try a zone on these before using your own data |
| 2 of 4 | The nine paths, one per step, each with its number of points | They loop back onto themselves, which makes laps hard to find |
| 3 of 4 | Path 1 (blue) and path 5 (orange) together | Path 5 is path 1 with random changes, like real driving |
| 4 of 4 | The summary, with path 9 | Path 9 was drawn by hand; the first demo uses it |

## The idea

The function returns a cell array of paths, in meters. Give it a figure number to see them all at once.

```
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=1);
pathXY = sampleLaps{9};
```
The random changes come from a fixed seed, so they are the same every time. The function sets that seed for the whole MATLAB session, so call `rng('shuffle')` afterward if your own code needs different random numbers.

## The last panel

![The last panel of the demo: sample path 9, a course drawn by hand and driven three times, starting at the black dot](../Images/DemoExplanation_sampleLaps_lastPanel.png)

## Try this

- Plot one with `fcn_Laps_plotLapsXY(sampleLaps(2), FigNum=2)`.
- Break path 5 into laps with a start zone of your own.

## Where it is tested

`Functions/script_test_fcn_Laps_fillSampleLaps.m`.
