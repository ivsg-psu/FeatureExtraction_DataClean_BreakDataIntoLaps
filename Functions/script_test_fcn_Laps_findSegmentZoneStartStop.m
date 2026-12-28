% script_test_fcn_Laps_findSegmentZoneStartStop.m
% tests fcn_Laps_findSegmentZoneStartStop.m
%
% IVSG template: test script v1.2 (2026-12-12)

% REVISION HISTORY:
%
% 2022_07_12 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_findSegmentZoneStartStop
%   % * First write of the code
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_findSegmentZoneStartStop
%   % * Standardized headers on all test scripts
%
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_findSegmentZoneStartStop
%   % * Standardized header comments into current convention
%   % * Converted calls to Name=Value optional inputs
%   % * Speed comparison now also times input checks turned off by
%   %   % the MATLABFLAG_LAPS_FLAG_CHECK_INPUTS environment variable
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_Laps_findSegmentZoneStartStop
%   % * Added tests 20001 (wrong segments) and 20002 (3D segment), whose
%   %   % cases were only listed under Fail conditions and never ran
%   % * Test script template v1.2: each case keeps its figure's handle and
%   %   % checks that figure, not gcf, which can change in hidden runs
%   % * Added test 20003 (debug mode)
%   % * Each DEMO case explains the inputs of its call and can be copied as it
%   %   % is; lines only the test needs are marked
%   % * The TEST section starts as in the template
%   % * The empty BUG section says so
%   % * The FAST section no longer says there is no fast mode
%   % * The speed comparison says what it times, and how long it takes
%   % * Added tests of the older call form, optional inputs by position,
%   %   % and of the same input given both ways

% TO-DO:
%
% 2025_11_21 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_findSegmentZoneStartStop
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


% Create some data to plot
full_steps = (-1:0.1:1)';
% zero_full_steps = 0*full_steps; 
ones_full_steps = ones(length(full_steps(:,1)),1);
% half_steps = (-1:0.1:0)';
% zero_half_steps = 0*half_steps;
% ones_half_steps = ones(length(half_steps(:,1)),1); 

% Create the query path
query_path = ...
    [full_steps 0.4*ones_full_steps];

segment_definition = [0 0; 0 1]; % Starts at [0,0], ends at [0 1]
% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   segment_definition: the line to cross: [Xstart Ystart; Xend Yend]
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(...
        query_path,...
        segment_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,10));
assert(isequal(zone_end_indices,11));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));



%% DEMO case: Returns nothing since there is no portion of the path in the criteria even though the path goes right over the criteria
figNum = 10002;
titleString = sprintf('DEMO case: Returns nothing since there is no portion of the path in the criteria even though the path goes right over the criteria');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps; 
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1); 

% Create the query path
query_path = ...
    [full_steps 0.4*ones_full_steps];

segment_definition = [0 0; 1 0]; % Starts at [0,0], ends at [1 0]
% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   segment_definition: the line to cross: [Xstart Ystart; Xend Yend]
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(...
        query_path,...
        segment_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isempty(zone_start_indices));
assert(isempty(zone_end_indices));

% Check variable sizes
% (no sizes because is empty)

% Check variable values
% (no values because is empty)

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: Returns one hit, right on start of path
figNum = 10003;
titleString = sprintf('DEMO case: Returns one hit, right on start of path');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create some data to plot
full_steps = (-1:0.1:1)';
% zero_full_steps = 0*full_steps; 
ones_full_steps = ones(length(full_steps(:,1)),1);
% half_steps = (-1:0.1:0)';
% zero_half_steps = 0*half_steps;
% ones_half_steps = ones(length(half_steps(:,1)),1); 

% Create the query path
query_path = ...
    [full_steps 0.4*ones_full_steps];

segment_definition = [-1 0; -1 1]; % Starts at [-1,0], ends at [-1 1]
% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   segment_definition: the line to cross: [Xstart Ystart; Xend Yend]
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(...
        query_path,...
        segment_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,1));
assert(isequal(zone_end_indices,2));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: Returns no hit, crossed wrong way
figNum = 10004;
titleString = sprintf('DEMO case: Returns no hit, crossed wrong way');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create some data to plot
full_steps = (-1:0.1:1)';
% zero_full_steps = 0*full_steps; 
ones_full_steps = ones(length(full_steps(:,1)),1);
% half_steps = (-1:0.1:0)';
% zero_half_steps = 0*half_steps;
% ones_half_steps = ones(length(half_steps(:,1)),1); 

% Create the query path
query_path = ...
    [flipud(full_steps) 0.4*ones_full_steps];

segment_definition = [0 0; 0 1]; % Starts at [0,0], ends at [0 1]
% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   segment_definition: the line to cross: [Xstart Ystart; Xend Yend]
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(...
        query_path,...
        segment_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isempty(zone_start_indices));
