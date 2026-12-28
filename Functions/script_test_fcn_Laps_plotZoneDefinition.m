% script_test_fcn_Laps_plotZoneDefinition.m
% Tests fcn_Laps_plotZoneDefinition.m
%
% IVSG template: test script v1.2 (2026-12-12)
       
% REVISION HISTORY:
%
% 2022_07_23 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotZoneDefinition
%   % * First write of the code, based on fcn_Laps_plotSegmentZoneDefinition
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotZoneDefinition
%   % * Standardized headers on all test scripts
%
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_plotZoneDefinition
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Test case 10002 titled "defaults to last figure", but its 
%   %   % assertion actually checks that a new figure opened, 
%   %   % so the test is incorrect. This is fixed.
%   % * Added tests of cellArrayOfPlotHandles
%   % * Tightened handle checks: both returned handles must be valid
%   %   % graphics objects in the expected figure (fcn_INTERNAL_checkPlotHandles)
%   % * Added case 10007: point zone without figNum, segment zone with -1
%   % * Converted calls to Name=Value optional inputs (PlotStyle, FigNum)
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_Laps_plotZoneDefinition
%   % * Test script template v1.2: each case keeps its figure's handle and
%   %   % checks that figure, not gcf, which can change in hidden runs
%   % * Each DEMO case explains the inputs of its call and can be copied as it
%   %   % is; lines only the test needs are marked
%   % * Added test 20001
%   % * Removed commented-out code from the fast-mode section
%   % * The TEST section starts as in the template
%   % * The empty BUG section says so
%   % * Added tests of the older call form, optional inputs by position,
%   %   % and of the same input given both ways
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_Laps_plotZoneDefinition
%   % * The option PlotStyle is now named LineSpec
%   % * Plot styles are also tested with [] as the figure, in both forms

% TO-DO:
%
% 2025_11_21 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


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

% Fill in some working data
segment_zone_definition = [1 2; 3 4]; % Starts at 1,2 and ends at 3,4

% The call, exactly as you would type it:
%   segment_zone_definition: the zone, of either kind
cellArrayOfPlotHandles = fcn_Laps_plotZoneDefinition(segment_zone_definition);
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

%% DEMO case: Show default point zone 
figNum = 10002;
titleString = sprintf('DEMO case: Show default point zone');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


zone_center = [-1 2];
num_points = 3;
zone_radius = 2;
point_zone_definition = [zone_radius num_points zone_center];

% The call, exactly as you would type it:
%   point_zone_definition: the zone, of either kind
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotZoneDefinition(point_zone_definition, FigNum=figNum);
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

%% DEMO case: Show that can set the color segment zone
figNum = 10003;
titleString = sprintf('DEMO case: Show that can set the color segment zone');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in some working data
segment_zone_definition = [1 2; 3 4]; % Starts at 1,2 and ends at 3,4

% The call, exactly as you would type it:
%   segment_zone_definition: the zone, of either kind
%   LineSpec: the line style and color, as for plot
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotZoneDefinition(segment_zone_definition, LineSpec='r', FigNum=figNum);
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

%% DEMO case: Show that can set the color point zone
figNum = 10004;
titleString = sprintf('DEMO case: Show that can set the color point zone');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

zone_center = [-1 2];
num_points = 3;
zone_radius = 2;
point_zone_definition = [zone_radius num_points zone_center];

% The call, exactly as you would type it:
%   point_zone_definition: the zone, of either kind
%   LineSpec: the line style and color, as for plot
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotZoneDefinition(point_zone_definition, LineSpec='r', FigNum=figNum);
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


%% DEMO case: Specify zone, style, and figure
figNum = 10005;
titleString = sprintf('DEMO case: Specify zone, style, and figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in some working data
segment_zone_definition = [1 2; 3 4]; % Starts at 1,2 and ends at 3,4

zone_center = [-1 2];
num_points = 3;
zone_radius = 2;
point_zone_definition = [zone_radius num_points zone_center];


plotStyle = 'g-';
% The call, exactly as you would type it:
%   point_zone_definition: the zone, of either kind
%   LineSpec: the line style and color, as for plot
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotZoneDefinition(point_zone_definition, LineSpec=plotStyle, FigNum=figNum);
sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Check variable values
% Are the laps starting at expected points?

cellArrayOfPlotHandles = fcn_Laps_plotZoneDefinition(segment_zone_definition, LineSpec=plotStyle, FigNum=figNum);
axis(findobj(figHandle,'Type','axes'),[-5 5 -5 5]);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: Show that can set the figure without specifying plot color
figNum = 10006;
titleString = sprintf('DEMO case: Show that can set the figure without specifying plot color');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Fill in some working data
segment_zone_definition = [1 2; 3 4]; % Starts at 1,2 and ends at 3,4

zone_center = [-1 2];
num_points = 3;
zone_radius = 2;
point_zone_definition = [zone_radius num_points zone_center];


% leave the plot style empty
% The call, exactly as you would type it:
%   segment_zone_definition: the zone, of either kind
%   FigNum: the figure to plot into (omit it for the current figure)
cellArrayOfPlotHandles = fcn_Laps_plotZoneDefinition(segment_zone_definition,FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Check variable values
% Are the laps starting at expected points?

cellArrayOfPlotHandles = fcn_Laps_plotZoneDefinition(point_zone_definition,FigNum=figNum);
axis(findobj(figHandle,'Type','axes'),[-5 5 -5 5]);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(cellArrayOfPlotHandles));

% Check variable sizes
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: Point zone without figure number, then segment zone with figNum of -1
figNum = 10007;
titleString = sprintf('DEMO case: Point zone without figure number, then segment zone with figNum of -1');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

zone_center = [-1 2];
num_points = 3;
zone_radius = 2;
point_zone_definition = [zone_radius num_points zone_center];
segment_zone_definition = [1 2; 3 4]; % Starts at 1,2 and ends at 3,4

% No figure number, so the plot goes into the current figure (figNum)
% The call, exactly as you would type it:
%   point_zone_definition: the zone, of either kind
cellArrayOfPlotHandles = fcn_Laps_plotZoneDefinition(point_zone_definition);
% For automatic testing only: check the results
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);

