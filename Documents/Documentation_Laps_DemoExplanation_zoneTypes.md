# Demo: the two kinds of zones, a circle and a line

*Script `DemoScripts/script_demo_Laps_zoneTypes.m`; it uses `fcn_Laps_findPointZoneStartStopAndMinimum` and `fcn_Laps_findSegmentZoneStartStop`. Menu option 2 of `script_demo_Laps`.*

## How to run it

After `script_demo_Laps` has run once (it sets the path), type:
```
script_demo_Laps_zoneTypes
```
To open it at a panel, for example panel 5:
```
demoStartPanel = 5; script_demo_Laps_zoneTypes
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 7 | The goal: say where a lap starts and ends | There are two kinds of zones |
| 2 of 7 | The setup: a path of 25 points, driven from left to right | The points are the only thing recorded; the line between them is drawn |
| 3 of 7 | A point zone: a circle of radius 1.5 m around (3, 3) m | It is written `[1.5 3 3 3]`: the radius, the points needed, X, Y |
| 4 of 7 | The points of the path inside the circle, 5 to 9 | 5 points are inside, and 3 are needed |
| 5 of 7 | A segment zone: a line from (9.2, 0) m to (9.2, 3) m | The arrow shows the direction that counts |
| 6 of 7 | The crossing, between points 19 and 20 | No point needs to be on the line |
| 7 of 7 | The summary | A circle needs points inside it; a line needs one crossing, the right way |

## The idea

A point zone suits "near this place", such as a parking spot or an intersection. A segment zone suits a start or finish line. Both are plain matrices, and every function that takes a zone takes either kind: one row is a point zone, two rows are a segment zone.

```
pointZone = [1.5 3 3 3];         % [radius num_points X Y]
segmentZone = [9.2 0; 9.2 3];    % [X_start Y_start; X_end Y_end]
laps = fcn_Laps_breakDataIntoLaps(pathXY, pointZone, EndZone=segmentZone);
```

## The last panel

![The last panel of the demo: a blue path, a green circle with the points inside it, and a red line with an arrow and the two points around the crossing](../Images/DemoExplanation_zoneTypes_lastPanel.png)

## Try this

- Turn the line around, `segmentZone = [9.2 3; 9.2 0]`: the path then crosses it the wrong way, and no crossing is found, so the script stops with an error at the line that reads the crossing.
- Move the circle away from the path, for example to `[1.5 3 3 5]`, and see the same for the point zone.

## Where it is tested

`Functions/script_test_fcn_Laps_findPointZoneStartStopAndMinimum.m` and `Functions/script_test_fcn_Laps_findSegmentZoneStartStop.m`.