assert(isempty(zone_end_indices));

% Check variable sizes
% (no sizes because is empty)

% Check variable values
% (no values because is empty)

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: Returns no hit, also crossed wrong way
figNum = 10005;
titleString = sprintf('DEMO case: Returns no hit, also crossed wrong way');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create some data to plot
full_steps = (-1:0.1:1)';
% zero_full_steps = 0*full_steps; 
ones_full_steps = ones(length(full_steps(:,1)),1);
% half_steps = (-1:0.1:0)';
% zero_half_steps = 0*half_steps;
% ones_half_steps = ones(length(half_steps(:,1)),1); 

% Create the query path
query_path = ...
    [full_steps 0.4*ones_full_steps];

segment_definition = [0 1; 0 0]; % Starts at [0,1], ends at [0 0]
% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   segment_definition: the line to cross: [Xstart Ystart; Xend Yend]
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(...
        query_path,...
        segment_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isempty(zone_start_indices));
assert(isempty(zone_end_indices));

% Check variable sizes
% (no sizes because is empty)

% Check variable values
% (no values because is empty)

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: Returns two hits, even though crossed three times since only 2 crossings in correct direction
% One crossing is in the wrong direction!
figNum = 10006;
titleString = sprintf('DEMO case: Returns two hits, even though crossed three times since only 2 crossings in correct direction');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create some data to plot
full_steps = (-1:0.1:1)';
% zero_full_steps = 0*full_steps; 
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
% zero_half_steps = 0*half_steps;
% ones_half_steps = ones(length(half_steps(:,1)),1); 

% Create the query path
query_path = ...
    [full_steps 0.4*ones_full_steps; 
    flipud(full_steps) 0.6*ones_full_steps;
    full_steps 0.8*ones_full_steps];

segment_definition = [0 0; 0 1]; % Starts at [0,0], ends at [0 1]
% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   segment_definition: the line to cross: [Xstart Ystart; Xend Yend]
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(...
        query_path,...
        segment_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,[10; 52]));
assert(isequal(zone_end_indices,[11; 53]));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: Multiple crossings
figNum = 10007;
titleString = sprintf('DEMO case: Multiple crossings');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create the query path
query_path = ...
    [-1 2; 1 2; -1 1; 0 1; -1 0; 0 0; 1 0; 0 -1; 1 -1; -1 -2; 0 -2];

segment_definition = [0 -2; 0 2]; % Starts at [0,0], ends at [0 1]
% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   segment_definition: the line to cross: [Xstart Ystart; Xend Yend]
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(...
        query_path,...
        segment_definition,...
        FigNum=figNum);
sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,[1; 3; 5; 8; 10]));
assert(isequal(zone_end_indices,[2; 4; 6; 9; 11]));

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

