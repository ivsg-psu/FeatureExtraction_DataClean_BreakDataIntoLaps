% script_test_fcn_Laps_breakDataIntoLaps.m
% tests fcn_Laps_breakDataIntoLaps.m
%
% IVSG template: test script v1.2 (2026-12-12)

% REVISION HISTORY:
%
% 2022_04_03 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_breakDataIntoLaps
%   % * First write of the code
% 
% 2022_04_03 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_breakDataIntoLaps
%   % * Added external call to zone calculation function
% 
% 2022_07_11 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_breakDataIntoLaps
%   % * Corrected calls to zone function to allow number of points,
%   %   % changed format to allow 3d circles
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_breakDataIntoLaps
%   % * Cleanup of Debugging area codes
%   % * Turn on fast mode for Path calls
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_breakDataIntoLaps
%   % * Standardized headers on all test scripts
% 
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_breakDataIntoLaps
%   % * Fixed comments into standard form
%   % * Added 3D test case, including data loading function
%   % * Test 20009 (3D case) now actually uses N x 3 data, checks that all
%   %   % outputs keep 3 columns, and that XY matches the 2D result and Z
%   %   % matches the input rows
%   % * fcn_INTERNAL_loadExampleXYZData uses deterministic Z values
%   % * Demo 10001 now checks the legend labels
%   % * Converted calls to Name=Value optional inputs
%   % * Speed comparison now also times input checks turned off by
%   %   % the MATLABFLAG_LAPS_FLAG_CHECK_INPUTS environment variable
%   % * Added tests 20010 (options in any order) and 20011 (option-name
%   %   % matching: partial and lower-case names are accepted, misspelled
%   %   % names error, old positional calls are rejected)
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_Laps_breakDataIntoLaps
%   % * Added tests 20012 (wrong inputs) and 20013 (3D zones), which were
%   %   % only listed under Fail conditions and never ran
%   % * Fail conditions now use data that exists
%   % * Tests 20001 to 20005 now plot into their own figure: they checked
%   %   % that a plot opened, but never asked for one
%   % * The second figure 20003 is now 20014, so every number is unique
%   % * Test script template v1.2: each case keeps its figure's handle and
%   %   % checks that figure, not gcf, which can change in hidden runs
%   % * Each DEMO case explains the inputs of its call and can be copied as it
%   %   % is; lines only the test needs are marked
%   % * Removed switched-off plotting blocks from the DEMO cases
%   % * The TEST section starts as in the template
%   % * The empty BUG section says so
%   % * The speed comparison says what it times, and how long it takes
%   % * Added tests of the older call form, optional inputs by position,
%   %   % and of the same input given both ways; test 20011 no longer
%   %   % expects that form to be rejected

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


dataSetNumber = 9;

% Load some test data 
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1); % nine sample paths, in meters
tempXYdata = sampleLaps{dataSetNumber};

start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty

% The call, exactly as you would type it:
%   tempXYdata: the path to break up, as X and Y, defined above
%   start_definition: where a lap starts: [radius num_points X Y] or [Xstart Ystart; Xend Yend]
%   EndZone: where a lap ends, written like the start zone ([] uses the start zone)
%   ExcursionZone: a zone to reach before a lap can end ([] for none)
%   FigNum: the figure to plot into (omit it for no plot)
[lap_cellArrayOfPaths, entry_traversal, exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    tempXYdata,...
    start_definition,...
    EndZone=end_definition,...
    ExcursionZone=excursion_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isequal(87,length(lap_cellArrayOfPaths{1}(:,1))));
assert(isequal(98,length(lap_cellArrayOfPaths{2}(:,1))));
assert(isequal(79,length(lap_cellArrayOfPaths{3}(:,1))));

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

% Check the legend: every entry is labeled (no default "dataN" names),
% and the input, each lap, and each zone appear exactly once
h_legend = findobj(figHandle,'Type','Legend');
assert(isscalar(h_legend));
legendStrings = h_legend.String;
assert(~any(startsWith(legendStrings,'data')));
expectedStrings = {'Input path','Lap 1','Lap 2','Lap 3','Start zone','End zone'};
for ith_string = 1:length(expectedStrings)
    assert(1==sum(strcmp(legendStrings,expectedStrings{ith_string})));
end



%% DEMO case: Using full argument list
% This returns the input and exit traversals
figNum = 10002;
titleString = sprintf('DEMO case: Using full argument list');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

