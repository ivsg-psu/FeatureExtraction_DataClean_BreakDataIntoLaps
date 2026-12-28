% script_test_fcn_Laps_findPointZoneStartStopAndMinimum.m
% tests fcn_Laps_findPointZoneStartStopAndMinimum.m
%
% IVSG template: test script v1.2 (2026-12-12)

% REVISION HISTORY:
%
% 2022_04_08 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_findPointZoneStartStopAndMinimum
%   % * First write of the code
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_findPointZoneStartStopAndMinimum
%   % * Standardized headers on all test scripts
%
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_findPointZoneStartStopAndMinimum
%   % * Standardized header comments into current convention
%   % * Converted calls to Name=Value optional inputs
%   % * Speed comparison now also times input checks turned off by
%   %   % the MATLABFLAG_LAPS_FLAG_CHECK_INPUTS environment variable
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_Laps_findPointZoneStartStopAndMinimum
%   % * Added test 20001 (wrong inputs), whose cases were only listed under
%   %   % Fail conditions and never ran
%   % * Test script template v1.2: each case keeps its figure's handle and
%   %   % checks that figure, not gcf, which can change in hidden runs
%   % * Each DEMO case explains the inputs of its call and can be copied as it
%   %   % is; lines only the test needs are marked
%   % * The TEST section starts as in the template
%   % * The empty BUG section says so
%   % * The speed comparison says what it times, and how long it takes
%   % * Added tests of the older call form, optional inputs by position,
%   %   % and of the same input given both ways

% TO-DO:
%
% 2025_11_21 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_findPointZoneStartStopAndMinimum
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

%% DEMO case: Returns the last three points
figNum = 10001;
titleString = sprintf('DEMO case: Returns the last three points');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps; %#ok<*NASGU>
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1); %#ok<*PREALL>

query_path = ...
    [half_steps zero_half_steps];

zone_center = [-0.02 0]; % Located at [0.02,0]
zone_radius = 0.2;

% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   zone_center: the center of the zone, [X Y]
%   zone_radius: the radius of the zone, in the unit of the path
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices, zone_min_indices] = ...
    fcn_Laps_findPointZoneStartStopAndMinimum(...
        query_path,...
        zone_center,...
        zone_radius,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));
assert(isnumeric(zone_min_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));
assert(isequal(size(zone_min_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
    % Min comes before end
    assert(zone_min_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
    % Min comes after start
    assert(zone_min_indices(ith_lap,1)>=zone_start_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,9));
assert(isequal(zone_end_indices,11));
assert(isequal(zone_min_indices,11));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: Returns nothing since there is no portion of the path in the
% criteria, even though the path goes right over the criteria
figNum = 10002;
titleString = sprintf('DEMO case: Returns nothing since there is no portion of the path in the');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps; %#ok<*NASGU>
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1); %#ok<*PREALL>

query_path = ...
    [full_steps 0.4*ones_full_steps];

zone_center = [0 0]; % Located at [0,0]
zone_radius = 0.2;   % Radius is 0.2
% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   zone_center: the center of the zone, [X Y]
%   zone_radius: the radius of the zone, in the unit of the path
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices, zone_min_indices] = ...
    fcn_Laps_findPointZoneStartStopAndMinimum(...
        query_path,...
        zone_center,...
        zone_radius,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));
assert(isnumeric(zone_min_indices));

% Check variable sizes
assert(isempty(zone_start_indices));
assert(isempty(zone_end_indices));
assert(isempty(zone_min_indices));

% Check variable values
% (all are empty)

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));



%% DEMO case: returns nothing since there is one portion of the path in the criteria
figNum = 10003;
titleString = sprintf('DEMO case: returns nothing since there is one portion of the path in the criteria');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps; %#ok<*NASGU>
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1); %#ok<*PREALL>

query_path = ...
    [full_steps 0.2*ones_full_steps];

zone_center = [0 0]; % Located at [0,0]
zone_radius = 0.2;   % Radius is 0.2
% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   zone_center: the center of the zone, [X Y]
%   zone_radius: the radius of the zone, in the unit of the path
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices, zone_min_indices] = ...
    fcn_Laps_findPointZoneStartStopAndMinimum(...
        query_path,...
        zone_center,...
        zone_radius,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));
