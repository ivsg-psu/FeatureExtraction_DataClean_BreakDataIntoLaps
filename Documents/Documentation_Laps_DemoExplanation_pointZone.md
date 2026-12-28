# Demo: how many points a point zone needs before it counts

*Script `DemoScripts/script_demo_Laps_pointZone.m`; it uses `fcn_Laps_findPointZoneStartStopAndMinimum`. Menu option 3 of `script_demo_Laps`.*

## How to run it

After `script_demo_Laps` has run once (it sets the path), type:
```
script_demo_Laps_pointZone
```
To open it at a panel, for example panel 3:
```
demoStartPanel = 3; script_demo_Laps_pointZone
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: a noisy point must not start a lap | GPS recordings have such points |
| 2 of 6 | The setup: three passes by a zone of radius 0.23 m, one point every 0.1 m | Each pass is 0.1 m further from the center |
| 3 of 6 | The points inside the zone, one pass per step: 4, 4 and 2 | A point exactly on the circle is not inside |
| 4 of 6 | With 3 points needed, passes 1 and 2 count | Pass 3 went through the zone, but with too few points |
| 5 of 6 | With 5 points needed, no pass counts | Too strict for points this far apart |
| 6 of 6 | The summary | Enough points in a row must be inside |

## The idea

The function measures the distance of every point to the center, marks the points closer than the radius, and keeps each run of marked points that is long enough. In a zone given to `fcn_Laps_breakDataIntoLaps`, the number of points is the second number: `[radius num_points X Y]`.

```
zoneCenter = [0.05 0];
zoneRadius = 0.23;
[firstRows, lastRows] = fcn_Laps_findPointZoneStartStopAndMinimum(pathXY, zoneCenter, zoneRadius, MinPointsInZone=3);
```

To choose the numbers for your own data: the distance between points is the speed times the time between them. At 20 m/s and 10 points per second, points are 2 m apart, so 3 points need a zone at least about 6 m across.

## The last panel

![The last panel of the demo: three straight passes in blue, the zone as a green circle, and the points of the two passes that count in green](../Images/DemoExplanation_pointZone_lastPanel.png)

## Try this

- Change `MinPointsInZone=3` to `MinPointsInZone=2`: the third pass counts too.
- Make the zone larger, `zoneRadius = 0.35`, and count again.

## Where it is tested

`Functions/script_test_fcn_Laps_findPointZoneStartStopAndMinimum.m`.
