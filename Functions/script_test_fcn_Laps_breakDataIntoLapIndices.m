% script_test_fcn_Laps_breakDataIntoLapIndices.m
% tests fcn_Laps_breakDataIntoLapIndices.m
%
% IVSG template: test script v1.2 (2026-12-12)

% REVISION HISTORY:
%
% 2022_07_23 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_breakDataIntoLapIndices
%   % * Wrote the code originally, using breakDataIntoLaps as starter
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_breakDataIntoLapIndices
%   % * Standardized headers on all test scripts
% 
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_breakDataIntoLapIndices
%   % * Fixed comments into standard form
%   % * No-lap cases now check that the entry holds every index of the
%   %   % path, not just that there is one entry
%   % * Converted calls to Name=Value optional inputs
%   % * Speed comparison now also times input checks turned off by
%   %   % the MATLABFLAG_LAPS_FLAG_CHECK_INPUTS environment variable
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_Laps_breakDataIntoLapIndices
%   % * Added tests 20010 (wrong zones) and 20011 (3D zones), which were
%   %   % only listed under Fail conditions and never ran
%   % * Fail conditions now use data that exists
%   % * Test script template v1.2: each case keeps its figure's handle and
%   %   % checks that figure, not gcf, which can change in hidden runs
%   % * Each DEMO case explains the inputs of its call and can be copied as it
%   %   % is; lines only the test needs are marked
%   % * Removed switched-off plotting blocks from the DEMO cases
%   % * Demo 10009 checks the last point of each lap (it checked the first
%   %   % one twice), and X and Y (it checked X only)
%   % * The TEST section starts as in the template
%   % * The empty BUG section says so
%   % * The speed comparison says what it times, and how long it takes
%   % * Added tests of the older call form, optional inputs by position,
%   %   % and of the same input given both ways

% TO-DO:
%
% 2025_11_21 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_Laps_breakDataIntoLapIndices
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

%% DEMO case: call the function to show it operating on the 9th data set
figNum = 10001;
titleString = sprintf('DEMO case: call the function to show it operating on the 9th data set');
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
[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(2,min(cell_array_of_lap_indices{1})));
assert(isequal(102,min(cell_array_of_lap_indices{2})));
assert(isequal(215,min(cell_array_of_lap_indices{3})));

% Are the laps ending at expected points?
assert(isequal(88,max(cell_array_of_lap_indices{1})));
assert(isequal(199,max(cell_array_of_lap_indices{2})));
assert(isequal(293,max(cell_array_of_lap_indices{3})));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));



%% DEMO case: show how a lap is missed if start zone is not big enough, 9th example data
figNum = 10002;
titleString = sprintf('DEMO case: show how a lap is missed if start zone is not big enough, 9th example data');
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
[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 2;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(3,min(cell_array_of_lap_indices{1})));
assert(isequal(216,min(cell_array_of_lap_indices{2})));

% Are the laps ending at expected points?
assert(isequal(88,max(cell_array_of_lap_indices{1})));
assert(isequal(293,max(cell_array_of_lap_indices{2})));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: show the use of segment definition, 9th example data
figNum = 10003;
titleString = sprintf('DEMO case: show the use of segment definition, 9th example data');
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
[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(3,min(cell_array_of_lap_indices{1})));
assert(isequal(103,min(cell_array_of_lap_indices{2})));
assert(isequal(216,min(cell_array_of_lap_indices{3})));

% Are the laps ending at expected points?
assert(isequal(88,max(cell_array_of_lap_indices{1})));
assert(isequal(199,max(cell_array_of_lap_indices{2})));
assert(isequal(293,max(cell_array_of_lap_indices{3})));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));



%% DEMO case: call the function with 8th example data
figNum = 10004;
titleString = sprintf('DEMO case: call the function with 8th example data');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

dataSetNumber = 8;

% Load some test data 
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1); % nine sample paths, in meters
tempXYdata = sampleLaps{dataSetNumber};

start_definition = [0 -10; 0 10]; % Line segment
end_definition = [90 0; 110 0]; % Line segment
excursion_definition = []; % empty

