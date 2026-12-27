%% script_demo_Laps_zoneTypes
% Demo: the two kinds of zones that start or end a lap: a point zone (a circle)
% and a segment zone (a line), using fcn_Laps_findPointZoneStartStopAndMinimum
% and fcn_Laps_findSegmentZoneStartStop. Lengths are in meters.
%
% How to run: first run script_demo_Laps from the repo root (it puts this
% repo's folders on the path), then either choose this demo from its menu,
% or type:
%       script_demo_Laps_zoneTypes
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Laps_zoneTypes
%
% It shows its work as panels in one figure, played by
% fcn_Laps_demoPanels: the text at the top narrates each panel, and the
% buttons along the bottom go back and forward, pause, and change speed. It
% prints nothing to the Command Window. It ends when the reader presses
% Close (or q, or Escape) or closes the figure.
%
% This script was written on 2026_12_27 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.1 (2026-12-22)

% REVISION HISTORY:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script, from the examples in the main demo script

% TO-DO:
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2; % how long each step shows while playing

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_Laps_findSegmentZoneStartStop','file') || ~exist('fcn_Laps_demoPanels','file')
	error('Run script_demo_Laps first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
% The menu sets demoMenuChoice just before it runs this script, so the
% figure carries the option's number. A reader (or an explanation file)
% may set demoStartPanel to open the demo at that panel.
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: the two kinds of zones: a circle and a line', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% A path along X, one point every 0.5 m
pathX = (0:0.5:12)';
pathXY = [pathX 2+sin(pathX/2)];

% A point zone: [radius num_points X Y], lengths in meters
pointZone = [1.5 3 3 3];
[pointFirst, pointLast] = fcn_Laps_findPointZoneStartStopAndMinimum(pathXY, pointZone(3:4), pointZone(1), MinPointsInZone=pointZone(2));

% A segment zone: [X_start Y_start; X_end Y_end], in meters
segmentZone = [9.2 0; 9.2 3];
[segmentBefore, segmentAfter] = fcn_Laps_findSegmentZoneStartStop(pathXY, segmentZone);

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.PointZone = pointZone;
sceneData.PointRows = [pointFirst(1) pointLast(1)];
sceneData.SegmentZone = segmentZone;
sceneData.SegmentRows = [segmentBefore(1) segmentAfter(1)];

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): say where a lap starts and ends, with one of two kinds of zones'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): a path of %.0f points, driven from left to right', size(pathXY,1))}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: a point zone is a circle, for "near this place": radius %.1f m around (%.0f, %.0f) m', pointZone(1), pointZone(3), pointZone(4)); ...
	sprintf('It is written [radius num_points X Y] = [%.1f %.0f %.0f %.0f], with radius, X and Y in meters', pointZone)}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: the path is in the zone from point %.0f to point %.0f', sceneData.PointRows)}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: a segment zone is a line to cross, like a finish line: from (%.1f, %.0f) m to (%.1f, %.0f) m', segmentZone'); ...
	'It is written [X_start Y_start; X_end Y_end]; the arrow shows the direction that counts'}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6: the path crosses the line between point %.0f and point %.0f', sceneData.SegmentRows)}, ...
	1, secondsPerStep, drawStage(6)); ...
	fcn_INTERNAL_makePanel({'Panel 7 (summary): a circle needs enough points inside it; a line needs one crossing, the right way.'; ...
	'Notice: start, end and excursion zones can each be of either kind.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_Laps_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Laps_zoneTypes', StartPanel=startPanel);


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_makePanel
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction)
% One panel, with the fields fcn_Laps_demoPanels reads
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, ~)
% Draws the scene up to a stage (1 the goal, 2 the path, 3 the point zone,
% 4 its points, 5 the segment zone, 6 its crossing) into cleared axes.
stepLines = {};
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-0.5 12.5]);
ylim(demoAxes,[-1.5 5.5]);
xlabel(demoAxes,'X [m]');
ylabel(demoAxes,'Y [m]');
if stage < 2
	return
end

% Stage 2: the path
pathXY = sceneData.PathXY;
plot(demoAxes, pathXY(:,1), pathXY(:,2), 'b.-', 'LineWidth', 1.5, 'MarkerSize', 12, 'DisplayName', 'The path');

% Stage 3: the point zone; stage 4: the points inside it
if stage >= 3
	fcn_INTERNAL_drawZone(demoAxes, sceneData.PointZone, [0 0.6 0], 'Point zone');
end
if stage >= 4
	theseRows = sceneData.PointRows(1):sceneData.PointRows(2);
	plot(demoAxes, pathXY(theseRows,1), pathXY(theseRows,2), 'o-', 'Color', [0 0.6 0], 'LineWidth', 2.5, 'MarkerSize', 8, 'DisplayName', 'Points in the point zone');
end

% Stage 5: the segment zone; stage 6: the points around the crossing
if stage >= 5
	fcn_INTERNAL_drawZone(demoAxes, sceneData.SegmentZone, [0.85 0 0], 'Segment zone');
end
if stage >= 6
	theseRows = sceneData.SegmentRows;
	plot(demoAxes, pathXY(theseRows,1), pathXY(theseRows,2), 'o-', 'Color', [0.85 0 0], 'LineWidth', 2.5, 'MarkerSize', 8, 'DisplayName', 'Points before and after the crossing');
end
legend(demoAxes); % fcn_Laps_demoPanels places it under the plot, centered
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_drawZone
function fcn_INTERNAL_drawZone(demoAxes, zoneDefinition, zoneColor, zoneName)
% Draws a point zone (one row) as a circle, or a segment zone (two rows)
% as a line with an arrow in the direction that counts
if size(zoneDefinition,1) == 1
	circleAngles = (0:2:360)'*pi/180;
	plot(demoAxes, zoneDefinition(3)+zoneDefinition(1)*cos(circleAngles), zoneDefinition(4)+zoneDefinition(1)*sin(circleAngles), ...
		'-', 'Color', zoneColor, 'LineWidth', 2, 'DisplayName', zoneName);
else
	plot(demoAxes, zoneDefinition(:,1), zoneDefinition(:,2), '-', 'Color', zoneColor, 'LineWidth', 3, 'DisplayName', zoneName);
	segmentVector = zoneDefinition(2,:) - zoneDefinition(1,:);
	arrowVector = [segmentVector(2) -segmentVector(1)]/4; % a quarter as long, turned to the right
	segmentMiddle = mean(zoneDefinition,1);
	quiver(demoAxes, segmentMiddle(1), segmentMiddle(2), arrowVector(1), arrowVector(2), 0, 'Color', zoneColor, ...
		'LineWidth', 2.5, 'MaxHeadSize', 1, 'HandleVisibility', 'off');
end
end % Ends fcn_INTERNAL_drawZone
