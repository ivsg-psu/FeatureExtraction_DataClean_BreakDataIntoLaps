%% script_demo_Laps_sampleLaps
% Demo: the nine sample paths that fcn_Laps_fillSampleLaps makes for trying out the
% library. They are in meters.
%
% How to run: first run script_demo_Laps from the repo root (it puts this
% repo's folders on the path), then either choose this demo from its menu,
% or type:
%       script_demo_Laps_sampleLaps
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Laps_sampleLaps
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
if ~exist('fcn_Laps_fillSampleLaps','file') || ~exist('fcn_Laps_demoPanels','file')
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
goalText = sprintf('%s: nine sample paths to try the library on', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% The sample paths, in meters. No figure is asked for, as the panels draw
% them.
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1);
numSamples = length(sampleLaps);

% What each one is
sampleNames = {'a circle, three times around', 'a figure 8, three times', 'out and back, around a teardrop', ...
	'a figure 8 of two teardrops, three times', 'number 1, with random changes', 'number 2, with random changes', ...
	'number 3, with random changes', 'number 4, with random changes', 'a course drawn by hand, three times'};

% What the drawing function needs, in one structure
sceneData.SampleLaps = sampleLaps;
sceneData.SampleNames = sampleNames;

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): see the paths that come with the library, before using your own data'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2: sampleLaps = fcn_Laps_fillSampleLaps gives %.0f paths, sampleLaps{1} to sampleLaps{%.0f}', numSamples, numSamples)}, ...
	numSamples, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: numbers 5 to 8 are numbers 1 to 4 with random changes, like real driving'}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4 (summary): %.0f sample paths, from a simple circle to a course drawn by hand.', numSamples); ...
	'Notice: the random changes are the same each time, so results can be compared from run to run.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(4))];

%% Play the panels
fcn_Laps_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Laps_sampleLaps', StartPanel=startPanel);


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
% Draws one stage (1 the goal, 2 one sample path per step, 3 a path and its
% copy with random changes, 4 the last path) into cleared axes.
stepLines = {};
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlabel(demoAxes,'X [m]');
ylabel(demoAxes,'Y [m]');
xlim(demoAxes,[-180 180]);
ylim(demoAxes,[-90 90]);
switch stage
	case 1
		return
	case 2
		theseSamples = stepIndex;
	case 3
		theseSamples = [1 5];
	otherwise
		theseSamples = 9;
end

lineColors = [0 0.45 0.74; 0.93 0.55 0];
for ith_sample = 1:length(theseSamples)
	thisSample = theseSamples(ith_sample);
	thisPath = sceneData.SampleLaps{thisSample};
	plot(demoAxes, thisPath(:,1), thisPath(:,2), '-', 'Color', lineColors(ith_sample,:), 'LineWidth', 1.5, ...
		'DisplayName', sprintf('sampleLaps{%.0f}', thisSample));
	if ith_sample == 1
		plot(demoAxes, thisPath(1,1), thisPath(1,2), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 7, 'DisplayName', 'Where it starts');
	end
end
if stage == 2
	stepLines = {sprintf('sampleLaps{%.0f}: %s, %.0f points', stepIndex, sceneData.SampleNames{stepIndex}, size(thisPath,1))};
end
legend(demoAxes,'Interpreter','none'); % fcn_Laps_demoPanels places it under the plot, centered
end % Ends fcn_INTERNAL_drawScene
