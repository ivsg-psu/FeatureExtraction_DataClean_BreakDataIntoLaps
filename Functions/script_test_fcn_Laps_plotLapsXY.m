% script_test_fcn_Laps_plotLapsXY.m
% Tests fcn_Laps_plotLapsXY
%
% IVSG template: test script v1.2 (2026-12-12)
       
% REVISION HISTORY:
%
% 2022_04_02 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotLapsXY
%   % * First write of the code
% 
% 2025_07_02 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotLapsXY
%   % * Removed traversal input type and replaced with cell array of paths
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotLapsXY
%   % * Standardized headers on all test scripts
%
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotLapsXY
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Added tests for the plot handle cell array outputs
%   % * Tightened handle checks: every returned handle must be a valid
%   %   % graphics object in the expected figure (fcn_INTERNAL_checkPlotHandles)
%   % * Added cases: no figNum, row cell array, empty entries and legend
%   %   % contents, and figNum of -1
%   % * Converted calls to Name=Value optional inputs (FigNum)
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_Laps_plotLapsXY
%   % * Test script template v1.2: each case keeps its figure's handle and
%   %   % checks that figure, not gcf, which can change in hidden runs
%   % * Each DEMO case explains the inputs of its call and can be copied as it
%   %   % is; lines only the test needs are marked
%   % * Removed commented-out code from the fast-mode section
%   % * The TEST section starts as in the template
%   % * The empty BUG section says so
%   % * Added tests of the older call form, optional inputs by position,
%   %   % and of the same input given both ways

% TO-DO:
%
% 2025_11_21 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotLapsXY
%   % * (fill in items here)


%% Set up the workspace
close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

close all;
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case: Basic demo
figNum = 10001;
titleString = sprintf('DEMO case: Basic demo');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Fill in some dummy data
cellArrayOfPaths = fcn_Laps_fillSampleLaps;
 

% The call, exactly as you would type it:
%   cellArrayOfPaths: the paths to plot, in a cell array
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotLapsXY(cellArrayOfPaths, FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, numel(cellArrayOfPaths), figNum);

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: The plot goes into the figure given by FigNum, not the current one
figNum = 10002;
titleString = sprintf('DEMO case: The plot goes into the figure given by FigNum, not the current one');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in some dummy data
cellArrayOfPaths = fcn_Laps_fillSampleLaps;

figure(10011); % another figure is the current one: FigNum decides where the plot goes
% The call, exactly as you would type it:
%   cellArrayOfPaths: the paths to plot, in a cell array
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotLapsXY(cellArrayOfPaths,FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, numel(cellArrayOfPaths), figNum);

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: Call without figure number to show it plots into the current figure
figNum = 10003;
titleString = sprintf('DEMO case: Call without figure number to show it plots into the current figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in some dummy data
cellArrayOfPaths = fcn_Laps_fillSampleLaps;

% No figure number, so the plot goes into the current figure (figNum)
% The call, exactly as you would type it:
%   cellArrayOfPaths: the paths to plot, in a cell array
cellArrayOfPlotHandles = fcn_Laps_plotLapsXY(cellArrayOfPaths);

% For automatic testing only: check the results
% Check variable types, sizes, and that every handle is a line in figNum
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, numel(cellArrayOfPaths), figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% Check assertions for basic path operations and function testing
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                              _   _                 
%      /\                     | | (_)                
%     /  \   ___ ___  ___ _ __| |_ _  ___  _ __  ___ 
%    / /\ \ / __/ __|/ _ \ '__| __| |/ _ \| '_ \/ __|
%   / ____ \\__ \__ \  __/ |  | |_| | (_) | | | \__ \
%  /_/    \_\___/___/\___|_|   \__|_|\___/|_| |_|___/
%                                                    
%                                                    
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Assertions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST cases\n');

%% TEST case: Row (1 x N) cell array input
figNum = 20001;
titleString = sprintf('TEST case: Row (1 x N) cell array input');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in some dummy data, then make it a row cell array
cellArrayOfPaths = fcn_Laps_fillSampleLaps;
cellArrayOfPaths = cellArrayOfPaths';
assert(1==size(cellArrayOfPaths,1));

cellArrayOfPlotHandles = fcn_Laps_plotLapsXY(cellArrayOfPaths, FigNum=figNum);

% Output is still a column, one handle per path
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, numel(cellArrayOfPaths), figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Empty entries keep their place and are hidden from the legend
figNum = 20002;
titleString = sprintf('TEST case: Empty entries keep their place and are hidden from the legend');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in some dummy data, with empty entries in the middle and at the end
samplePaths = fcn_Laps_fillSampleLaps;
cellArrayOfPaths = {samplePaths{1}; []; samplePaths{2}; []};

cellArrayOfPlotHandles = fcn_Laps_plotLapsXY(cellArrayOfPaths, FigNum=figNum);

% One handle per entry, including the empty ones
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 4, figNum);

