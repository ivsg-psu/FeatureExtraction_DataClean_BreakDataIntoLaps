%% script_demo_Laps_breakIntoLaps
% Demo: break a recorded path into laps, with a start zone and an end zone, using
% fcn_Laps_breakDataIntoLaps. The path is one of the sample laps, in meters.
%
% How to run: first run script_demo_Laps from the repo root (it puts this
% repo's folders on the path), then either choose this demo from its menu,
% or type:
%       script_demo_Laps_breakIntoLaps
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Laps_breakIntoLaps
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
if ~exist('fcn_Laps_breakDataIntoLaps','file') || ~exist('fcn_Laps_demoPanels','file')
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
goalText = sprintf('%s: break a recorded path into laps', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% A recorded path, as X and Y in meters: a hand-drawn course, driven three
% times without stopping
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1);
pathXY = sampleLaps{9};

% Where a lap starts and ends: [radius num_points X Y], lengths in meters
startZone = [10 3 0 0];
endZone = [30 3 0 -60];

% The laps, each one a path, and the parts before the first and after the
% last lap
[laps, entryPath, exitPath] = fcn_Laps_breakDataIntoLaps(pathXY, startZone, EndZone=endZone);

% The same laps as row numbers of the path
lapRows = fcn_Laps_breakDataIntoLapIndices(pathXY, startZone, EndZone=endZone);

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.StartZone = startZone;
sceneData.EndZone = endZone;
sceneData.Laps = laps;
sceneData.LapRows = lapRows;
sceneData.EntryPath = entryPath;
sceneData.ExitPath = exitPath;
numLaps = length(laps);

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): cut one long recording into its laps'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): the recorded path, %.0f points, driven several times over the same course', size(pathXY,1))}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: a lap starts in the green zone (radius %.0f m) and ends in the red zone (radius %.0f m)', startZone(1), endZone(1)); ...
	sprintf('Each zone needs at least %.0f points in a row inside it, so one stray point does not count.', startZone(2))}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: fcn_Laps_breakDataIntoLaps finds %.0f laps', numLaps)}, ...
	numLaps, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: what is left: %.0f points up to the first lap (entry), %.0f points from the end of the last lap (exit)', size(entryPath,1), size(exitPath,1))}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): one recording gave %.0f laps, ready to compare with each other.', numLaps); ...
	'Notice: a lap runs from the first point inside the start zone to the last point inside the end zone.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_Laps_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Laps_breakIntoLaps', StartPanel=startPanel);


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
% Draws the scene up to a stage (1 the goal, 2 the path, 3 the zones, 4 one
% lap at a time, 5 the entry and exit, 6 all laps) into cleared axes.
stepLines = {};
lapColors = [0 0.45 0.74; 0.93 0.55 0; 0.49 0.18 0.56; 0.3 0.3 0.3];
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-90 90]);
ylim(demoAxes,[-100 80]);
xlabel(demoAxes,'X [m]');
ylabel(demoAxes,'Y [m]');
if stage < 2
	return
end

% Stage 2: the whole recorded path
pathXY = sceneData.PathXY;
plot(demoAxes, pathXY(:,1), pathXY(:,2), '-', 'Color', [0.7 0.7 0.7], 'LineWidth', 1.5, 'DisplayName', 'The recorded path');
plot(demoAxes, pathXY(1,1), pathXY(1,2), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 7, 'DisplayName', 'Where the recording starts');

% Stage 3: the zones
if stage >= 3
	fcn_INTERNAL_drawZone(demoAxes, sceneData.StartZone, [0 0.6 0], 'Start zone');
	fcn_INTERNAL_drawZone(demoAxes, sceneData.EndZone, [0.85 0 0], 'End zone');
end

% Stage 4: one lap per step; stage 6: all of them
if stage == 4
	thisLap = sceneData.Laps{stepIndex};
	theseRows = sceneData.LapRows{stepIndex};
	plot(demoAxes, thisLap(:,1), thisLap(:,2), '.-', 'Color', lapColors(stepIndex,:), 'LineWidth', 2.5, 'MarkerSize', 12, ...
		'DisplayName', sprintf('Lap %.0f', stepIndex));
	stepLines = {sprintf('Lap %.0f: points %.0f to %.0f of the path', stepIndex, theseRows(1), theseRows(end))};
elseif stage == 6
	for ith_lap = 1:length(sceneData.Laps)
		thisLap = sceneData.Laps{ith_lap};
		plot(demoAxes, thisLap(:,1), thisLap(:,2), '-', 'Color', lapColors(ith_lap,:), 'LineWidth', 2, ...
			'DisplayName', sprintf('Lap %.0f', ith_lap));
	end
end

% Stage 5: the parts before the first lap and after the last
if stage == 5
	plot(demoAxes, sceneData.EntryPath(:,1), sceneData.EntryPath(:,2), 'c.-', 'LineWidth', 3, 'MarkerSize', 14, 'DisplayName', 'Entry');
	plot(demoAxes, sceneData.ExitPath(:,1), sceneData.ExitPath(:,2), 'm.-', 'LineWidth', 3, 'MarkerSize', 14, 'DisplayName', 'Exit');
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