dataSetNumber = 9;

% Load some test data 
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1); % nine sample paths, in meters
tempXYdata = sampleLaps{dataSetNumber};

start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty

% The call, exactly as you would type it:
%   tempXYdata: the path to break up, as X and Y, defined above
%   start_definition: where a lap starts: [radius num_points X Y] or [Xstart Ystart; Xend Yend]
%   EndZone: where a lap ends, written like the start zone ([] uses the start zone)
%   ExcursionZone: a zone to reach before a lap can end ([] for none)
%   FigNum: the figure to plot into (omit it for no plot)
[lap_cellArrayOfPaths, entry_traversal, exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    tempXYdata,...
    start_definition,...
    EndZone=end_definition,...
    ExcursionZone=excursion_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isequal(87,length(lap_cellArrayOfPaths{1}(:,1))));
assert(isequal(98,length(lap_cellArrayOfPaths{2}(:,1))));
assert(isequal(79,length(lap_cellArrayOfPaths{3}(:,1))));
assert(isequal(2,length(entry_traversal(:,1))));
assert(isequal(28,length(exit_traversal(:,1))));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: Show how a lap is missed if start zone is not big enough
figNum = 10003;
titleString = sprintf('DEMO case: Show how a lap is missed if start zone is not big enough');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


dataSetNumber = 9;

% Load some test data 
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1); % nine sample paths, in meters
tempXYdata = sampleLaps{dataSetNumber};

start_definition = [6 3 0 0]; % Radius 6, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty

% The call, exactly as you would type it:
%   tempXYdata: the path to break up, as X and Y, defined above
%   start_definition: where a lap starts: [radius num_points X Y] or [Xstart Ystart; Xend Yend]
%   EndZone: where a lap ends, written like the start zone ([] uses the start zone)
%   ExcursionZone: a zone to reach before a lap can end ([] for none)
%   FigNum: the figure to plot into (omit it for no plot)
[lap_cellArrayOfPaths, entry_traversal, exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    tempXYdata,...
    start_definition,...
    EndZone=end_definition,...
    ExcursionZone=excursion_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 2;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isequal(86,length(lap_cellArrayOfPaths{1}(:,1))));
assert(isequal(78,length(lap_cellArrayOfPaths{2}(:,1))));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: Show the use of segment definition
figNum = 10004;
titleString = sprintf('DEMO case: Show the use of segment definition');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

dataSetNumber = 9;

% Load some test data 
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1); % nine sample paths, in meters
tempXYdata = sampleLaps{dataSetNumber};