% Handles keep the position of their path
assert(strcmp(get(cellArrayOfPlotHandles{3},'DisplayName'),'Path 3'));

% Only the two non-empty paths appear in the legend. The empty paths and
% the green/red start/end markers are hidden from it.
h_legend = legend(findobj(figHandle,'Type','axes'),'show');
assert(isequal(sort(h_legend.String), {'Path 1','Path 3'}));

sgtitle(figHandle, titleString, 'Interpreter','none');

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: figNum of -1 skips input checks and plots into the current figure
figNum = 20003;
titleString = sprintf('TEST case: figNum of -1 skips input checks and plots into the current figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in some dummy data
cellArrayOfPaths = fcn_Laps_fillSampleLaps;

cellArrayOfPlotHandles = fcn_Laps_plotLapsXY(cellArrayOfPaths, FigNum=-1);

% Plot went into the current figure, which is figNum
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, numel(cellArrayOfPaths), figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: wrong inputs are errors with their own ID
figNum = 20004;
titleString = sprintf('TEST case: wrong inputs are errors with their own ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

wrongInputs = {
    ones(5,2);      % Not a cell array
    {ones(5,4)};    % A path with four columns
    {[0 0]};        % A path with only one point
    {[0 0; NaN 1]}; % A path with a NaN
    };
for ith_case = 1:length(wrongInputs)
    errorID = '';
    try
        fcn_Laps_plotLapsXY(wrongInputs{ith_case});
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,'Laps:plotLapsXY:badPaths'));
end

%% TEST case: the figure number by position, the older form, plots into that figure
figNum = 20005;
titleString = sprintf('TEST case: the figure number by position, the older form, plots into that figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);
otherFigure = figure(200051); clf(otherFigure); % Now the current figure

twoPaths = {[0 0; 1 1; 2 0]; [0 1; 3 1]};

% A figure number: the plot goes into it, not into the current figure
plotHandles = fcn_Laps_plotLapsXY(twoPaths, figNum);
assert(isequal(2,length(plotHandles)));
assert(isequal(figHandle,ancestor(plotHandles{1},'figure')));
assert(isequal(twoPaths{1}(:,1)',get(plotHandles{1},'XData')));

% -1: the plot goes into the current figure
set(groot,'CurrentFigure',otherFigure);
plotHandles = fcn_Laps_plotLapsXY(twoPaths, -1);
assert(isequal(otherFigure,ancestor(plotHandles{1},'figure')));
close(otherFigure);

%% TEST case: the figure number given both ways is an error
figNum = 20006;
titleString = sprintf('TEST case: the figure number given both ways is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

errorID = '';
try
    fcn_Laps_plotLapsXY({[0 0; 1 1]}, figNum, FigNum=figNum);
catch ME
    errorID = ME.identifier;
end
assert(strcmp(errorID,'Laps:plotLapsXY:givenTwice'));

%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases (there are no fast modes for plotting functions) \n');
% (none: a plotting function always plots. FigNum=-1 is tested above)


%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

% close all;

%% BUG
% (none yet)

%% Fail conditions
if 1==0
    
end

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

%% fcn_INTERNAL_checkPlotHandles
function fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, Nexpected, figNumExpected)
% Checks that the plot function returned a column cell array with exactly
% Nexpected entries, that every entry is a valid graphics handle (an empty
% cell would otherwise pass a length check), and that every handle was
% drawn into the expected figure.
assert(iscell(cellArrayOfPlotHandles));
assert(isequal([Nexpected 1], size(cellArrayOfPlotHandles)));
for ith_handle = 1:Nexpected
    thisHandle = cellArrayOfPlotHandles{ith_handle};
    assert(~isempty(thisHandle));
    assert(all(isgraphics(thisHandle)));
    assert(isequal(figNumExpected, get(ancestor(thisHandle,'figure'),'Number')));
end
end % Ends fcn_INTERNAL_checkPlotHandles