assert(isnumeric(zone_min_indices));

% Check variable sizes
assert(isempty(zone_start_indices));
assert(isempty(zone_end_indices));
assert(isempty(zone_min_indices));

% Check variable values
% (all are empty)

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: returns nothing since there are only two points only within boundary, the default requires 3
figNum = 10004;
titleString = sprintf('DEMO case: returns nothing since there are only two points only within boundary, the default requires 3');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps; %#ok<*NASGU>
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1); %#ok<*PREALL>


query_path = ...
    [full_steps 0.2*ones_full_steps];

zone_center = [0.05 0]; % Located at [0.05,0]
zone_radius = 0.23;

% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   zone_center: the center of the zone, [X Y]
%   zone_radius: the radius of the zone, in the unit of the path
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices, zone_min_indices] = ...
    fcn_Laps_findPointZoneStartStopAndMinimum(...
        query_path,...
        zone_center,...
        zone_radius,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));
assert(isnumeric(zone_min_indices));

% Check variable sizes
assert(isempty(zone_start_indices));
assert(isempty(zone_end_indices));
assert(isempty(zone_min_indices));

% Check variable values
% (all are empty)

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));



%% DEMO case: Returns nothing since there is only two points the path in the criteria. The third point is not strictly within the radius
figNum = 10008;
titleString = sprintf('DEMO case: Returns nothing since there is only two points the path in the criteria. The third point is not strictly within the radius');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps; %#ok<*NASGU>
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1); %#ok<*PREALL>

query_path = ...
    [half_steps zero_half_steps];

zone_center = [0 0]; % Located at [0,0]
zone_radius = 0.2;

% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   zone_center: the center of the zone, [X Y]
%   zone_radius: the radius of the zone, in the unit of the path
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices, zone_min_indices] = ...
    fcn_Laps_findPointZoneStartStopAndMinimum(...
        query_path,...
        zone_center,...
        zone_radius,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));
assert(isnumeric(zone_min_indices));

% Check variable sizes
assert(isempty(zone_start_indices));
assert(isempty(zone_end_indices));
assert(isempty(zone_min_indices));

% Check variable values
% (all are empty)

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));



%% DEMO case: Show effect of minimum_number_of_indices_in_zone

% Show that the previous one that failed now works if lower number to 2
% points in the zone
figNum = 10005;
titleString = sprintf('DEMO case: Show effect of minimum_number_of_indices_in_zone');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps; %#ok<*NASGU>
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1); %#ok<*PREALL>

query_path = ...
    [full_steps 0.2*ones_full_steps];


zone_center = [0.05 0]; % Located at [0.05,0]
zone_radius = 0.23;

zone_num_points = 2;

% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   zone_center: the center of the zone, [X Y]
%   zone_radius: the radius of the zone, in the unit of the path
%   MinPointsInZone: how many points in a row must be inside the zone (3 if omitted)
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices, zone_min_indices] = ...
    fcn_Laps_findPointZoneStartStopAndMinimum(...
        query_path,...
        zone_center,...
        zone_radius,...
        MinPointsInZone=zone_num_points,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));
assert(isnumeric(zone_min_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));
assert(isequal(size(zone_min_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
    % Min comes before end
    assert(zone_min_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
    % Min comes after start
    assert(zone_min_indices(ith_lap,1)>=zone_start_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,11));
assert(isequal(zone_end_indices,12));
assert(isequal(zone_min_indices,12));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: the previous one that worked now fails if raise number to 4 points in the zone
figNum = 10006;
titleString = sprintf('DEMO case: the previous one that worked now fails if raise number to 4 points in the zone');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps; %#ok<*NASGU>
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1); %#ok<*PREALL>


query_path = ...
    [half_steps zero_half_steps];

zone_center = [-0.02 0]; % Located at [0.02,0]
zone_radius = 0.2;
zone_num_points = 4;


% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   zone_center: the center of the zone, [X Y]
%   zone_radius: the radius of the zone, in the unit of the path
%   MinPointsInZone: how many points in a row must be inside the zone (3 if omitted)
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices, zone_min_indices] = ...
    fcn_Laps_findPointZoneStartStopAndMinimum(...
        query_path,...
        zone_center,...
        zone_radius,...
        MinPointsInZone=zone_num_points,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));