% The call, exactly as you would type it:
%   tempXYdata: the path to break up, as X and Y, defined above
%   start_definition: where a lap starts: [radius num_points X Y] or [Xstart Ystart; Xend Yend]
%   EndZone: where a lap ends, written like the start zone ([] uses the start zone)
%   ExcursionZone: a zone to reach before a lap can end ([] for none)
%   FigNum: the figure to plot into (omit it for no plot)
[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(80,min(cell_array_of_lap_indices{1})));
assert(isequal(225,min(cell_array_of_lap_indices{2})));
assert(isequal(368,min(cell_array_of_lap_indices{3})));

% Are the laps ending at expected points?
assert(isequal(117,max(cell_array_of_lap_indices{1})));
assert(isequal(261,max(cell_array_of_lap_indices{2})));
assert(isequal(405,max(cell_array_of_lap_indices{3})));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: call the function to show it operating, 8th data set
figNum = 10005;
titleString = sprintf('DEMO case: call the function to show it operating, 8th data set');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

dataSetNumber = 8;

% Load some test data 
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1); % nine sample paths, in meters
tempXYdata = sampleLaps{dataSetNumber};

start_definition = [0 10; 0 -10]; % Line segment, flipped direction
end_definition = [90 0; 110 0]; % Line segment
excursion_definition = []; % empty

% The call, exactly as you would type it:
%   tempXYdata: the path to break up, as X and Y, defined above
%   start_definition: where a lap starts: [radius num_points X Y] or [Xstart Ystart; Xend Yend]
%   EndZone: where a lap ends, written like the start zone ([] uses the start zone)
%   ExcursionZone: a zone to reach before a lap can end ([] for none)
%   FigNum: the figure to plot into (omit it for no plot)
[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(8,min(cell_array_of_lap_indices{1})));
assert(isequal(153,min(cell_array_of_lap_indices{2})));
assert(isequal(297,min(cell_array_of_lap_indices{3})));

% Are the laps ending at expected points?
assert(isequal(117,max(cell_array_of_lap_indices{1})));
assert(isequal(261,max(cell_array_of_lap_indices{2})));
assert(isequal(405,max(cell_array_of_lap_indices{3})));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: use a new set of laps data, 5th data set
figNum = 10006;
titleString = sprintf('DEMO case: use a new set of laps data, 5th data set');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

dataSetNumber = 5;

% Load some test data 
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1); % nine sample paths, in meters
tempXYdata = sampleLaps{dataSetNumber};

start_definition = [20 0; -20 0]; % Line segment
end_definition = [-120 0; -80 0]; % Line segment
excursion_definition = []; % empty

% The call, exactly as you would type it:
%   tempXYdata: the path to break up, as X and Y, defined above
%   start_definition: where a lap starts: [radius num_points X Y] or [Xstart Ystart; Xend Yend]
%   EndZone: where a lap ends, written like the start zone ([] uses the start zone)
%   ExcursionZone: a zone to reach before a lap can end ([] for none)
%   FigNum: the figure to plot into (omit it for no plot)
[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(9,min(cell_array_of_lap_indices{1})));
assert(isequal(81,min(cell_array_of_lap_indices{2})));
assert(isequal(153,min(cell_array_of_lap_indices{3})));

% Are the laps ending at expected points?
assert(isequal(46,max(cell_array_of_lap_indices{1})));
assert(isequal(118,max(cell_array_of_lap_indices{2})));
assert(isequal(190,max(cell_array_of_lap_indices{3})));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: call the function to show it gives nothing if line segments are backwards, 5th data set
figNum = 10007;
titleString = sprintf('DEMO case: call the function to show it gives nothing if line segments are backwards, 5th data set');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

dataSetNumber = 5;

% Load some test data 
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1); % nine sample paths, in meters
tempXYdata = sampleLaps{dataSetNumber};

start_definition = [20 0; -20 0]; % Line segment
end_definition = [ -80 0; -120 0;]; % Line segment
excursion_definition = []; % empty

