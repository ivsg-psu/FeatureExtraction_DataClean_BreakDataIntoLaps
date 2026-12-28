% script_test_fcn_Laps_plotSegmentZoneDefinition.m
% Tests fcn_Laps_plotSegmentZoneDefinition.m
%
% IVSG template: test script v1.2 (2026-12-12)
       
% REVISION HISTORY:
%
% 2022_04_10 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotSegmentZoneDefinition
%   % * First write of the code
% 
% 2022_07_23 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotSegmentZoneDefinition
%   % * More examples
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotSegmentZoneDefinition
%   % * Standardized headers on all test scripts
%
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotSegmentZoneDefinition
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Added tests for the plot handle cell array outputs
%   % * Tightened handle checks: both returned handles must be valid
%   %   % graphics objects in the expected figure (fcn_INTERNAL_checkPlotHandles)
%   % * Case 10002 (no figNum) now checks that the plot goes into the
%   %   % current figure, matching its title
%   % * Added case 10007: figNum of -1, and DisplayName labels
%   % * Converted calls to Name=Value optional inputs (PlotStyle, FigNum)
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_Laps_plotSegmentZoneDefinition
%   % * Test script template v1.2: each case keeps its figure's handle and
%   %   % checks that figure, not gcf, which can change in hidden runs
%   % * Each DEMO case explains the inputs of its call and can be copied as it
%   %   % is; lines only the test needs are marked
%   % * Removed commented-out code from the fast-mode section
%   % * The TEST section starts as in the template
%   % * The empty BUG section says so
%   % * Added tests of the older call form, optional inputs by position,
%   %   % and of the same input given both ways
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_Laps_plotSegmentZoneDefinition
%   % * The option PlotStyle is now named LineSpec
%   % * Plot styles are also tested with [] as the figure, in both forms

% TO-DO:
%
% 2025_11_21 by Sean Brennan, sbrennan@psu.edu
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