start_definition = [10 0; -10 0]; % start at [10 0], end at [-10 0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty

% The call, exactly as you would type it:
%   tempXYdata: the path to break up, as X and Y, defined above
%   start_definition: where a lap starts: [radius num_points X Y] or [Xstart Ystart; Xend Yend]
%   EndZone: where a lap ends, written like the start zone ([] uses the start zone)
%   ExcursionZone: a zone to reach before a lap can end ([] for none)
%   FigNum: the figure to plot into (omit it for no plot)
[lap_cellArrayOfPaths, entry_traversal, exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    tempXYdata,...
    start_definition,...
    EndZone=end_definition,...
    ExcursionZone=excursion_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isequal(86,length(lap_cellArrayOfPaths{1}(:,1))));
assert(isequal(97,length(lap_cellArrayOfPaths{2}(:,1))));
assert(isequal(78,length(lap_cellArrayOfPaths{3}(:,1))));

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

%% TEST case: Returns nothing since there is no portion of the path in the
% criteria
figNum = 20001;
titleString = sprintf('TEST case: Returns nothing since there is no portion of the path in the criteria');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


input_path = [-1 1; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points

[lap_cellArrayOfPaths, entry_traversal,exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    input_path,...
    start_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isempty(lap_cellArrayOfPaths));
assert(isequal(entry_traversal,input_path));
assert(isempty(exit_traversal));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Returns nothing since there is one point in criteria
figNum = 20002;
titleString = sprintf('TEST case: Returns nothing since there is one point in criteria');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

input_path = [-1 1; 0 0; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
[lap_cellArrayOfPaths, entry_traversal,exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    input_path,...
    start_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isempty(lap_cellArrayOfPaths));
assert(isequal(entry_traversal,input_path));
assert(isempty(exit_traversal));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Returns nothing since there is only two points in criteria
figNum = 20003;
titleString = sprintf('TEST case: Returns nothing since there is only two points in criteria');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);



input_path = [-1 1; 0 0; 0.1 0; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
[lap_cellArrayOfPaths, entry_traversal,exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    input_path,...
    start_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isempty(lap_cellArrayOfPaths));
assert(isequal(entry_traversal,input_path));
assert(isempty(exit_traversal));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Returns nothing since the minimum point is at the start
figNum = 20014;
titleString = sprintf('TEST case: Returns nothing since the minimum point is at the start');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% and so there is no strong minimum inside the zone
input_path = [-1 1; 0 0; 0.01 0; 0.02 0; 0.03 0; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
[lap_cellArrayOfPaths, entry_traversal,exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    input_path,...
    start_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isempty(lap_cellArrayOfPaths));
assert(isequal(entry_traversal,input_path));
assert(isempty(exit_traversal));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Returns nothing since the minimum point is at the end
figNum = 20004;
titleString = sprintf('TEST case: Returns nothing since the minimum point is at the end');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% and so there is no strong minimum inside the zone
input_path = [-1 1; -0.03 0; -0.02 0; -0.01 0; 0 0; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
[lap_cellArrayOfPaths, entry_traversal,exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    input_path,...
    start_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isempty(lap_cellArrayOfPaths));
assert(isequal(entry_traversal,input_path));
assert(isempty(exit_traversal));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Returns nothing since the path doesn't come back to start
figNum = 20005;
titleString = sprintf('TEST case: Returns nothing since the path doesn''t come back to start');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% There is no end after the start
input_path = [-1 1; -0.03 0; -0.02 0; 0 0; 0.1 0; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points

[lap_cellArrayOfPaths, entry_traversal,exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    input_path,...
    start_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isempty(lap_cellArrayOfPaths));
assert(isequal(entry_traversal,input_path));
assert(isempty(exit_traversal));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Returns nothing since the end is incomplete
figNum = 20006;
titleString = sprintf('TEST case: Returns nothing since the end is incomplete');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps;
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;

input_path = ...
    [full_steps zero_full_steps; zero_half_steps half_steps];

start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points

[lap_cellArrayOfPaths, entry_traversal,exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    input_path,...
    start_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isempty(lap_cellArrayOfPaths));
assert(isequal(entry_traversal,input_path));
assert(isempty(exit_traversal));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Show that the start and end points can overlap by their boundaries
figNum = 20007;
titleString = sprintf('TEST case: Show that the start and end points can overlap by their boundaries');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);



% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps;
% half_steps = (-1:0.1:0)';
% zero_half_steps = 0*half_steps;


input_path = ...
    [full_steps zero_full_steps];
start_definition = [0.5 3 -0.5 0]; % Located at [-0.5,0] with radius 0.5, 3 points
end_definition = [0.5 3 0.5 0]; % Located at [0.5,0] with radius 0.5, 3 points

[lap_cellArrayOfPaths, entry_traversal,exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    input_path,...
    start_definition,...
    EndZone=end_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 1;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

% Check variable values
% Are the laps starting at expected points?

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Show that the start and end points can be at the absolute ends
figNum = 20008;
titleString = sprintf('TEST case: Show that the start and end points can be at the absolute ends');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps;
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;


input_path = ...
    [full_steps zero_full_steps];

start_definition = [0.5 3 -1 0]; % Located at [-1,0] with radius 0.5, 3 points
end_definition = [0.5 3 1 0]; % Located at [1,0] with radius 0.5, 3 points

[lap_cellArrayOfPaths, entry_traversal,exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    input_path,...
    start_definition,...
    EndZone=end_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 1;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

% Check variable values

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Check the 3D case
figNum = 20009;
titleString = sprintf('TEST case:  Check the 3D case');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Create some data to plot
dataSetNumber = 9;
tempXYZdata = fcn_INTERNAL_loadExampleXYZData(dataSetNumber);
assert(3==size(tempXYZdata,2));

start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty

[lap_cellArrayOfPaths, entry_traversal,exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    tempXYZdata,...
    start_definition,...
    EndZone=end_definition,...
    ExcursionZone=excursion_definition,...
    FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

% Every output keeps all 3 columns of the input
for ith_lap = 1:Nlaps
    assert(3==size(lap_cellArrayOfPaths{ith_lap},2));
end
if ~isempty(entry_traversal)
    assert(3==size(entry_traversal,2));
end
if ~isempty(exit_traversal)
    assert(3==size(exit_traversal,2));
end

% Check variable values
% Laps are found from XY only, so the XY columns must match the 2D result
% exactly, and each Z column must be the input's Z for those same rows
[lap2D_cellArrayOfPaths, entry2D, exit2D] = fcn_Laps_breakDataIntoLaps(...
    tempXYZdata(:,1:2),...
    start_definition,...
    EndZone=end_definition,...
    ExcursionZone=excursion_definition,...
    FigNum=-1);
assert(isequal(Nlaps,length(lap2D_cellArrayOfPaths)));
for ith_lap = 1:Nlaps
    assert(isequal(lap_cellArrayOfPaths{ith_lap}(:,1:2), lap2D_cellArrayOfPaths{ith_lap}));
    % Z values are unique, so they identify which input rows the lap holds.
    % Those rows must be contiguous, and their XY must match the lap's XY.
    [isInInput, rowsInInput] = ismember(lap_cellArrayOfPaths{ith_lap}(:,3), tempXYZdata(:,3));
    assert(all(isInInput));
    assert(all(1==diff(rowsInInput)));
    assert(isequal(lap_cellArrayOfPaths{ith_lap}(:,1:2), tempXYZdata(rowsInInput,1:2)));
end
assert(isequal(size(entry_traversal,1), size(entry2D,1)));
assert(isequal(size(exit_traversal,1), size(exit2D,1)));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));




%% TEST case: Name=Value options can be given in any order
figNum = 20010;
titleString = sprintf('TEST case: Name=Value options can be given in any order');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

dataSetNumber = 9;
tempXYdata = fcn_INTERNAL_loadExampleXYData(dataSetNumber);
start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]

[lapsInOneOrder, entryInOneOrder, exitInOneOrder] = fcn_Laps_breakDataIntoLaps(...
    tempXYdata,...
    start_definition,...
    EndZone=end_definition,...
    FigNum=-1);
[lapsInOtherOrder, entryInOtherOrder, exitInOtherOrder] = fcn_Laps_breakDataIntoLaps(...
    tempXYdata,...
    start_definition,...
    FigNum=-1,...
    EndZone=end_definition);

% Same results either way
assert(isequal(lapsInOneOrder, lapsInOtherOrder));
assert(isequal(entryInOneOrder, entryInOtherOrder));
assert(isequal(exitInOneOrder, exitInOtherOrder));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: How option names are matched
figNum = 20011;
titleString = sprintf('TEST case: How option names are matched');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

dataSetNumber = 9;
tempXYdata = fcn_INTERNAL_loadExampleXYData(dataSetNumber);
start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]

% Reference result using the full option name
lapsWithFullName = fcn_Laps_breakDataIntoLaps(tempXYdata, start_definition, EndZone=end_definition, FigNum=-1);

% NOTE: MATLAB arguments blocks match option names case-insensitively and
% accept unambiguous partial names, and this cannot be turned off. So
% EndZon= and endzone= are both read as EndZone=. Use full, correctly cased
% names by convention. These checks document that behavior.
lapsWithPartialName = fcn_Laps_breakDataIntoLaps(tempXYdata, start_definition, EndZon=end_definition, FigNum=-1);
assert(isequal(lapsWithFullName, lapsWithPartialName));
lapsWithLowerCaseName = fcn_Laps_breakDataIntoLaps(tempXYdata, start_definition, endzone=end_definition, FigNum=-1);
assert(isequal(lapsWithFullName, lapsWithLowerCaseName));

% A misspelled name that is not the start of any option name is an error,
% even in fast mode
errorID = '';
try
    fcn_Laps_breakDataIntoLaps(tempXYdata, start_definition, EndZoen=end_definition, FigNum=-1);
catch ME
    errorID = ME.identifier;
end
assert(strcmp(errorID,'Laps:breakDataIntoLaps:unknownOption'));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: wrong inputs give an error
figNum = 20012;
titleString = sprintf('TEST case: wrong inputs give an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

tempXYdata = fcn_INTERNAL_loadExampleXYData(9);
goodZone = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
wrongZones = {
    [1 2];      % Not a point zone and not a segment zone
    [-1 2 3 4]; % Radius is negative
    [0 2 3 4];  % Radius is zero
    [1 0 3 4];  % Number of points is zero
    };

for ith_zone = 1:length(wrongZones)
    % As the start zone
    errorMessage = '';
    try
        fcn_Laps_breakDataIntoLaps(tempXYdata, wrongZones{ith_zone});
    catch ME
        errorMessage = ME.message;
    end
    assert(contains(errorMessage,'start_definition input must be a zone type'));

    % As the end zone
    errorMessage = '';
    try
        fcn_Laps_breakDataIntoLaps(tempXYdata, goodZone, EndZone=wrongZones{ith_zone});
    catch ME
        errorMessage = ME.message;
    end
    assert(contains(errorMessage,'end_definition input must be a zone type'));

    % As the excursion zone
    errorMessage = '';
    try
        fcn_Laps_breakDataIntoLaps(tempXYdata, goodZone, ExcursionZone=wrongZones{ith_zone});
    catch ME
        errorMessage = ME.message;
    end
    assert(contains(errorMessage,'excursion_definition input must be a zone type'));
end

%% TEST case: 3D zones give the same laps as 2D zones (warnings are expected)
figNum = 20013;
titleString = sprintf('TEST case: 3D zones give the same laps as 2D zones (warnings are expected)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

tempXYdata = fcn_INTERNAL_loadExampleXYData(9);

% Start as a segment zone, end as a point zone, both with an added Z value
expectedLaps = fcn_Laps_breakDataIntoLaps(...
    tempXYdata, [10 0; -10 0], EndZone=[30 3 0 -60]);
lastwarn('');
actualLaps = fcn_Laps_breakDataIntoLaps(...
    tempXYdata, [10 0 5; -10 0 5], EndZone=[30 3 0 -60 5]);
assert(contains(lastwarn,'flattened into 2D'));
assert(isequal(3,length(actualLaps)));
assert(isequal(expectedLaps,actualLaps));

% Start and excursion as point zones, both with an added Z value
expectedLaps = fcn_Laps_breakDataIntoLaps(...
    tempXYdata, [10 3 0 0], ExcursionZone=[30 3 0 -60]);
lastwarn('');
actualLaps = fcn_Laps_breakDataIntoLaps(...
    tempXYdata, [10 3 0 0 5], ExcursionZone=[30 3 0 -60 5]);
assert(contains(lastwarn,'flattened into 2D'));
assert(~isempty(actualLaps));
assert(isequal(expectedLaps,actualLaps));


%% TEST case: wrong paths are errors with their own ID
figNum = 20015;
titleString = sprintf('TEST case: wrong paths are errors with their own ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

wrongPaths = {
    [0 0];        % Only one point
    [0 0; NaN 1]; % A NaN
    ones(5,4);    % Four columns
    'abc';        % Not numbers
    };
for ith_case = 1:length(wrongPaths)
    errorID = '';
    try
        fcn_Laps_breakDataIntoLaps(wrongPaths{ith_case}, [1 3 0 0]);
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,'Laps:breakDataIntoLaps:badPath'));
end

%% TEST case: optional inputs by position, the older form, give the same results
figNum = 20016;
titleString = sprintf('TEST case: optional inputs by position, the older form, give the same results');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

tempXYdata = fcn_INTERNAL_loadExampleXYData(9);
startZone     = [10 3 0 0];   % Radius 10, 3 points must pass near [0,0]
endZone       = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursionZone = [30 3 0 -60]; % The same place, used as an excursion

% One optional input: the end zone
[laps1, entry1, exit1] = fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, endZone);
[laps2, entry2, exit2] = fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, EndZone=endZone);
assert(isequal(3,length(laps1)));
assert(isequal({laps1,entry1,exit1},{laps2,entry2,exit2}));

% Two: the end zone and the excursion zone; [] leaves the end zone out
[laps1, entry1, exit1] = fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, [], excursionZone);
[laps2, entry2, exit2] = fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, ExcursionZone=excursionZone);
assert(~isempty(laps1));
assert(isequal({laps1,entry1,exit1},{laps2,entry2,exit2}));

% Three: fast mode, which opens no figure
[laps3, entry3, exit3] = fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, [], excursionZone, -1);
assert(isequal({laps1,entry1,exit1},{laps3,entry3,exit3}));
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