% The call, exactly as you would type it:
%   tempXYdata: the path to break up, as X and Y, defined above
%   start_definition: where a lap starts: [radius num_points X Y] or [Xstart Ystart; Xend Yend]
%   EndZone: where a lap ends, written like the start zone ([] uses the start zone)
%   ExcursionZone: a zone to reach before a lap can end ([] for none)
%   FigNum: the figure to plot into (omit it for no plot)
[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(1,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the indices empty?
assert(isempty(cell_array_of_lap_indices));
% With no laps, the entry is the whole path
assert(isequal(cell_array_of_entry_indices{1},(1:length(tempXYdata(:,1)))'));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% DEMO case: use a new set of laps data, 6th data set
figNum = 10008;
titleString = sprintf('DEMO case: use a new set of laps data, 6th data set');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

dataSetNumber = 6;

% Load some test data 
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1); % nine sample paths, in meters
tempXYdata = sampleLaps{dataSetNumber};

% Call the function to show it operating
start_definition = [20 0; -20 0]; % Line segment
end_definition = [-120 0; -80 0]; % Line segment
excursion_definition = []; % empty

% The call, exactly as you would type it:
%   tempXYdata: the path to break up, as X and Y, defined above
%   start_definition: where a lap starts: [radius num_points X Y] or [Xstart Ystart; Xend Yend]
%   EndZone: where a lap ends, written like the start zone ([] uses the start zone)
%   ExcursionZone: a zone to reach before a lap can end ([] for none)
%   FigNum: the figure to plot into (omit it for no plot)
[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(9,min(cell_array_of_lap_indices{1})));
assert(isequal(82,min(cell_array_of_lap_indices{2})));
assert(isequal(226,min(cell_array_of_lap_indices{3})));

% Are the laps ending at expected points?
assert(isequal(46,max(cell_array_of_lap_indices{1})));
assert(isequal(190,max(cell_array_of_lap_indices{2})));
assert(isequal(334,max(cell_array_of_lap_indices{3})));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));



%% DEMO case: call the function to show gives weird results if start overlaps path twice
figNum = 10009;
titleString = sprintf('DEMO case: call the function to show gives weird results if start overlaps path twice');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

dataSetNumber = 6;

% Load some test data 
sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1); % nine sample paths, in meters
tempXYdata = sampleLaps{dataSetNumber};

start_definition = [20 0; -20 0]; % Line segment
end_definition = []; % empty
excursion_definition = []; % empty