%% TEST case: wrong segments give an error
figNum = 20001;
titleString = sprintf('TEST case: wrong segments give an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

query_path = [(-1:0.1:1)' 0.4*ones(21,1)];
wrongSegments = {
    [0; 1];           % Each point has 1 column
    [0 0 0 0; 0 1 0 0]; % Each point has 4 columns
    [0 0];            % Only one point
    [0 0; 0 1; 0 2];  % Three points
    };

% The input checks must be on for this test. Save the user's settings and
% restore them afterward.
old_check_inputs = getenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS");
old_do_debug     = getenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG");
setenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS","1");
setenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG","0");
flags_didError = false(length(wrongSegments),1);
for ith_case = 1:length(wrongSegments)
    try
        fcn_Laps_findSegmentZoneStartStop(query_path, wrongSegments{ith_case});
    catch
        flags_didError(ith_case) = true;
    end
end
setenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS",old_check_inputs);
setenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG",old_do_debug);
assert(all(flags_didError));

%% TEST case: a 3D segment is flattened to 2D (a warning is expected)
figNum = 20002;
titleString = sprintf('TEST case: a 3D segment is flattened to 2D (a warning is expected)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

query_path = [(-1:0.1:1)' 0.4*ones(21,1)];
lastwarn('');
[zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(query_path, [0 0 5; 0 1 5]);
assert(contains(lastwarn,'flattened into 2D'));
assert(isequal(zone_start_indices,10));
assert(isequal(zone_end_indices,11));

%% TEST case: debug mode prints a table of the crossings, and gives the same result
figNum = 20003;
titleString = sprintf('TEST case: debug mode prints a table of the crossings, and gives the same result');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

query_path = [(-1:0.1:1)' 0.4*ones(21,1)];
segment_definition = [0 0; 0 1]; % Starts at [0,0], ends at [0 1]
expectedRows = fcn_Laps_findSegmentZoneStartStop(query_path, segment_definition);

% Turn debug mode on. Save the user's settings and restore them afterward,
% even if the call errors.
old_check_inputs = getenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS");
old_do_debug     = getenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG");
setenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS","1");
setenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG","1");
try
    printedText = evalc('debugRows = fcn_Laps_findSegmentZoneStartStop(query_path, segment_definition);');
catch ME
    setenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS",old_check_inputs);
    setenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG",old_do_debug);
    rethrow(ME);
end
setenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS",old_check_inputs);
setenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG",old_do_debug);

assert(isequal(expectedRows,debugRows));
assert(contains(printedText,'Intersection #'));
assert(contains(printedText,'Path segment hit'));

%% TEST case: the figure number by position, the older form, gives the same results
figNum = 20004;
titleString = sprintf('TEST case: the figure number by position, the older form, gives the same results');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

straightPath = [(-1:0.1:1)' zeros(21,1)]; % Points 0.1 apart along the X axis
segmentZone  = [0.05 -1; 0.05 1];         % Crossed between points 11 and 12

[expectedStart, expectedEnd] = fcn_Laps_findSegmentZoneStartStop(straightPath, segmentZone, FigNum=-1);
assert(isequal([11 12],[expectedStart expectedEnd]));

% Fast mode, which opens no figure
[actualStart, actualEnd] = fcn_Laps_findSegmentZoneStartStop(straightPath, segmentZone, -1);
assert(isequal([expectedStart expectedEnd],[actualStart actualEnd]));
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

% A figure number, which plots into that figure
[actualStart, actualEnd] = fcn_Laps_findSegmentZoneStartStop(straightPath, segmentZone, figNum);
assert(isequal([expectedStart expectedEnd],[actualStart actualEnd]));
figHandle = findall(groot,'Type','figure','Number',figNum);
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: the figure number given both ways is an error
figNum = 20005;
titleString = sprintf('TEST case: the figure number given both ways is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

errorID = '';
try
    fcn_Laps_findSegmentZoneStartStop([0 0; 1 0], [0.5 -1; 0.5 1], -1, FigNum=-1);
catch ME
    errorID = ME.identifier;
end
assert(strcmp(errorID,'Laps:findSegmentZoneStartStop:givenTwice'));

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

% Create the query path
query_path = ...
    [-1 2; 1 2; -1 1; 0 1; -1 0; 0 0; 1 0; 0 -1; 1 -1; -1 -2; 0 -2];

segment_definition = [0 -2; 0 2]; % Starts at [0,0], ends at [0 1]
[zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(...
        query_path,...
        segment_definition,...
        FigNum=[]);

% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,[1; 3; 5; 8; 10]));
assert(isequal(zone_end_indices,[2; 4; 6; 9; 11]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Create the query path
query_path = ...
    [-1 2; 1 2; -1 1; 0 1; -1 0; 0 0; 1 0; 0 -1; 1 -1; -1 -2; 0 -2];

segment_definition = [0 -2; 0 2]; % Starts at [0,0], ends at [0 1]
[zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(...
        query_path,...
        segment_definition,...
        FigNum=-1);

% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,[1; 3; 5; 8; 10]));
assert(isequal(zone_end_indices,[2; 4; 6; 9; 11]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of normal mode, checks off by environment variable, and fast mode
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Create the query path
query_path = ...
    [-1 2; 1 2; -1 1; 0 1; -1 0; 0 0; 1 0; 0 -1; 1 -1; -1 -2; 0 -2];

segment_definition = [0 -2; 0 2]; % Starts at [0,0], ends at [0 1]

Niterations = 50;

fprintf(1,'Timing %.0f calls in each of three modes (less than 1 s)...\n', Niterations);

% Normal mode
tic;
for ith_test = 1:Niterations
    % Call the function
    [zone_start_indices, zone_end_indices] = ...
        fcn_Laps_findSegmentZoneStartStop(...
            query_path,...
            segment_definition,...
            FigNum=[]);

end
slow_method = toc;

% Fast mode, FigNum=-1
tic;
for ith_test = 1:Niterations
    % Call the function
    [zone_start_indices, zone_end_indices] = ...
        fcn_Laps_findSegmentZoneStartStop(...
            query_path,...
            segment_definition,...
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
        [zone_start_indices, zone_end_indices] = ...
            fcn_Laps_findSegmentZoneStartStop(...
                query_path,...
                segment_definition,...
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
if 1==0
    
    %% Fails because segment_definition is not correct type
    segment_definition = [0; 1]; % Starts at ?, ends at ?
    [~, ~] = ...
        fcn_Laps_findSegmentZoneStartStop(...
            query_path,...
            segment_definition,...
            FigNum=[]);
    
    %% Warns because segment_definition is 3D
    segment_definition = [0 0 0; 1 0 0]; % Starts at [0 0 0], ends at [1 0 0]
    [~, ~] = ...
        fcn_Laps_findSegmentZoneStartStop(...
            query_path,...
            segment_definition,...
            FigNum=[]);
   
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

