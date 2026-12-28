function [zone_start_indices, zone_end_indices] = ...
    fcn_Laps_findSegmentZoneStartStop(...
    query_path,...
    segment_definition,...
    figNumByPosition,...
    options)

% fcn_Laps_findSegmentZoneStartStop
% Given a path and a segment zone definition defined by a start point and
% end point, finds the indices in the path for each crossing of the
% segment, noting the points before and after each crossing as the start
% and end respectively.
%
% A segment is defined by the start and end points in the format of a 2x2
% array with the following entries:
%
%  [X_start Y_start; X_end Y_end];
% 
% Each time a path crosses the segment, the start and end of the path
% crossing are returned by this function. These are defined as follows:
%    * The start of the zone is the index of the first point strictly
%    before the segment crossing.
%    * The end of the zone is the point after the crossing, immediately
%    after the previous start
% 
% Each crossing is direction sensitive, where the crossing must be in the
% positive cross-product direction from the path to the segment. Thus, in
% the positive travel direction along a path, a segment line starts to the
% right of the path and ends in the left of the path for the crossing to be
% positive and be counted.
%
% If a path crosses through a zone repeatedly, each start/end is
% recorded for each path through the zone as another row. Thus, if a path
% crosses through the zone M times (and each time meets the criteria), the
% start, end, and minimum indices will be an M x 1 column.
%
% FORMAT:
%
%      [zone_start_indices, zone_end_indices] = ...
%      fcn_Laps_findSegmentZoneStartStop(...
%      query_path,...
%      segment_definition,...
%      (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs after the required
%      inputs, in any order. Any option not given takes its default.
%
%      The older form, with the optional inputs given by position in the
%      order shown above, still works; [] leaves one out. Use Name=Value
%      in new code. The same input given both ways is an error.
%
% INPUTS:
%
%      query_path: the path, in format [X Y] where the matrix is [N by 2].
%      The path definition here is consistent with the Paths library of
%      functions. Note: the function does not yet support 3D paths but can
%      easily be modified for this. The path can be in any one unit of
%      length, as long as segment_definition uses the same unit.
%
%      segment_definition: the segment defining the crossing criteria
%      defined by the start and end points in the format of a 2x2 array
%      with the following entries:  [X_start Y_start; X_end Y_end];
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FigNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. 
%
% OUTPUTS:
%
%      zone_start_indices: an array of [M x 1] of the indices where each of
%      the M zones starts. If no zones are detected, the array is empty.
%
%      zone_end_indices: an array of [M x 1] of the indices where each of
%      the M zones ends. If no zones are detected, the array is empty.
%
% DEPENDENCIES:
%
%      fcn_Path_findProjectionHitOntoPath
%      fcn_Laps_plotZoneDefinition
%
% EXAMPLES:
%
%     See the script: script_test_fcn_Laps_findSegmentZoneStartStop
%     for a full test suite.
%
% This function was written on 2022_07_12 by S. Brennan
% Questions or comments? sbrennan@psu.edu 
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2022_07_12 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_findSegmentZoneStartStop
%   % * Wrote the code originally
% 
% 2022_11_10 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_findSegmentZoneStartStop
%   % * Fixed bug in plotting
% 
% 2025_04_25 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_findSegmentZoneStartStop
%   % * Added global debugging options
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_findSegmentZoneStartStop
%   % * Cleanup of Debugging area codes
%   % * Turn on fast mode for Path calls
%
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_findSegmentZoneStartStop
%   % * Standardized header comments into current convention
%   % * Fixed crash in debug mode (MATLABFLAG_LAPS_FLAG_DO_DEBUG=1): the
%   %   % call to INTERNAL_print_results referred to a commented-out
%   %   % function and to location, which was discarded with ~. Restored
%   %   % the function and kept the location output.
%   % * Fixed debug fprintf of zone indices, which had three %d but only
%   %   % two arguments, so the newline was dropped.
%   % * Changed optional inputs from positional arguments to Name=Value
%   %   % pairs, declared in a bare arguments block (names and defaults
%   %   % only). Clean break: positional optional inputs no longer work.
%   %   % Option names: FigNum
%   % * Fast mode is now FigNum=-1. Input checks are still gated by fast
%   %   % mode and MATLABFLAG_LAPS_FLAG_CHECK_INPUTS, as before
%   % * narginchk removed; the arguments block checks the input count
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_Laps_findSegmentZoneStartStop
%   % * Header states the units; no change to the code
%   % * Inputs are checked with MATLAB's own functions, each error with
%   %   % its own ID, in place of fcn_DebugTools_checkInputsToFunctions
%   % * Debug tables no longer need DebugTools
%   % * Every plotting call is given its axes handle
%   % * Added the template version line (function v1.2)
%   % * Internal functions renamed to the fcn_INTERNAL_ prefix
%   % * Optional inputs given by position, as before 2026_11_18, work
%   %   % again next to Name=Value. The same input given both ways is an
%   %   % error
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_Laps_findSegmentZoneStartStop
%   % * The option PlotStyle of the zone plotting functions is now LineSpec

% TO-DO:
%
% 2025_11_21 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


% Declare the inputs. This block only names the inputs and sets the
% option defaults: it has no class, size, or validator checks, so it
% adds little time to each call. The real input checks are in the
% gated section below, which can be skipped with FigNum=-1 or with
% the MATLABFLAG_LAPS_FLAG_CHECK_INPUTS environment variable.
arguments
    query_path
    segment_definition
    figNumByPosition = [] % Older form: the optional inputs by position
    options.FigNum = [] % Figure to plot into; [] for no plot, -1 for fast mode
end

% The older form gives the optional inputs by position. Put them into
% options, which is all the code below reads.
if ~isempty(figNumByPosition)
    if ~isempty(options.FigNum)
        error('Laps:findSegmentZoneStartStop:givenTwice', ...
            'The figure number is given twice: by position and as FigNum. Give it once.');
    end
    options.FigNum = figNumByPosition;
end

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the FigNum option is given
% a value of -1, which is not a valid figure number.
flag_max_speed = 0; % The default. This runs code with all error checking
if isequal(options.FigNum,-1)
    flag_do_debug = 0; % % % % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; % % % % Flag to plot the results for debugging
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_LAPS_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_LAPS_FLAG_CHECK_INPUTS");
    MATLABFLAG_LAPS_FLAG_DO_DEBUG = getenv("MATLABFLAG_LAPS_FLAG_DO_DEBUG");
    if ~isempty(MATLABFLAG_LAPS_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_LAPS_FLAG_DO_DEBUG)
        flag_do_debug = str2double(MATLABFLAG_LAPS_FLAG_DO_DEBUG);
        flag_check_inputs  = str2double(MATLABFLAG_LAPS_FLAG_CHECK_INPUTS);
    end
end

% flag_do_debug = 1;

if flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
    debug_figNum = 999978; %#ok<NASGU>
else
    debug_figNum = []; %#ok<NASGU>
end

%% check input arguments?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _
%  |_   _|                 | |
%    | |  _ __  _ __  _   _| |_ ___
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |
%              |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if 0==flag_max_speed
    if flag_check_inputs
        % The number of inputs and the option names are checked by the
        % arguments block above

        % Check the query_path input, 2 or 3 columns, 1 or more rows
        if ~isnumeric(query_path) || ~ismatrix(query_path) || ~any(size(query_path,2)==[2 3]) || ...
                size(query_path,1)<1 || any(isnan(query_path(:)))
            error('Laps:findSegmentZoneStartStop:badPath', ...
                'query_path must be an N x 2 or N x 3 matrix of points, with N of at least 1 and no NaN.');
        end

        % Check the segment_definition input, 2 or 3 columns, 2 rows
        if ~isnumeric(segment_definition) || ~ismatrix(segment_definition) || size(segment_definition,1)~=2 || ...
                ~any(size(segment_definition,2)==[2 3]) || any(isnan(segment_definition(:)))
            error('Laps:findSegmentZoneStartStop:badSegment', ...
                'segment_definition must be a 2 x 2 or 2 x 3 matrix [start point; end point], with no NaN.');
        end

    end
end

% Does user want to show the plots?
figNum = [];
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed)
    temp = options.FigNum;
    if ~isempty(temp) % Did the user NOT give an empty figure number?
        figNum = temp;
        flag_do_plots = 1;
    end
end

%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Set default values
zone_start_indices = [];
zone_end_indices = [];

% Make sure the segment is 2D
if isequal(size(segment_definition),[2 3])
    warning('backtrace','on');
    warning('The function: fcn_Laps_findSegmentZoneStartStop does not yet support 3D zone definitions. The zone, specified as a 3D point, is being flattened into 2D by ignoring the z-axis value.');
    segment_definition = segment_definition(1:2,1:2);
end

% Calculate the intersection points
[distance, location, segment_numbers] = ...
    fcn_Path_findProjectionHitOntoPath(...
    query_path,segment_definition(1,:),segment_definition(2,:),...
    2, -1);

% For debugging:
if flag_do_debug
    fcn_INTERNAL_printResults(distance, location, segment_numbers);
end


% Check each of the zones to see if they are empty, and if not, whether
% they are of correct length

% Are zones empty?
if all(isnan(distance)) % Nan distances?
    distance = [];
end

if ~isempty(distance) 
    
    % Find the point where segments end (its the one after the segment
    % number)
    next_path_numbers = min(length(query_path(:,1)),segment_numbers+1);
    
    % Convert these to vectors, 
    segment_vector = segment_definition(2,:) - segment_definition(1,:);

    vectors_of_path_hits = query_path(next_path_numbers,:)-query_path(segment_numbers,:);
    
    % Make sure each of the intersections is crossed the correct way by
    % checking the cross product
    cross_result_positive = fcn_INTERNAL_crossProduct(vectors_of_path_hits,ones(length(vectors_of_path_hits(:,1)),1)*segment_vector)>0;
    good_segment_numbers = segment_numbers(cross_result_positive);
    
    % Figure out which ones are possible repeats (end to end) by seeing
    % when the difference between them is equal to 1. This only happens
    % when there's end-to-end repeats. These are the zone start indices!
    if ~isempty(good_segment_numbers)
        zone_start_indices = good_segment_numbers([2; diff(good_segment_numbers)]~=1);
        zone_end_indices = zone_start_indices+1;
    else
        zone_start_indices = [];
        zone_end_indices = [];
    end

    num_good_zones = length(zone_start_indices);
    if ~isempty(zone_start_indices)
        % For debugging:
        if flag_do_debug
            fprintf(1,'\nStart, end indices for good zones: \nIstart \t Iend \n');
            for ith_index = 1:num_good_zones
                fprintf(1,'%d\t\t %d\n',zone_start_indices(ith_index,1), zone_end_indices(ith_index,1));
            end
        end
        
    end
   
end % Ends if check to see if zones are empty



%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if flag_do_plots
    
    % Prep the figure for plotting
    % Prep the axes. Every plotting call below is given the axes handle,
    % so nothing can land in another figure, even if MATLAB makes another
    % figure current part way through (it can, in hidden runs)
    figHandle = figure(figNum);
    flag_rescale_axis = isempty(get(figHandle,'Children'));
    axesHandle = get(figHandle,'CurrentAxes');
    if isempty(axesHandle)
        axesHandle = axes('Parent',figHandle);
    end

    % Is this 2D or 3D?
    dimension_of_points = length(query_path(1,:));

    % Find size of plotting domain
    allPoints = [query_path; segment_definition];

    max_plotValues = max(allPoints);
    min_plotValues = min(allPoints);
    sizePlot = max(max_plotValues) - min(min_plotValues);
    nudge = sizePlot*0.006; %#ok<NASGU>


    % Find size of plotting domain
    if flag_rescale_axis
        percent_larger = 0.1;
        axis_range = max_plotValues - min_plotValues;
        if (0==axis_range(1,1))
            axis_range(1,1) = 1/percent_larger;
        end
        if (0==axis_range(1,2))
            axis_range(1,2) = 1/percent_larger;
        end
        if dimension_of_points==3 && (0==axis_range(1,3))
            axis_range(1,3) = 1/percent_larger;
        end


        % Force the axis to be equal?
        if 1==0
            min_valuesInPlot = min(min_plotValues);
            max_valuesInPlot = max(max_plotValues);
        else
            min_valuesInPlot = min_plotValues;
            max_valuesInPlot = max_plotValues;

        end

        % Stretch the axes
        stretched_min_vertexValues = min_valuesInPlot - percent_larger.*axis_range;
        stretched_max_vertexValues = max_valuesInPlot + percent_larger.*axis_range;
        axesTogether = [stretched_min_vertexValues; stretched_max_vertexValues];
        newAxis = reshape(axesTogether, 1, []);
        axis(axesHandle,newAxis);

    end
    goodAxis = axis(axesHandle);

    % Check to see if hold is already on. If it is not, set a flag to turn it
    % off after this function is over so it doesn't affect future plotting
    flag_shut_hold_off = 0;
    if ~ishold(axesHandle)
        flag_shut_hold_off = 1;
        hold(axesHandle,'on');
    end

    grid(axesHandle,'on');

    % Plot the query path in blue dots
    plot(axesHandle,query_path(:,1),query_path(:,2),'b.-','Markersize',10,'LineWidth',3,'MarkerSize',20, 'DisplayName','Path');
    
    % Plot the zone segment in green
    h1 = fcn_Laps_plotZoneDefinition(segment_definition,LineSpec='g-',FigNum=figNum);
    set(h1{1},'Markersize',10,'DisplayName','Zone boundary');
    set(h1{2},'DisplayName','Zone direction');
    
    % Plot the results
    if ~isempty(distance)  % empty
        for ith_zone = 1:num_good_zones
            % Plot the zone
            data_to_plot = query_path(...
                zone_start_indices(ith_zone,1):zone_end_indices(ith_zone,1),:);
            h_fig = plot(axesHandle,data_to_plot(:,1),data_to_plot(:,2),'o-','Markersize',15,'Linewidth',3,'DisplayName',sprintf('Points in Zone, lap %.0f',ith_zone));
            color_value = get(h_fig,'Color'); %#ok<NASGU>
          

            
        end
    end
        
    legend(axesHandle);

    axis(axesHandle,goodAxis);
    axis(axesHandle,'equal');

    % Shut the hold off?
    if flag_shut_hold_off
        hold(axesHandle,'off');
    end
    
end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function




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

%% fcn_INTERNAL_printResults
function fcn_INTERNAL_printResults(distances,location,segment_number)
% Prints a table of the crossings found, for debugging
N_chars = 25;

% Print the header
header_1_str = sprintf('%s','Intersection #');
fixed_header_1_str = fcn_INTERNAL_padToWidth(header_1_str,N_chars);
header_2_str = sprintf('%s','s-coord along segment');
fixed_header_2_str = fcn_INTERNAL_padToWidth(header_2_str,N_chars);
header_3_str = sprintf('%s','Location X');
fixed_header_3_str = fcn_INTERNAL_padToWidth(header_3_str,N_chars);
header_4_str = sprintf('%s','Location Y');
fixed_header_4_str = fcn_INTERNAL_padToWidth(header_4_str,N_chars);
header_5_str = sprintf('%s','Path segment hit');
fixed_header_5_str = fcn_INTERNAL_padToWidth(header_5_str,N_chars);

fprintf(1,'\n\n%s %s %s %s %s\n',...
    fixed_header_1_str,...
    fixed_header_2_str,...
    fixed_header_3_str,...
    fixed_header_4_str,...
    fixed_header_5_str);

% Print the results
if ~isempty(distances)
    for ith_intersection =1:length(distances(:,1))
        results_1_str = sprintf('%.0d',ith_intersection);
        fixed_results_1_str = fcn_INTERNAL_padToWidth(results_1_str,N_chars);
        results_2_str = sprintf('%.2f',distances(ith_intersection,1));
        fixed_results_2_str = fcn_INTERNAL_padToWidth(results_2_str,N_chars);
        results_3_str = sprintf('%.2f',location(ith_intersection,1));
        fixed_results_3_str = fcn_INTERNAL_padToWidth(results_3_str,N_chars);
        results_4_str = sprintf('%.2f',location(ith_intersection,2));
        fixed_results_4_str = fcn_INTERNAL_padToWidth(results_4_str,N_chars);
        results_5_str = sprintf('%.0d',segment_number(ith_intersection));
        fixed_results_5_str = fcn_INTERNAL_padToWidth(results_5_str,N_chars);

        fprintf(1,'%s %s %s %s %s\n',...
            fixed_results_1_str,...
            fixed_results_2_str,...
            fixed_results_3_str,...
            fixed_results_4_str,...
            fixed_results_5_str);

    end % Ends for loop
else
    fprintf(1,'(no intersections detected)\n');
end % Ends check to see if isempty
end % Ends fcn_INTERNAL_printResults

%% fcn_INTERNAL_crossProduct
function result = fcn_INTERNAL_crossProduct(v,w)
% The cross product (its Z part) of each row of v with the same row of w
result = v(:,1).*w(:,2)-v(:,2).*w(:,1);
end % Ends fcn_INTERNAL_crossProduct

%% fcn_INTERNAL_padToWidth
function paddedText = fcn_INTERNAL_padToWidth(inputText, numCharacters)
% Cuts the text, or fills it with spaces, to exactly numCharacters, so the
% columns of a debug table line up
paddedText = sprintf('%-*s', numCharacters, inputText(1:min(end,numCharacters)));
end % Ends fcn_INTERNAL_padToWidth