% The call, exactly as you would type it:
%   tempXYdata: the path to break up, as X and Y, defined above
%   start_definition: where a lap starts: [radius num_points X Y] or [Xstart Ystart; Xend Yend]
%   EndZone: where a lap ends, written like the start zone ([] uses the start zone)
%   ExcursionZone: a zone to reach before a lap can end ([] for none)
%   FigNum: the figure to plot into (omit it for no plot)
[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 6;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
for ith_lap = 1:Nlaps
    desiredStartPoint = [0 0];
    actualStartPoint = tempXYdata(cell_array_of_lap_indices{ith_lap}(1),:);
    assert(20>=sum((desiredStartPoint-actualStartPoint).^2,2).^0.5);
end

% Are the laps ending at expected points?
for ith_lap = 1:Nlaps
    desiredEndPoint = [0 0];
    actualEndPoint = tempXYdata(cell_array_of_lap_indices{ith_lap}(end),:);
    assert(20>=sum((desiredEndPoint-actualEndPoint).^2,2).^0.5);
end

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

%% TEST case: This one returns nothing since there is no portion of the path in criteria
figNum = 20001;
titleString = sprintf('TEST case: This one returns nothing since there is no portion of the path in criteria');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

tempXYdata = [-1 1; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
end_definition = [];
excursion_definition = [];

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(1,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the indices empty?
assert(isempty(cell_array_of_lap_indices));
% With no laps, the entry is the whole path
assert(isequal(cell_array_of_entry_indices{1},(1:length(tempXYdata(:,1)))'));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% TEST case: This one returns nothing since there is one point in criteria
figNum = 20002;
titleString = sprintf('TEST case: This one returns nothing since there is one point in criteria');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

tempXYdata = [-1 1; 0 0; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
end_definition = [];
excursion_definition = [];

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(1,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the indices empty?
assert(isempty(cell_array_of_lap_indices));
% With no laps, the entry is the whole path
assert(isequal(cell_array_of_entry_indices{1},(1:length(tempXYdata(:,1)))'));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: This one returns nothing since there is only two points in criteria
figNum = 20003;
titleString = sprintf('TEST case: This one returns nothing since there is only two points in criteria');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

tempXYdata = [-1 1; 0 0; 0.1 0; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
end_definition = [];
excursion_definition = [];

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(1,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the indices empty?
assert(isempty(cell_array_of_lap_indices));
% With no laps, the entry is the whole path
assert(isequal(cell_array_of_entry_indices{1},(1:length(tempXYdata(:,1)))'));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: returns nothing since the minimum point is at the start
% and so there is no strong minimum inside the zone
figNum = 20004;
titleString = sprintf('TEST case: returns nothing since the minimum point is at the start');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


tempXYdata = [-1 1; 0 0; 0.01 0; 0.02 0; 0.03 0; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
end_definition = [];
excursion_definition = [];

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(1,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the indices empty?
assert(isempty(cell_array_of_lap_indices));
% With no laps, the entry is the whole path
assert(isequal(cell_array_of_entry_indices{1},(1:length(tempXYdata(:,1)))'));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: returns nothing since the minimum point is at the end
% and so there is no strong minimum inside the zone
figNum = 20005;
titleString = sprintf('TEST case: returns nothing since the minimum point is at the end');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

tempXYdata = [-1 1; -0.03 0; -0.02 0; -0.01 0; 0 0; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
end_definition = [];
excursion_definition = [];

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(1,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the indices empty?
assert(isempty(cell_array_of_lap_indices));
% With no laps, the entry is the whole path
assert(isequal(cell_array_of_entry_indices{1},(1:length(tempXYdata(:,1)))'));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: returns nothing since the path doesn't return to start and no end spec given
figNum = 20006;
titleString = sprintf('TEST case: returns nothing since the path doesn''t return to start and no end spec given');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

tempXYdata = [-1 1; -0.03 0; -0.02 0; 0 0; 0.1 0; 1 1];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
end_definition = [];
excursion_definition = [];

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(1,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the indices empty?
assert(isempty(cell_array_of_lap_indices));
% With no laps, the entry is the whole path
assert(isequal(cell_array_of_entry_indices{1},(1:length(tempXYdata(:,1)))'));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: returns nothing since the end is incomplete
figNum = 20007;
titleString = sprintf('TEST case: returns nothing since the end is incomplete');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps;
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;

tempXYdata = ...
    [full_steps zero_full_steps; zero_half_steps half_steps];
start_definition = [0.2 3 0 0]; % Located at [0,0] with radius 0.2, 3 points
end_definition = [];
excursion_definition = [];

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable sizes
Nlaps = 0;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(1,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the indices empty?
assert(isempty(cell_array_of_lap_indices));
% With no laps, the entry is the whole path
assert(isequal(cell_array_of_entry_indices{1},(1:length(tempXYdata(:,1)))'));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: Show that start and end points can overlap by their boundaries
figNum = 20008;
titleString = sprintf('TEST case: Show that start and end points can overlap by their boundaries');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps;
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps; %#ok<NASGU>

tempXYdata = ...
    [full_steps zero_full_steps];
start_definition = [0.5 3 -0.5 0]; % Located at [-0.5,0] with radius 0.5, 3 points
end_definition = [0.5 3 0.5 0]; % Located at [0.5,0] with radius 0.5, 3 points
excursion_definition = []; % empty

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 1;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(2,min(cell_array_of_lap_indices{1})));

% Are the laps ending at expected points?
assert(isequal(20,max(cell_array_of_lap_indices{1})));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% TEST case: show that the start and end points can be at the absolute ends
figNum = 20009;
titleString = sprintf('TEST case: show that the start and end points can be at the absolute ends');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Create some data to plot
full_steps = (-1:0.1:1)';
zero_full_steps = 0*full_steps;
half_steps = (-1:0.1:0)';
zero_half_steps = 0*half_steps;

tempXYdata = ...
    [full_steps zero_full_steps];
start_definition = [0.5 3 -1 0]; % Located at [-1,0] with radius 0.5, 3 points
end_definition = [0.5 3 1 0]; % Located at [1,0] with radius 0.5, 3 points
excursion_definition = []; % empty

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 1;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(1,min(cell_array_of_lap_indices{1})));

% Are the laps ending at expected points?
assert(isequal(21,max(cell_array_of_lap_indices{1})));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: wrong zones give an error that names the input
figNum = 20010;
titleString = sprintf('TEST case: wrong zones give an error that names the input');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

tempXYdata = fcn_INTERNAL_loadExampleData(9);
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
        fcn_Laps_breakDataIntoLapIndices(tempXYdata, wrongZones{ith_zone});
    catch ME
        errorMessage = ME.message;
    end
    assert(contains(errorMessage,'start_definition input must be a zone type'));

    % As the end zone
    errorMessage = '';
    try
        fcn_Laps_breakDataIntoLapIndices(tempXYdata, goodZone, EndZone=wrongZones{ith_zone});
    catch ME
        errorMessage = ME.message;
    end
    assert(contains(errorMessage,'end_definition input must be a zone type'));

    % As the excursion zone
    errorMessage = '';
    try
        fcn_Laps_breakDataIntoLapIndices(tempXYdata, goodZone, ExcursionZone=wrongZones{ith_zone});
    catch ME
        errorMessage = ME.message;
    end
    assert(contains(errorMessage,'excursion_definition input must be a zone type'));
end

%% TEST case: 3D zones give the same laps as 2D zones (warnings are expected)
figNum = 20011;
titleString = sprintf('TEST case: 3D zones give the same laps as 2D zones (warnings are expected)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

tempXYdata = fcn_INTERNAL_loadExampleData(9);

% Start as a segment zone, end as a point zone, both with an added Z value
expectedIndices = fcn_Laps_breakDataIntoLapIndices(...
    tempXYdata, [10 0; -10 0], EndZone=[30 3 0 -60]);
lastwarn('');
actualIndices = fcn_Laps_breakDataIntoLapIndices(...
    tempXYdata, [10 0 5; -10 0 5], EndZone=[30 3 0 -60 5]);
assert(contains(lastwarn,'flattened into 2D'));
assert(isequal(3,length(actualIndices)));
assert(isequal(expectedIndices,actualIndices));

% Start and excursion as point zones, both with an added Z value
expectedIndices = fcn_Laps_breakDataIntoLapIndices(...
    tempXYdata, [10 3 0 0], ExcursionZone=[30 3 0 -60]);
lastwarn('');
actualIndices = fcn_Laps_breakDataIntoLapIndices(...
    tempXYdata, [10 3 0 0 5], ExcursionZone=[30 3 0 -60 5]);
assert(contains(lastwarn,'flattened into 2D'));
assert(~isempty(actualIndices));
assert(isequal(expectedIndices,actualIndices));

%% TEST case: wrong paths are errors with their own ID
figNum = 20012;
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
        fcn_Laps_breakDataIntoLapIndices(wrongPaths{ith_case}, [1 3 0 0]);
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,'Laps:breakDataIntoLapIndices:badPath'));
end

%% TEST case: optional inputs by position, the older form, give the same results
figNum = 20013;
titleString = sprintf('TEST case: optional inputs by position, the older form, give the same results');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

sampleLaps    = fcn_Laps_fillSampleLaps(FigNum=-1);
tempXYdata    = sampleLaps{9};
startZone     = [10 3 0 0];   % Radius 10, 3 points must pass near [0,0]
endZone       = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursionZone = [30 3 0 -60]; % The same place, used as an excursion

% One optional input: the end zone
[laps1, entry1, exit1] = fcn_Laps_breakDataIntoLapIndices(tempXYdata, startZone, endZone);
[laps2, entry2, exit2] = fcn_Laps_breakDataIntoLapIndices(tempXYdata, startZone, EndZone=endZone);
assert(isequal(3,length(laps1)));
assert(isequal({laps1,entry1,exit1},{laps2,entry2,exit2}));

% Two: the end zone and the excursion zone; [] leaves the end zone out
[laps1, entry1, exit1] = fcn_Laps_breakDataIntoLapIndices(tempXYdata, startZone, [], excursionZone);
[laps2, entry2, exit2] = fcn_Laps_breakDataIntoLapIndices(tempXYdata, startZone, ExcursionZone=excursionZone);
assert(~isempty(laps1));
assert(isequal({laps1,entry1,exit1},{laps2,entry2,exit2}));

% Three: fast mode, which opens no figure
[laps3, entry3, exit3] = fcn_Laps_breakDataIntoLapIndices(tempXYdata, startZone, [], excursionZone, -1);
assert(isequal({laps1,entry1,exit1},{laps3,entry3,exit3}));
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

% Three: a figure number, which plots into that figure
laps4 = fcn_Laps_breakDataIntoLapIndices(tempXYdata, startZone, [], excursionZone, figNum);
assert(isequal(laps1,laps4));
figHandle = findall(groot,'Type','figure','Number',figNum);
assert(~isempty(findobj(figHandle,'Type','axes')));

%% TEST case: the same input given both ways, or a misspelled option, is an error
figNum = 20014;
titleString = sprintf('TEST case: the same input given both ways, or a misspelled option, is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

sampleLaps = fcn_Laps_fillSampleLaps(FigNum=-1);
tempXYdata = sampleLaps{9};
startZone  = [10 3 0 0];
endZone    = [30 3 0 -60];
wrongCalls = {
    @() fcn_Laps_breakDataIntoLapIndices(tempXYdata, startZone, endZone, EndZone=endZone),           'givenTwice';
    @() fcn_Laps_breakDataIntoLapIndices(tempXYdata, startZone, [], endZone, ExcursionZone=endZone), 'givenTwice';
    @() fcn_Laps_breakDataIntoLapIndices(tempXYdata, startZone, [], [], -1, FigNum=-1),              'givenTwice';
    @() fcn_Laps_breakDataIntoLapIndices(tempXYdata, startZone, EndZoen=endZone, FigNum=-1),         'unknownOption';
    };
for ith_call = 1:size(wrongCalls,1)
    errorID = '';
    try
        wrongCalls{ith_call,1}();
    catch ME
        errorID = ME.identifier;
    end
    assert(strcmp(errorID,['Laps:breakDataIntoLapIndices:' wrongCalls{ith_call,2}]));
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

dataSetNumber = 9;

% Load some test data 
tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber);

start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=[]);

% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(2,min(cell_array_of_lap_indices{1})));
assert(isequal(102,min(cell_array_of_lap_indices{2})));
assert(isequal(215,min(cell_array_of_lap_indices{3})));

% Are the laps ending at expected points?
assert(isequal(88,max(cell_array_of_lap_indices{1})));
assert(isequal(199,max(cell_array_of_lap_indices{2})));
assert(isequal(293,max(cell_array_of_lap_indices{3})));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

dataSetNumber = 9;

% Load some test data 
tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber);

start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty

[cell_array_of_lap_indices, ...
    cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
    fcn_Laps_breakDataIntoLapIndices(...
        tempXYdata,...
        start_definition,...
        EndZone=end_definition,...
        ExcursionZone=excursion_definition,...
        FigNum=-1);

% Check variable types
assert(iscell(cell_array_of_lap_indices));
assert(iscell(cell_array_of_entry_indices));
assert(iscell(cell_array_of_exit_indices));

% Check variable sizes
Nlaps = 3;
assert(isequal(Nlaps,length(cell_array_of_lap_indices))); 
assert(isequal(Nlaps,length(cell_array_of_entry_indices))); 
assert(isequal(Nlaps,length(cell_array_of_exit_indices))); 

% Check variable values
% Are the laps starting at expected points?
assert(isequal(2,min(cell_array_of_lap_indices{1})));
assert(isequal(102,min(cell_array_of_lap_indices{2})));
assert(isequal(215,min(cell_array_of_lap_indices{3})));

% Are the laps ending at expected points?
assert(isequal(88,max(cell_array_of_lap_indices{1})));
assert(isequal(199,max(cell_array_of_lap_indices{2})));
assert(isequal(293,max(cell_array_of_lap_indices{3})));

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
tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber);

start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
excursion_definition = []; % empty

 
Niterations = 50;

fprintf(1,'Timing %.0f calls in each of three modes (less than 1 s)...\n', Niterations);

% Normal mode
tic;
for ith_test = 1:Niterations
    % Call the function
    [cell_array_of_lap_indices, ...
        cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
        fcn_Laps_breakDataIntoLapIndices(...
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
    [cell_array_of_lap_indices, ...
        cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
        fcn_Laps_breakDataIntoLapIndices(...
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
        [cell_array_of_lap_indices, ...
            cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
            fcn_Laps_breakDataIntoLapIndices(...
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
% These run as tests 20010 and 20011 above
if 1==0
        tempXYdata = fcn_INTERNAL_loadExampleData(9);

        %% Fails because start_definition is not correct type
        start_definition = [1 2];
        [lap_traversals, input_and_exit_traversals] = fcn_Laps_breakDataIntoLapIndices(...
            tempXYdata,...
            start_definition); %#ok<*ASGLU>

        %% Fails because start_definition is not correct type
        % Radius input is negative
        start_definition = [-1 2 3 4];
        [lap_traversals, input_and_exit_traversals] = fcn_Laps_breakDataIntoLapIndices(...
            tempXYdata,...
            start_definition);

        %% Fails because start_definition is not correct type
        % Radius input is negative
        start_definition = [0 2 3 4];
        [lap_traversals, input_and_exit_traversals] = fcn_Laps_breakDataIntoLapIndices(...
            tempXYdata,...
            start_definition);

        %% Fails because start_definition is not correct type
        % Num_inputs input is not positive
        start_definition = [1 0 3 4];
        [lap_traversals, input_and_exit_traversals] = fcn_Laps_breakDataIntoLapIndices(...
            tempXYdata,...
            start_definition);

        %% Warning because start_definition is 3D not 2D
        % Start_zone definition is a 3D point [radius num_points X Y Z]
        start_definition = [1 2 3 4 5];
        [lap_traversals, input_and_exit_traversals] = fcn_Laps_breakDataIntoLapIndices(...
            tempXYdata,...
            start_definition);

        %% Warning because start_definition is 3D not 2D
        % Start_zone definition is a 3D point [X Y Z; X Y Z]
        start_definition = [1 2 3; 4 5 6];
        [lap_traversals, input_and_exit_traversals] = fcn_Laps_breakDataIntoLapIndices(...
            tempXYdata,...
            start_definition);

        %% Warning because end_definition is 3D not 2D
        % End_zone definition is a 3D point [radius num_points X Y Z]
        start_definition = [1 2 3 4];
        end_definition = [1 2 3 4 5];

        [lap_traversals, input_and_exit_traversals] = fcn_Laps_breakDataIntoLapIndices(...
            tempXYdata,...
            start_definition,...
            EndZone=end_definition);

        %% Warning because excursion_definition is 3D not 2D
        % Excursion_zone definition is a 3D point [radius num_points X Y Z]
        start_definition = [1 2 3 4];
        end_definition = [1 2 3 4];
        excursion_definition = [1 2 3 4 5];

        [lap_traversals, input_and_exit_traversals] = fcn_Laps_breakDataIntoLapIndices(...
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

%% fcn_INTERNAL_loadExampleData
function tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber)
% Call the function to fill in an array of "path" type
laps_array = fcn_Laps_fillSampleLaps(FigNum=-1);


% Use the last data
tempXYdata = laps_array{dataSetNumber};
end % Ends fcn_INTERNAL_loadExampleData
