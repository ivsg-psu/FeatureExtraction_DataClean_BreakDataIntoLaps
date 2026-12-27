# Demo: an excursion zone keeps a lap from ending too soon

*Script `DemoScripts/script_demo_Laps_excursionZone.m`; it uses `fcn_Laps_breakDataIntoLaps`. Menu option 5 of `script_demo_Laps`.*

## How to run it

After `script_demo_Laps` has run once (it sets the path), type:
```
script_demo_Laps_excursionZone
```
To open it at a panel, for example panel 5:
```
demoStartPanel = 5; script_demo_Laps_excursionZone
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: find the full lap, when the finish is just after the start | Many marathons are laid out like this |
| 2 of 6 | The setup: a round course of radius 50 m, driven a little more than once | The path starts at the black dot |
| 3 of 6 | The start zone (green) and the end zone (red) | The path meets the end zone just after the start |
| 4 of 6 | The lap found with only these two zones (orange) | It is 31 m long, not a lap at all |
| 5 of 6 | The excursion zone (purple), on the far side of the course | A lap must reach it before it can end |
| 6 of 6 | The lap found with it (blue) | It goes all the way around: 346 m |

## The idea

A lap ends the first time the path meets the end zone. When that is too soon, add a place that must be reached first. The end zone is then ignored until the path has been through the excursion zone.

```
laps = fcn_Laps_breakDataIntoLaps(pathXY, startZone, EndZone=endZone, ExcursionZone=excursionZone);
```
The lap of 346 m is longer than once around the circle (314 m), because it runs on from the start to the end zone.

## The last panel

![The last panel of the demo: a round course with a green start zone, a red end zone just after it, a purple excursion zone on the far side, and the full lap in blue](../Images/DemoExplanation_excursionZone_lastPanel.png)

## Try this

- Move the excursion zone off the course, for example to `[15 3 0 0]`: it is never reached, so no lap is found.
- Leave out `ExcursionZone=excursionZone` and look at `laps`: there are two short ones, one for each time past the start.

## Where it is tested

`Functions/script_test_fcn_Laps_breakDataIntoLaps.m`.
