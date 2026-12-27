# Demo: a line counts only when it is crossed the right way

*Script `DemoScripts/script_demo_Laps_segmentZone.m`; it uses `fcn_Laps_findSegmentZoneStartStop`. Menu option 4 of `script_demo_Laps`.*

## How to run it

After `script_demo_Laps` has run once (it sets the path), type:
```
script_demo_Laps_segmentZone
```
To open it at a panel, for example panel 4:
```
demoStartPanel = 4; script_demo_Laps_segmentZone
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: backing up over the start line must not start a new lap | Direction matters |
| 2 of 6 | The setup: a path that goes back and forth, from the black dot | It goes right, left, right, left |
| 3 of 6 | A line from S to E, 8 m long, with its arrow | S is on the driver's right, and E on the left |
| 4 of 6 | The 4 crossings, one per step: green counts, grey does not | Crossings 1 and 3 go with the arrow |
| 5 of 6 | S and E swapped | The arrow turns around, and crossings 2 and 4 count instead |
| 6 of 6 | The summary | 2 of the 4 crossings count |

## The idea

For each piece of the path that crosses the line, the function looks at which side the end of the line is on. In math words, the cross product of the piece of path and the line must be positive.

```
segmentZone = [0 0; 0 8];    % S, then E
countedRows = fcn_Laps_findSegmentZoneStartStop(pathXY, segmentZone);
```
`countedRows` holds, for each crossing that counts, the row of the last point before the line.

## The last panel

![The last panel of the demo: a blue zigzag path, a red vertical line with an arrow to the right, and two crossings in green](../Images/DemoExplanation_segmentZone_lastPanel.png)

## Try this

- Make the line shorter, `segmentZone = [0 0; 0 4]`: the crossings above its end no longer count.
- Use `flipud(segmentZone)` in your own code when a lap is not found: the line may be the wrong way around.

## Where it is tested

`Functions/script_test_fcn_Laps_findSegmentZoneStartStop.m`.