assert(isnumeric(zone_min_indices));

% Check variable sizes
assert(isempty(zone_start_indices));
assert(isempty(zone_end_indices));
assert(isempty(zone_min_indices));

% Check variable values
% (all are empty)

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: Multiple laps
figNum = 10007;
titleString = sprintf('DEMO case: Multiple laps');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps;
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1);

query_path = ...
    [full_steps 0*ones_full_steps; -full_steps 0.1*ones_full_steps; full_steps 0.2*ones_full_steps ];


zone_center = [0.05 0]; % Located at [0.05,0]
zone_radius = 0.23;
zone_num_points = 3;

% The call, exactly as you would type it:
%   query_path: the path, as X and Y, defined above
%   zone_center: the center of the zone, [X Y]
%   zone_radius: the radius of the zone, in the unit of the path
%   MinPointsInZone: how many points in a row must be inside the zone (3 if omitted)
%   FigNum: the figure to plot into (omit it for no plot)
[zone_start_indices, zone_end_indices, zone_min_indices] = ...
    fcn_Laps_findPointZoneStartStopAndMinimum(...
        query_path,...
        zone_center,...
        zone_radius,...
        MinPointsInZone=zone_num_points,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));
assert(isnumeric(zone_min_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));
assert(isequal(size(zone_min_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
    % Min comes before end
    assert(zone_min_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
    % Min comes after start
    assert(zone_min_indices(ith_lap,1)>=zone_start_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,[10; 30]));
assert(isequal(zone_end_indices,  [13; 33]));
assert(isequal(zone_min_indices,  [12; 31]));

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

%% TEST case: wrong inputs give an error
figNum = 20001;
titleString = sprintf('TEST case: wrong inputs give an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

query_path = [(-1:0.1:1)' zeros(21,1)];

% Each row: path, zone center, zone radius, points needed inside the zone
wrongInputs = {
    query_path,  0.05,         0.23,  3;   % Center has 1 column
    query_path,  [0.05 0 0],   0.23,  3;   % Center has 3 columns
    query_path,  [0.05 0 0 2], 0.23,  3;   % Center has 4 columns
    query_path,  [0.05 0],    -0.23,  3;   % Radius is negative
    query_path,  [0.05 0],     0,     3;   % Radius is zero
    query_path,  [0.05 0],     0.23, -3;   % Number of points is negative
    query_path,  [0.05 0],     0.23,  0;   % Number of points is zero
    query_path,  [0.05 0],     0.23,  3.2; % Number of points is not an integer
    [query_path zeros(21,1)], [0.05 0], 0.23, 3; % Path has 3 columns
    };

% The input checks must be on for this test. Save the user's settings and
% restore them afterward.
old_check_inputs = getenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS");
old_do_debug     = getenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG");
setenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS","1");
setenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG","0");
flags_didError = false(size(wrongInputs,1),1);
for ith_case = 1:size(wrongInputs,1)
    try
        fcn_Laps_findPointZoneStartStopAndMinimum(...
            wrongInputs{ith_case,1},...
            wrongInputs{ith_case,2},...
            wrongInputs{ith_case,3},...
            MinPointsInZone=wrongInputs{ith_case,4});
    catch
        flags_didError(ith_case) = true;
    end
end
setenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS",old_check_inputs);
setenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG",old_do_debug);
assert(all(flags_didError));

% The same call with good inputs works
zone_start_indices = fcn_Laps_findPointZoneStartStopAndMinimum(query_path,[0.05 0],0.23,MinPointsInZone=3);
assert(~isempty(zone_start_indices));

%% TEST case: optional inputs by position, the older form, give the same results
figNum = 20002;
titleString = sprintf('TEST case: optional inputs by position, the older form, give the same results');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

straightPath = [(-1:0.1:1)' zeros(21,1)]; % Points 0.1 apart along the X axis
zoneCenter = [0 0];
zoneRadius = 0.25; % 5 points are inside: -0.2, -0.1, 0, 0.1 and 0.2

% One optional input: the number of points. 5 are enough, 6 are too many
[start1, end1, min1] = fcn_Laps_findPointZoneStartStopAndMinimum(straightPath, zoneCenter, zoneRadius, 5);
[start2, end2, min2] = fcn_Laps_findPointZoneStartStopAndMinimum(straightPath, zoneCenter, zoneRadius, MinPointsInZone=5);
assert(isequal([9 13 11],[start1 end1 min1]));
assert(isequal([start1 end1 min1],[start2 end2 min2]));
assert(isempty(fcn_Laps_findPointZoneStartStopAndMinimum(straightPath, zoneCenter, zoneRadius, 6)));

% Two: fast mode, which opens no figure
[start3, end3, min3] = fcn_Laps_findPointZoneStartStopAndMinimum(straightPath, zoneCenter, zoneRadius, 5, -1);
assert(isequal([start1 end1 min1],[start3 end3 min3]));
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

% Two: [] uses the default of 3 points, and a figure number plots into it
[start4, end4, min4] = fcn_Laps_findPointZoneStartStopAndMinimum(straightPath, zoneCenter, zoneRadius, [], figNum);
assert(isequal([start1 end1 min1],[start4 end4 min4]));
figHandle = findall(groot,'Type','figure','Number',figNum);
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: the same input given both ways, or a misspelled option, is an error
figNum = 20003;
titleString = sprintf('TEST case: the same input given both ways, or a misspelled option, is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

straightPath = [(-1:0.1:1)' zeros(21,1)];
wrongCalls = {
    @() fcn_Laps_findPointZoneStartStopAndMinimum(straightPath, [0 0], 0.25, 5, MinPointsInZone=5), 'givenTwice';
    @() fcn_Laps_findPointZoneStartStopAndMinimum(straightPath, [0 0], 0.25, [], -1, FigNum=-1),    'givenTwice';
    @() fcn_Laps_findPointZoneStartStopAndMinimum(straightPath, [0 0], 0.25, MinPionts=5),          'unknownOption';
    };
for ith_call = 1:size(wrongCalls,1)
    errorID = '';
    try
        wrongCalls{ith_call,1}();
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,['Laps:findPointZoneStartStopAndMinimum:' wrongCalls{ith_call,2}]));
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
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps;
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1);


query_path = ...
    [full_steps 0*ones_full_steps; -full_steps 0.1*ones_full_steps; full_steps 0.2*ones_full_steps ];


zone_center = [0.05 0]; % Located at [0.05,0]
zone_radius = 0.23;
zone_num_points = 3;

[zone_start_indices, zone_end_indices, zone_min_indices] = ...
    fcn_Laps_findPointZoneStartStopAndMinimum(...
        query_path,...
        zone_center,...
        zone_radius,...
        MinPointsInZone=zone_num_points,...
        FigNum=[]);

% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));
assert(isnumeric(zone_min_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));
assert(isequal(size(zone_min_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
    % Min comes before end
    assert(zone_min_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
    % Min comes after start
    assert(zone_min_indices(ith_lap,1)>=zone_start_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,[10; 30]));
assert(isequal(zone_end_indices,  [13; 33]));
assert(isequal(zone_min_indices,  [12; 31]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps;
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1);


query_path = ...
    [full_steps 0*ones_full_steps; -full_steps 0.1*ones_full_steps; full_steps 0.2*ones_full_steps ];


zone_center = [0.05 0]; % Located at [0.05,0]
zone_radius = 0.23;
zone_num_points = 3;

[zone_start_indices, zone_end_indices, zone_min_indices] = ...
    fcn_Laps_findPointZoneStartStopAndMinimum(...
        query_path,...
        zone_center,...
        zone_radius,...
        MinPointsInZone=zone_num_points,...
        FigNum=-1);

% Check variable types
assert(isnumeric(zone_start_indices));
assert(isnumeric(zone_end_indices));
assert(isnumeric(zone_min_indices));

% Check variable sizes
Nlaps = length(zone_start_indices(:,1));
assert(isequal(size(zone_start_indices),[Nlaps 1]));
assert(isequal(size(zone_end_indices),[Nlaps 1]));
assert(isequal(size(zone_min_indices),[Nlaps 1]));

% Check variable values
for ith_lap = 1:Nlaps
    % Start comes before end
    assert(zone_start_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
    % Min comes before end
    assert(zone_min_indices(ith_lap,1)<=zone_end_indices(ith_lap,1));
    % Min comes after start
    assert(zone_min_indices(ith_lap,1)>=zone_start_indices(ith_lap,1));
end
assert(isequal(zone_start_indices,[10; 30]));
assert(isequal(zone_end_indices,  [13; 33]));
assert(isequal(zone_min_indices,  [12; 31]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of normal mode, checks off by environment variable, and fast mode
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps;
ones_full_steps = ones(length(full_steps(:,1)),1);
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;
ones_half_steps = ones(length(half_steps(:,1)),1);


query_path = ...
    [full_steps 0*ones_full_steps; -full_steps 0.1*ones_full_steps; full_steps 0.2*ones_full_steps ];

zone_center = [0.05 0]; % Located at [0.05,0]
zone_radius = 0.23;
zone_num_points = 3;

Niterations = 50;

fprintf(1,'Timing %.0f calls in each of three modes (less than 1 s)...\n', Niterations);

% Normal mode
tic;
for ith_test = 1:Niterations
    % Call the function
    [zone_start_indices, zone_end_indices, zone_min_indices] = ...
        fcn_Laps_findPointZoneStartStopAndMinimum(...
            query_path,...
            zone_center,...
            zone_radius,...
            MinPointsInZone=zone_num_points,...
            FigNum=[]);

end
slow_method = toc;

% Fast mode, FigNum=-1
tic;
for ith_test = 1:Niterations
    % Call the function
    [zone_start_indices, zone_end_indices, zone_min_indices] = ...
        fcn_Laps_findPointZoneStartStopAndMinimum(...
            query_path,...
            zone_center,...
            zone_radius,...
            MinPointsInZone=zone_num_points,...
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
        [zone_start_indices, zone_end_indices, zone_min_indices] = ...
            fcn_Laps_findPointZoneStartStopAndMinimum(...
                query_path,...
                zone_center,...
                zone_radius,...
                MinPointsInZone=zone_num_points,...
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

    %% Fails because zone_center is not correct type
    zone_center = 0.05; % Located at ????
    zone_radius = 0.23;
    zone_num_points = 3;

    [~, ~, ~] = ...
        fcn_Laps_findPointZoneStartStopAndMinimum(...
            query_path,...
            zone_center,...
            zone_radius,...
            MinPointsInZone=zone_num_points,...
            FigNum=figNum);


    %% Fails because zone_center is not correct type
    zone_center = [0.05 0 0 2]; % Located at ????
    zone_radius = 0.23;
    zone_num_points = 3;

    [~, ~, ~] = ...
        fcn_Laps_findPointZoneStartStopAndMinimum(...
            query_path,...
            zone_center,...
            zone_radius,...
            MinPointsInZone=zone_num_points,...
            FigNum=figNum);


    %% Fails because radius is negative
    zone_center = [0.05 0]; % Located at [0.05,0]
    zone_radius = -0.23;
    zone_num_points = 3;

    [~, ~, ~] = ...
        fcn_Laps_findPointZoneStartStopAndMinimum(...
            query_path,...
            zone_center,...
            zone_radius,...
            MinPointsInZone=zone_num_points,...
            FigNum=figNum);

    %% Fails because zone_num_points is negative
    zone_center = [0.05 0]; % Located at [0.05,0]
    zone_radius = 0.23;
    zone_num_points = -3;

    [~, ~, ~] = ...
        fcn_Laps_findPointZoneStartStopAndMinimum(...
            query_path,...
            zone_center,...
            zone_radius,...
            MinPointsInZone=zone_num_points,...
            FigNum=figNum);

    %% Fails because zone_num_points is not an integer
    zone_center = [0.05 0]; % Located at [0.05,0]
    zone_radius = 0.23;
    zone_num_points = 3.2;

    [~, ~, ~] = ...
        fcn_Laps_findPointZoneStartStopAndMinimum(...
            query_path,...
            zone_center,...
            zone_radius,...
            MinPointsInZone=zone_num_points,...
            FigNum=figNum);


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