%% DEMO case: basic demo
figNum = 10001;
titleString = sprintf('DEMO case: basic demo');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% For it to use defaults
% The call, exactly as you would type it:
%   [1 2; 3 4]: the zone: [Xstart Ystart; Xend Yend]
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotSegmentZoneDefinition([1 2; 3 4], FigNum=figNum);
axis(findobj(figHandle,'Type','axes'),[-5 5 -5 5]);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: Call the plot command without figure number to show it defaults to last figure
figNum = 10002;
titleString = sprintf('DEMO case: Call the plot command without figure number to show it defaults to last figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% For it to use defaults
% The call, exactly as you would type it:
%   [1 2; 3 4]: the zone: [Xstart Ystart; Xend Yend]
cellArrayOfPlotHandles = fcn_Laps_plotSegmentZoneDefinition([1 2; 3 4]);
axis(findobj(figHandle,'Type','axes'),[-5 5 -5 5]);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Check variable values
% Are the laps starting at expected points?;

% Make sure plot went into the current figure, not a new one
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: Show that can set the color
figNum = 10003;
titleString = sprintf('DEMO case: Show that can set the color');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% First, put it into our figure
figure(10011); % another figure is the current one: FigNum decides where the plot goes
plotStyle = 'b.-';
% The call, exactly as you would type it:
%   [1 2; 3 4]: the zone: [Xstart Ystart; Xend Yend]
%   LineSpec: the line style and color, as for plot
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotSegmentZoneDefinition([1 2; 3 4],LineSpec=plotStyle,FigNum=figNum);
axis(findobj(figHandle,'Type','axes'),[-5 5 -5 5]);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: Show that can set the figure without specifying plot color
figNum = 10004;
titleString = sprintf('DEMO case: Show that can set the figure without specifying plot color');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% leave the plot style empty
% The call, exactly as you would type it:
%   [1 2; 3 4]: the zone: [Xstart Ystart; Xend Yend]
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotSegmentZoneDefinition([1 2; 3 4],FigNum=figNum);
axis(findobj(figHandle,'Type','axes'),[-5 5 -5 5]);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: Call the plot command to show how it works. First, put it into our figure
figNum = 10005;
titleString = sprintf('DEMO case: Call the plot command to show how it works. First, put it into our figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% The call names the figure to plot into
plotStyle = 'g.-';
% The call, exactly as you would type it:
%   [1 2; 3 4]: the zone: [Xstart Ystart; Xend Yend]
%   LineSpec: the line style and color, as for plot
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotSegmentZoneDefinition([1 2; 3 4],LineSpec=plotStyle,FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: Call to show coloring
figNum = 10006;
titleString = sprintf('DEMO case: Call to show coloring');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

plotStyle = 'r.-';
% The call, exactly as you would type it:
%   [1 2; 3 4]: the zone: [Xstart Ystart; Xend Yend]
%   LineSpec: the line style and color, as for plot
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotSegmentZoneDefinition([1 2; 3 4],LineSpec=plotStyle,FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: figNum of -1 skips input checks and plots into the current figure
figNum = 10007;
titleString = sprintf('DEMO case: figNum of -1 skips input checks and plots into the current figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% The call, exactly as you would type it:
%   [1 2; 3 4]: the zone: [Xstart Ystart; Xend Yend]
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotSegmentZoneDefinition([1 2; 3 4], FigNum=-1);
axis(findobj(figHandle,'Type','axes'),[-5 5 -5 5]);

% For automatic testing only: check the results
% Plot went into the current figure, which is figNum
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Lines are labeled for legends
assert(strcmp(get(cellArrayOfPlotHandles{1},'DisplayName'),'Segment zone definition'));
assert(strcmp(get(cellArrayOfPlotHandles{2},'DisplayName'),'Segment zone direction'));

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

%% TEST case: wrong zones are errors with their own ID
figNum = 20001;
titleString = sprintf('TEST case: wrong zones are errors with their own ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

wrongZones = {
    [1 2 3; 4 5 6]; % Three columns
    [1 2];          % One row
    [1 2; 3 NaN];   % A NaN
    ['ab'; 'cd'];   % Not numbers
    };
for ith_case = 1:length(wrongZones)
    errorID = '';
    try
        fcn_Laps_plotSegmentZoneDefinition(wrongZones{ith_case});
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,'Laps:plotSegmentZoneDefinition:badZone'));
end

%% TEST case: plot style and figure number by position, the older form, give the same plot
figNum = 20002;
titleString = sprintf('TEST case: plot style and figure number by position, the older form, give the same plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);
otherFigure = figure(200021); clf(otherFigure); % Now the current figure

zoneDefinition = [1 2; 3 4];
looks = {'Color','LineStyle','Marker','LineWidth','XData','YData'}; % What is compared

% The style 'p' (a star marker) guards the option names: MATLAB accepts
% shortened names, so no option may have a name that starts with a style
for plotStyle = {'g', 'r-', 'b--', 'p', []} % [] leaves the style out
    % Style and figure number: the plot goes into that figure
    clf(figHandle);
    oldHandles = fcn_Laps_plotSegmentZoneDefinition(zoneDefinition, plotStyle{1}, figNum);
    oldLook = get(oldHandles{1},looks);
    assert(isequal(figHandle,ancestor(oldHandles{1},'figure')));
    clf(figHandle);
    newHandles = fcn_Laps_plotSegmentZoneDefinition(zoneDefinition, LineSpec=plotStyle{1}, FigNum=figNum);
    assert(isequal(oldLook,get(newHandles{1},looks)));

    % Style only, then style and -1: the plot goes into the current figure
    clf(otherFigure); set(groot,'CurrentFigure',otherFigure);
    oldHandles = fcn_Laps_plotSegmentZoneDefinition(zoneDefinition, plotStyle{1});
    assert(isequal(otherFigure,ancestor(oldHandles{1},'figure')));
    assert(isequal(oldLook,get(oldHandles{1},looks)));
    clf(otherFigure); set(groot,'CurrentFigure',otherFigure);
    oldHandles = fcn_Laps_plotSegmentZoneDefinition(zoneDefinition, plotStyle{1}, -1);
    assert(isequal(otherFigure,ancestor(oldHandles{1},'figure')));
    assert(isequal(oldLook,get(oldHandles{1},looks)));

    % Style and [] as the figure, in both forms: also the current figure
    clf(otherFigure); set(groot,'CurrentFigure',otherFigure);
    oldHandles = fcn_Laps_plotSegmentZoneDefinition(zoneDefinition, plotStyle{1}, []);
    assert(isequal(otherFigure,ancestor(oldHandles{1},'figure')));
    assert(isequal(oldLook,get(oldHandles{1},looks)));
    clf(otherFigure); set(groot,'CurrentFigure',otherFigure);
    newHandles = fcn_Laps_plotSegmentZoneDefinition(zoneDefinition, LineSpec=plotStyle{1}, FigNum=[]);
    assert(isequal(otherFigure,ancestor(newHandles{1},'figure')));
    assert(isequal(oldLook,get(newHandles{1},looks)));
end
close(otherFigure);

%% TEST case: the same input given both ways is an error
figNum = 20003;
titleString = sprintf('TEST case: the same input given both ways is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

zoneDefinition = [1 2; 3 4];
callsGivenTwice = {
    @() fcn_Laps_plotSegmentZoneDefinition(zoneDefinition, 'g', LineSpec='r');
    @() fcn_Laps_plotSegmentZoneDefinition(zoneDefinition, 'g', figNum, FigNum=figNum);
    @() fcn_Laps_plotSegmentZoneDefinition(zoneDefinition, 'p', figNum, FigNum=figNum);
    };
for ith_call = 1:length(callsGivenTwice)
    errorID = '';
    try
        callsGivenTwice{ith_call}();
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,'Laps:plotSegmentZoneDefinition:givenTwice'));
end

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