% figNum of -1 skips input checks and also plots into the current figure
cellArrayOfPlotHandles = fcn_Laps_plotZoneDefinition(segment_zone_definition, LineSpec='r', FigNum=-1);
fcn_INTERNAL_checkPlotHandles(cellArrayOfPlotHandles, 2, figNum);
axis(findobj(figHandle,'Type','axes'),[-5 5 -5 5]);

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

%% TEST case: wrong zones are errors with an ID
figNum = 20001;
titleString = sprintf('TEST case: wrong zones are errors with an ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

wrongZones = {
    [1 2];      % Neither a point zone nor a segment zone
    [-1 3 0 0]; % Radius is negative
    [1 0 0 0];  % Number of points is zero
    };
for ith_case = 1:length(wrongZones)
    errorID = '';
    try
        fcn_Laps_plotZoneDefinition(wrongZones{ith_case});
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,'Laps:checkZoneType:badZone'));
end

%% TEST case: plot style and figure number by position, the older form, give the same plot
figNum = 20002;
titleString = sprintf('TEST case: plot style and figure number by position, the older form, give the same plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);
otherFigure = figure(200021); clf(otherFigure); % Now the current figure

zoneDefinition = [5 3 1 2];
looks = {'Color','LineStyle','Marker','LineWidth','XData','YData'}; % What is compared

% The style 'p' (a star marker) guards the option names: MATLAB accepts
% shortened names, so no option may have a name that starts with a style
for plotStyle = {'g', 'r-', 'b--', 'p', []} % [] leaves the style out
    % Style and figure number: the plot goes into that figure
    clf(figHandle);
    oldHandles = fcn_Laps_plotZoneDefinition(zoneDefinition, plotStyle{1}, figNum);
    oldLook = get(oldHandles{1},looks);
    assert(isequal(figHandle,ancestor(oldHandles{1},'figure')));
    clf(figHandle);
    newHandles = fcn_Laps_plotZoneDefinition(zoneDefinition, LineSpec=plotStyle{1}, FigNum=figNum);
    assert(isequal(oldLook,get(newHandles{1},looks)));

    % Style only, then style and -1: the plot goes into the current figure
    clf(otherFigure); set(groot,'CurrentFigure',otherFigure);
    oldHandles = fcn_Laps_plotZoneDefinition(zoneDefinition, plotStyle{1});
    assert(isequal(otherFigure,ancestor(oldHandles{1},'figure')));
    assert(isequal(oldLook,get(oldHandles{1},looks)));
    clf(otherFigure); set(groot,'CurrentFigure',otherFigure);
    oldHandles = fcn_Laps_plotZoneDefinition(zoneDefinition, plotStyle{1}, -1);
    assert(isequal(otherFigure,ancestor(oldHandles{1},'figure')));
    assert(isequal(oldLook,get(oldHandles{1},looks)));

    % Style and [] as the figure, in both forms: also the current figure
    clf(otherFigure); set(groot,'CurrentFigure',otherFigure);
    oldHandles = fcn_Laps_plotZoneDefinition(zoneDefinition, plotStyle{1}, []);
    assert(isequal(otherFigure,ancestor(oldHandles{1},'figure')));
    assert(isequal(oldLook,get(oldHandles{1},looks)));
    clf(otherFigure); set(groot,'CurrentFigure',otherFigure);
    newHandles = fcn_Laps_plotZoneDefinition(zoneDefinition, LineSpec=plotStyle{1}, FigNum=[]);
    assert(isequal(otherFigure,ancestor(newHandles{1},'figure')));
    assert(isequal(oldLook,get(newHandles{1},looks)));
end
close(otherFigure);

%% TEST case: the same input given both ways is an error
figNum = 20003;
titleString = sprintf('TEST case: the same input given both ways is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

zoneDefinition = [5 3 1 2];
callsGivenTwice = {
    @() fcn_Laps_plotZoneDefinition(zoneDefinition, 'g', LineSpec='r');
    @() fcn_Laps_plotZoneDefinition(zoneDefinition, 'g', figNum, FigNum=figNum);
    @() fcn_Laps_plotZoneDefinition(zoneDefinition, 'p', figNum, FigNum=figNum);
    };
for ith_call = 1:length(callsGivenTwice)
    errorID = '';
    try
        callsGivenTwice{ith_call}();
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,'Laps:plotZoneDefinition:givenTwice'));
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
