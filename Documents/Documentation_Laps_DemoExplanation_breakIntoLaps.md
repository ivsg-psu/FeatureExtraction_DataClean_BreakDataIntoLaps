# Demo: break a recorded path into laps

*Script `DemoScripts/script_demo_Laps_breakIntoLaps.m`; it uses `fcn_Laps_breakDataIntoLaps` and `fcn_Laps_breakDataIntoLapIndices`. Menu option 1 of `script_demo_Laps`.*

## How to run it

After `script_demo_Laps` has run once (it sets the path), type:
```
script_demo_Laps_breakIntoLaps
```
To open it at a panel, for example panel 4:
```
demoStartPanel = 4; script_demo_Laps_breakIntoLaps
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: cut one long recording into its laps | One recording can hold many laps |
| 2 of 6 | The setup: a recorded path of 320 points (grey), starting at the black dot | The same course is driven three times, never quite the same way |
| 3 of 6 | The start zone (green circle, radius 10 m) and the end zone (red circle, radius 30 m) | A zone needs at least 3 points in a row inside it |
| 4 of 6 | The laps, one per step: points 2 to 88, 102 to 199, and 215 to 293 | The points between two laps, such as 89 to 101, belong to no lap |
| 5 of 6 | The entry (2 points) and the exit (28 points) | The entry is hard to see: it is next to the black dot |
| 6 of 6 | The summary: all three laps together | A lap runs from the first point inside the start zone to the last point inside the end zone |

## The idea

Say where a lap starts and where it ends, each as a zone. The function walks along the path: it waits for the start zone, then for the end zone, and keeps everything from the first to the last. A point zone is written `[radius num_points X Y]`.

```
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1);
pathXY = sampleLaps{9};
startZone = [10 3 0 0];
endZone = [30 3 0 -60];
[laps, entryPath, exitPath] = fcn_Laps_breakDataIntoLaps(pathXY, startZone, EndZone=endZone);
```
`laps{1}` is the first lap, as X and Y. To get row numbers instead, for example to cut out the matching times or speeds, call `fcn_Laps_breakDataIntoLapIndices` with the same inputs.

## The last panel

![The last panel of the demo: the recorded path in grey, the start zone in green, the end zone in red, and the three laps in blue, orange and purple](../Images/DemoExplanation_breakIntoLaps_lastPanel.png)

## Try this

- Make the start zone smaller, `startZone = [6 3 0 0]`: with a radius of 6 m one lap has fewer than 3 points inside the zone, so it is missed.
- Leave out `EndZone=endZone`: the start zone then also ends each lap.

## Where it is tested

`Functions/script_test_fcn_Laps_breakDataIntoLaps.m` and `Functions/script_test_fcn_Laps_breakDataIntoLapIndices.m`.
