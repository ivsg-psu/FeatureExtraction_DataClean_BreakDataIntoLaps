%% script_demo_Laps_excursionZone
% Demo: why a lap may need an excursion zone, a place that must be reached before
% the lap can end, using fcn_Laps_breakDataIntoLaps. Lengths are in meters.
%
% How to run: first run script_demo_Laps from the repo root (it puts this
% repo's folders on the path), then either choose this demo from its menu,
% or type:
%       script_demo_Laps_excursionZone
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Laps_excursionZone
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
goalText = sprintf('%s: an excursion zone keeps a lap from ending too soon', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% A course around a circle of radius 50 m, one point every 2 degrees. The
% finish is just after the start, as in many marathons.
courseRadius = 50;
courseAngles = (-20:2:400)'*pi/180;
pathXY = courseRadius*[cos(courseAngles) sin(courseAngles)];

% The zones: [radius num_points X Y], lengths in meters
finishAngle = 25*pi/180;
startZone = [6 3 courseRadius 0];
endZone = [6 3 courseRadius*cos(finishAngle) courseRadius*sin(finishAngle)];
excursionZone = [15 3 -courseRadius 0];

% The laps without and with the excursion zone
lapsWithout = fcn_Laps_breakDataIntoLaps(pathXY, startZone, EndZone=endZone);
lapsWith = fcn_Laps_breakDataIntoLaps(pathXY, startZone, EndZone=endZone, ExcursionZone=excursionZone);

% The length of each lap, in meters
lengthOf = @(lapXY) sum(sqrt(sum(diff(lapXY).^2,2)));
lengthsWithout = cellfun(lengthOf, lapsWithout);
lengthsWith = cellfun(lengthOf, lapsWith);

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.StartZone = startZone;
sceneData.EndZone = endZone;
sceneData.ExcursionZone = excursionZone;
sceneData.LapsWithout = lapsWithout;
sceneData.LapsWith = lapsWith;

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): find the full lap, when the finish is just after the start'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): a round course of radius %.0f m, driven a little more than once, from the black dot', courseRadius)}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: the start zone, and the end zone just after it'}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: with only these two zones, the "lap" ends at once: %.0f m long', lengthsWithout(1))}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5: add an excursion zone, far out on the course: a lap must reach it before it can end'}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): with the excursion zone, the lap goes all the way around: %.0f m, not %.0f m.', lengthsWith(1), lengthsWithout(1)); ...
	'Notice: the first pass through the end zone is ignored, as the excursion zone was not reached yet.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_Laps_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Laps_excursionZone', StartPanel=startPanel);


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
% Draws the scene up to a stage (1 the goal, 2 the path, 3 the start and end
% zones, 4 the short lap, 5 the excursion zone, 6 the full lap) into cleared
% axes.
stepLines = {};
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-90 90]);
ylim(demoAxes,[-65 65]);
xlabel(demoAxes,'X [m]');
ylabel(demoAxes,'Y [m]');
if stage < 2
	return
end

% Stage 2: the path
pathXY = sceneData.PathXY;
plot(demoAxes, pathXY(:,1), pathXY(:,2), '-', 'Color', [0.7 0.7 0.7], 'LineWidth', 2, 'DisplayName', 'The path');
plot(demoAxes, pathXY(1,1), pathXY(1,2), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 7, 'DisplayName', 'Where the path starts');

% Stage 3: the start and end zones; stage 5: the excursion zone
if stage >= 3
	fcn_INTERNAL_drawZone(demoAxes, sceneData.StartZone, [0 0.6 0], 'Start zone');
	fcn_INTERNAL_drawZone(demoAxes, sceneData.EndZone, [0.85 0 0], 'End zone');
end
if stage >= 5
	fcn_INTERNAL_drawZone(demoAxes, sceneData.ExcursionZone, [0.49 0.18 0.56], 'Excursion zone');
end

% Stage 4: the short lap found without the excursion zone; stage 6: the
% full lap found with it
if stage == 4
	thisLap = sceneData.LapsWithout{1};
	plot(demoAxes, thisLap(:,1), thisLap(:,2), '-', 'Color', [0.93 0.55 0], 'LineWidth', 4, 'DisplayName', 'The lap found');
elseif stage == 6
	thisLap = sceneData.LapsWith{1};
	plot(demoAxes, thisLap(:,1), thisLap(:,2), '-', 'Color', [0 0.45 0.74], 'LineWidth', 4, 'DisplayName', 'The lap found');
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