% Three: a figure number, which plots into that figure
laps4 = fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, [], excursionZone, figNum);
assert(isequal(laps1,laps4));
figHandle = findall(groot,'Type','figure','Number',figNum);
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: the same input given both ways is an error
figNum = 20017;
titleString = sprintf('TEST case: the same input given both ways is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

tempXYdata = fcn_INTERNAL_loadExampleXYData(9);
startZone = [10 3 0 0];
endZone   = [30 3 0 -60];
callsGivenTwice = {
    @() fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, endZone, EndZone=endZone);
    @() fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, [], endZone, ExcursionZone=endZone);
    @() fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, [], [], -1, FigNum=-1);
    };
for ith_call = 1:length(callsGivenTwice)
    errorID = '';
    try
        callsGivenTwice{ith_call}();
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,'Laps:breakDataIntoLaps:givenTwice'));
end

% An input left out with [] may be given by name, and forms can be mixed
laps1 = fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, [], EndZone=endZone);
laps2 = fcn_Laps_breakDataIntoLaps(tempXYdata, startZone, endZone, FigNum=-1);
assert(isequal(3,length(laps1)));
assert(isequal(laps1,laps2));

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
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

dataSetNumber = 9;

% Load some test data 
tempXYdata = fcn_INTERNAL_loadExampleXYData(dataSetNumber);

