%% script_demo_Laps_pointZone
% Demo: how many points must be inside a point zone before it counts, using
% fcn_Laps_findPointZoneStartStopAndMinimum. Lengths are in meters.
%
% How to run: first run script_demo_Laps from the repo root (it puts this
% repo's folders on the path), then either choose this demo from its menu,
% or type:
%       script_demo_Laps_pointZone
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Laps_pointZone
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
if ~exist('fcn_Laps_findPointZoneStartStopAndMinimum','file') || ~exist('fcn_Laps_demoPanels','file')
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
goalText = sprintf('%s: how many points a point zone needs before it counts', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% Three passes by a zone, one point every 0.1 m, each pass 0.1 m further
% from the zone's center than the one before
alongX = (-0.6:0.1:0.6)';
numPerPass = length(alongX);
passHeights = [0 0.1 0.2];
pathXY = [alongX passHeights(1)*ones(numPerPass,1); ...
	-alongX passHeights(2)*ones(numPerPass,1); ...
	alongX passHeights(3)*ones(numPerPass,1)];

% The zone: a center [X Y] and a radius, in meters
zoneCenter = [0.05 0];
zoneRadius = 0.23;

% The points inside the zone in each pass
flagsInside = sqrt(sum((pathXY - zoneCenter).^2,2)) < zoneRadius;
numInside = sum(reshape(flagsInside, numPerPass, []), 1);

% Which passes count, when 3 points are needed, and when 5 are
[firstRows3, lastRows3] = fcn_Laps_findPointZoneStartStopAndMinimum(pathXY, zoneCenter, zoneRadius, MinPointsInZone=3);
[firstRows5, lastRows5] = fcn_Laps_findPointZoneStartStopAndMinimum(pathXY, zoneCenter, zoneRadius, MinPointsInZone=5);

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.NumPerPass = numPerPass;
sceneData.FlagsInside = flagsInside;
sceneData.NumInside = numInside;
sceneData.PassHeights = passHeights;
sceneData.Zone = [zoneRadius 3 zoneCenter];
sceneData.CountedRows = [firstRows3 lastRows3];

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): a noisy point that jumps into a zone must not start a lap'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): three passes, one point every 0.1 m, by a zone of radius %.2f m', zoneRadius)}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: count the points inside the zone in each pass'}, ...
	3, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: with MinPointsInZone=3, the usual value, %.0f of the 3 passes count', length(firstRows3))}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: with MinPointsInZone=5, %.0f of the 3 passes count: too strict for points this far apart', length(firstRows5))}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({'Panel 6 (summary): a pass counts when enough points in a row are inside the zone.'; ...
	'Notice: faster driving puts the points further apart, so it needs a larger zone or fewer points.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(4))];

%% Play the panels
fcn_Laps_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Laps_pointZone', StartPanel=startPanel);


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
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws the scene up to a stage (1 the goal, 2 the passes and the zone, 3
% the points inside, one pass per step, 4 the passes that count, 5 none
% that count) into cleared axes.
stepLines = {};
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-0.7 0.9]);
ylim(demoAxes,[-0.35 0.45]);
xlabel(demoAxes,'X [m]');
ylabel(demoAxes,'Y [m]');
if stage < 2
	return
end

% Stage 2: the three passes and the zone
pathXY = sceneData.PathXY;
plot(demoAxes, pathXY(:,1), pathXY(:,2), 'b.-', 'LineWidth', 1.5, 'MarkerSize', 14, 'DisplayName', 'The path');
fcn_INTERNAL_drawZone(demoAxes, sceneData.Zone, [0 0.6 0], 'Point zone');
for ith_pass = 1:3
	text(demoAxes, 0.64, sceneData.PassHeights(ith_pass), sprintf('Pass %.0f', ith_pass));
end

% Stage 3: the points inside, one pass per step
if stage == 3
	flagsThisPass = false(size(pathXY,1),1);
	flagsThisPass((stepIndex-1)*sceneData.NumPerPass + (1:sceneData.NumPerPass)) = true;
	theseRows = flagsThisPass & sceneData.FlagsInside;
	plot(demoAxes, pathXY(theseRows,1), pathXY(theseRows,2), 'o', 'Color', [0.93 0.55 0], 'LineWidth', 2, 'MarkerSize', 11, 'DisplayName', 'Points inside the zone');
	stepLines = {sprintf('Pass %.0f: %.0f points inside', stepIndex, sceneData.NumInside(stepIndex))};
end

% Stage 4: the passes that count
if stage == 4
	for ith_zone = 1:size(sceneData.CountedRows,1)
		theseRows = sceneData.CountedRows(ith_zone,1):sceneData.CountedRows(ith_zone,2);
		plot(demoAxes, pathXY(theseRows,1), pathXY(theseRows,2), 'o-', 'Color', [0 0.6 0], 'LineWidth', 3, 'MarkerSize', 11, ...
			'DisplayName', sprintf('Counted: points %.0f to %.0f', theseRows(1), theseRows(end)));
	end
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
