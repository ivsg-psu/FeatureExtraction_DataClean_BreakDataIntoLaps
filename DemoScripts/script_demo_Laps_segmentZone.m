%% script_demo_Laps_segmentZone
% Demo: a segment zone counts a crossing in one direction only, using
% fcn_Laps_findSegmentZoneStartStop. Lengths are in meters.
%
% How to run: first run script_demo_Laps from the repo root (it puts this
% repo's folders on the path), then either choose this demo from its menu,
% or type:
%       script_demo_Laps_segmentZone
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Laps_segmentZone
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
goalText = sprintf('%s: a line counts only when it is crossed the right way', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% A path that goes back and forth over the same line, in meters
pathXY = [-4 1; -1 1; 2 1; 4 2; 1 3; -2 3; -4 4; -1 5; 2 5; 4 6; 1 7; -2 7; -4 7];

% The line, from its start point to its end point: [X_start Y_start; X_end Y_end]
segmentZone = [0 0; 0 8];
turnedZone = flipud(segmentZone);

% Every crossing, whichever way, as the point just before it
crossingRows = find(diff(sign(pathXY(:,1)))~=0);

% The crossings that count, for the line and for the line turned around
countedRows = fcn_Laps_findSegmentZoneStartStop(pathXY, segmentZone);
turnedRows = fcn_Laps_findSegmentZoneStartStop(pathXY, turnedZone);

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.SegmentZone = segmentZone;
sceneData.TurnedZone = turnedZone;
sceneData.CrossingRows = crossingRows;
sceneData.CountedRows = countedRows;
sceneData.TurnedRows = turnedRows;
numCrossings = length(crossingRows);

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): backing up over the start line must not start a new lap'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({'Panel 2 (setup): a path that goes back and forth, starting at the black dot'}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: a segment zone, drawn from its start point S to its end point E'; ...
	'The arrow shows the direction that counts: S is on the driver''s right, and E on the left'}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: the path crosses the line %.0f times', numCrossings)}, ...
	numCrossings, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: swap S and E, and the other %.0f crossings count instead', length(turnedRows))}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): of %.0f crossings, %.0f count, all in the direction of the arrow.', numCrossings, length(countedRows)); ...
	'Notice: to count the other direction, swap the two points of the segment.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_Laps_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Laps_segmentZone', StartPanel=startPanel);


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
% Draws the scene up to a stage (1 the goal, 2 the path, 3 the line, 4 one
% crossing per step, 5 the line turned around, 6 all that count) into
% cleared axes.
stepLines = {};
countColor = [0 0.6 0];
missColor = [0.6 0.6 0.6];
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-7 7]);
ylim(demoAxes,[-1 9]);
xlabel(demoAxes,'X [m]');
ylabel(demoAxes,'Y [m]');
if stage < 2
	return
end

% Stage 2: the path
pathXY = sceneData.PathXY;
plot(demoAxes, pathXY(:,1), pathXY(:,2), 'b.-', 'LineWidth', 1.5, 'MarkerSize', 14, 'DisplayName', 'The path');
plot(demoAxes, pathXY(1,1), pathXY(1,2), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 8, 'DisplayName', 'Where the path starts');

% Stage 3: the line, with its two points named; stage 5: turned around
if stage >= 3
	thisZone = sceneData.SegmentZone;
	if stage == 5
		thisZone = sceneData.TurnedZone;
	end
	fcn_INTERNAL_drawZone(demoAxes, thisZone, [0.85 0 0], 'Segment zone');
	text(demoAxes, thisZone(1,1)+0.2, thisZone(1,2)-0.4*sign(thisZone(2,2)-thisZone(1,2)), 'S', 'FontWeight', 'bold');
	text(demoAxes, thisZone(2,1)+0.2, thisZone(2,2)+0.4*sign(thisZone(2,2)-thisZone(1,2)), 'E', 'FontWeight', 'bold');
end

% Stage 4: one crossing per step
if stage == 4
	thisRow = sceneData.CrossingRows(stepIndex);
	if ismember(thisRow, sceneData.CountedRows)
		thisColor = countColor;
		resultText = 'counts';
	else
		thisColor = missColor;
		resultText = 'does not count: it goes against the arrow';
	end
	plot(demoAxes, pathXY(thisRow:thisRow+1,1), pathXY(thisRow:thisRow+1,2), 'o-', 'Color', thisColor, 'LineWidth', 4, 'MarkerSize', 9, ...
		'DisplayName', 'This crossing');
	stepLines = {sprintf('Crossing %.0f, from point %.0f to point %.0f, %s', stepIndex, thisRow, thisRow+1, resultText)};
end

% Stages 5 and 6: every crossing that counts
if stage >= 5
	theseRows = sceneData.CountedRows;
	if stage == 5
		theseRows = sceneData.TurnedRows;
	end
	% One line, with a gap (NaN) between crossings
	countedX = [pathXY(theseRows,1)'; pathXY(theseRows+1,1)'; nan(1,length(theseRows))];
	countedY = [pathXY(theseRows,2)'; pathXY(theseRows+1,2)'; nan(1,length(theseRows))];
	plot(demoAxes, countedX(:), countedY(:), 'o-', 'Color', countColor, 'LineWidth', 4, 'MarkerSize', 9, 'DisplayName', 'Crossings that count');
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