start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty

[lap_cellArrayOfPaths, entry_traversal, exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    tempXYdata,...
    start_definition,...
    EndZone=end_definition,...
    ExcursionZone=excursion_definition,...
    FigNum=[]);

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isequal(87,length(lap_cellArrayOfPaths{1}(:,1))));
assert(isequal(98,length(lap_cellArrayOfPaths{2}(:,1))));
assert(isequal(79,length(lap_cellArrayOfPaths{3}(:,1))));


% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

dataSetNumber = 9;

% Load some test data 
tempXYdata = fcn_INTERNAL_loadExampleXYData(dataSetNumber);

start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty

[lap_cellArrayOfPaths, entry_traversal, exit_traversal] = fcn_Laps_breakDataIntoLaps(...
    tempXYdata,...
    start_definition,...
    EndZone=end_definition,...
    ExcursionZone=excursion_definition,...
    FigNum=-1);

% Check variable types
assert(iscell(lap_cellArrayOfPaths));
assert(isnumeric(entry_traversal));
assert(isnumeric(exit_traversal));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(lap_cellArrayOfPaths))); 

assert(isequal(87,length(lap_cellArrayOfPaths{1}(:,1))));
assert(isequal(98,length(lap_cellArrayOfPaths{2}(:,1))));
assert(isequal(79,length(lap_cellArrayOfPaths{3}(:,1))));


% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of normal mode, checks off by environment variable, and fast mode
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

dataSetNumber = 9;

% Load some test data 
tempXYdata = fcn_INTERNAL_loadExampleXYData(dataSetNumber);

start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty


Niterations = 50;

fprintf(1,'Timing %.0f calls in each of three modes (less than 1 s)...\n', Niterations);

% Normal mode
tic;
for ith_test = 1:Niterations
    % Call the function
    [lap_cellArrayOfPaths, entry_traversal, exit_traversal] = fcn_Laps_breakDataIntoLaps(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=[]);

end
slow_method = toc;

% Fast mode, FigNum=-1
tic;
for ith_test = 1:Niterations
    % Call the function
    [lap_cellArrayOfPaths, entry_traversal, exit_traversal] = fcn_Laps_breakDataIntoLaps(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=-1);

end
fast_method = toc;

% Do calculation with input checks turned off by environment variable.
% The code reads these variables only when both are set. Save the user's
% settings and restore them afterward, even if a call errors.
old_check_inputs = getenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS");
old_do_debug     = getenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG");
setenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS","0");
setenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG","0");
try
    tic;
    for ith_test = 1:Niterations
        % Call the function
        [lap_cellArrayOfPaths, entry_traversal, exit_traversal] = fcn_Laps_breakDataIntoLaps(...
            tempXYdata,...
            start_definition,...
            EndZone=end_definition,...
            ExcursionZone=excursion_definition,...
            FigNum=[]);

    end
    env_method = toc;
catch ME
    setenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS",old_check_inputs);
    setenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG",old_do_debug);
    rethrow(ME);
end
setenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS",old_check_inputs);
setenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG",old_do_debug);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Plot results as bar chart
figure(373737);
clf;
hold on;

barLabels = {'Normal mode','Checks off (environment variable)','Fast mode (FigNum=-1)'};
X = categorical(barLabels);
X = reordercats(X,barLabels); % Forces bars to appear in this exact order, not alphabetized
Y = [slow_method env_method fast_method]*1000/Niterations;
bar(X,Y)
ylabel('Execution time (Milliseconds)')
fprintf(1,'Average time per call (ms): normal %.3f, checks off by environment variable %.3f, fast mode %.3f\n',Y(1),Y(2),Y(3));


% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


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
% These run as tests 20012 and 20013 above
if 1==0
    tempXYdata = fcn_INTERNAL_loadExampleXYData(9);

    %% Fails because start_definition is not correct type
    start_definition = [1 2];
    [lap_cellArrayOfPaths, input_and_exit_traversals] = fcn_Laps_breakDataIntoLaps(...
        tempXYdata,...
        start_definition); %#ok<*ASGLU>
    
    %% Fails because start_definition is not correct type
    % Radius input is negative
    start_definition = [-1 2 3 4];
    [lap_cellArrayOfPaths, input_and_exit_traversals] = fcn_Laps_breakDataIntoLaps(...
        tempXYdata,...
        start_definition); 

    %% Fails because start_definition is not correct type
    % Radius input is negative
    start_definition = [0 2 3 4];
    [lap_cellArrayOfPaths, input_and_exit_traversals] = fcn_Laps_breakDataIntoLaps(...
        tempXYdata,...
        start_definition); 
    
    %% Fails because start_definition is not correct type
    % Num_inputs input is not positive
    start_definition = [1 0 3 4];
    [lap_cellArrayOfPaths, input_and_exit_traversals] = fcn_Laps_breakDataIntoLaps(...
        tempXYdata,...
        start_definition); 
    
    %% Warning because start_definition is 3D not 2D
    % Start_zone definition is a 3D point [radius num_points X Y Z]
    start_definition = [1 2 3 4 5];
    [lap_cellArrayOfPaths, input_and_exit_traversals] = fcn_Laps_breakDataIntoLaps(...
        tempXYdata,...
        start_definition); 
    
    %% Warning because start_definition is 3D not 2D
    % Start_zone definition is a 3D point [X Y Z; X Y Z]
    start_definition = [1 2 3; 4 5 6];
    [lap_cellArrayOfPaths, input_and_exit_traversals] = fcn_Laps_breakDataIntoLaps(...
        tempXYdata,...
        start_definition); 
    
    %% Warning because end_definition is 3D not 2D
    % End_zone definition is a 3D point [radius num_points X Y Z]
    start_definition = [1 2 3 4];
    end_definition = [1 2 3 4 5];

    [lap_cellArrayOfPaths, input_and_exit_traversals] = fcn_Laps_breakDataIntoLaps(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition); 
    
    %% Warning because excursion_definition is 3D not 2D
    % Excursion_zone definition is a 3D point [radius num_points X Y Z]
    start_definition = [1 2 3 4];
    end_definition = [1 2 3 4];
    excursion_definition = [1 2 3 4 5];

    [lap_cellArrayOfPaths, input_and_exit_traversals] = fcn_Laps_breakDataIntoLaps(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition); 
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

%% fcn_INTERNAL_loadExampleXYData
function tempXYdata = fcn_INTERNAL_loadExampleXYData(dataSetNumber)
% Call the function to fill in an array of "path" type
laps_array = fcn_Laps_fillSampleLaps(FigNum=-1);

% Use the last data
tempXYdata = laps_array{dataSetNumber};

end % Ends fcn_INTERNAL_loadExampleXYData

%% fcn_INTERNAL_loadExampleXYZData
function tempXYZdata = fcn_INTERNAL_loadExampleXYZData(dataSetNumber)
% Call the function to fill in an array of "path" type
laps_array = fcn_Laps_fillSampleLaps(FigNum=-1);

% Use the last data
tempXYdata = laps_array{dataSetNumber};
Npoints = length(tempXYdata(:,1));
tempXYZdata = [tempXYdata linspace(0,10,Npoints)']; % Distinct, deterministic Z values

end % Ends fcn_INTERNAL_loadExampleXYZData