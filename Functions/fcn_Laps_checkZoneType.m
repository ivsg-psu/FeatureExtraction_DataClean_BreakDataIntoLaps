function [flag_is_a_point_zone_type, new_zoneDefinition] = fcn_Laps_checkZoneType(zoneDefinition, stringLabel, figNumByPosition, options)
% fcn_Laps_checkZoneType
% Checks the type of zone, returns flag of 1 if a point zone, 0 if a
% segment zone, and in case of a 3D zone, returns the 2D zone equivalent
% (dropping the z-dimension)
%
% FORMAT:
%
%      [flag_is_a_point_zone_type, new_zoneDefinition] = ...
%      fcn_Laps_checkZoneType(zoneDefinition, stringLabel, (FigNum=figNum))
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
%      zoneDefinition: the zone being checked. See
%      fcn_Laps_breakDataIntoLapIndices for details.
%
%      stringLabel: a string naming the variable, used for reporting
%      mistakes
% 
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FigNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. 
%
% OUTPUTS:
%
%      flag_is_a_point_zone_type: 1 if it is a point zone, 0 otherwise.
%
%      new_zoneDefinition: the zone type in 2D (standard), in case user
%      gives it in 3D.
%
%
% DEPENDENCIES:
%
%      (none outside base MATLAB)
%
% EXAMPLES:
%
%     See the script: script_test_fcn_Laps_checkZoneType
%     for a full test suite.
%
% This function was written on 2022_07_23 by S. Brennan
% Questions or comments? sbrennan@psu.edu 
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2022_07_23 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_checkZoneType
%   % * Wrote the code originally
% 
% 2025_04_25 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_checkZoneType
%   % * Added global debugging options
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_checkZoneType
%   % * Cleanup of Debugging area codes
%   % * Turn on fast mode for Path calls
%
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_checkZoneType
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Changed optional inputs from positional arguments to Name=Value
%   %   % pairs, declared in a bare arguments block (names and defaults
%   %   % only). Clean break: positional optional inputs no longer work.
%   %   % Option names: FigNum
%   % * Fast mode is now FigNum=-1. Input checks are still gated by fast
%   %   % mode and MATLABFLAG_LAPS_FLAG_CHECK_INPUTS, as before
%   % * narginchk removed; the arguments block checks the input count
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_Laps_checkZoneType
%   % * Fixed bug where a point zone with a radius of 0, or with 0 points,
%   %   % was accepted. Both now give an error
%   % * Corrected the sizes in the error message (1x4, 1x5, 2x2, 2x3)
%   % * Inputs are checked with MATLAB's own functions, each error with
%   %   % its own ID, in place of fcn_DebugTools_checkInputsToFunctions
%   % * Added the template version line (function v1.2)
%   % * Optional inputs given by position, as before 2026_11_18, work
%   %   % again next to Name=Value. The same input given both ways is an
%   %   % error

% TO-DO:
%
% 2025_11_21 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_checkZoneType
%   % * (fill in items here)



% Declare the inputs. This block only names the inputs and sets the
% option defaults: it has no class, size, or validator checks, so it
% adds little time to each call. The real input checks are in the
% gated section below, which can be skipped with FigNum=-1 or with
% the MATLABFLAG_LAPS_FLAG_CHECK_INPUTS environment variable.
arguments
    zoneDefinition
    stringLabel
    figNumByPosition = [] % Older form: the optional inputs by position
    options.FigNum = [] % -1 for fast mode; nothing is plotted
end

% The older form gives the optional inputs by position. Put them into
% options, which is all the code below reads.
if ~isempty(figNumByPosition)
    if ~isempty(options.FigNum)
        error('Laps:checkZoneType:givenTwice', ...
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

        % NOTE: zone types are checked below
    end
end

% Does user want to show the plots?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed)
    temp = options.FigNum;
    if ~isempty(temp) % Did the user NOT give an empty figure number?
        figNum = temp; %#ok<NASGU>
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

% The checks are MATLAB's own, written out here: much faster than a general
% checking function, and no library is needed. They always run, also in
% fast mode, because the type of the zone is this function's result.
zoneSize = size(zoneDefinition);
flag_is_good_matrix = isnumeric(zoneDefinition) && ismatrix(zoneDefinition) && ~any(isnan(zoneDefinition(:)));

% A point zone is 1x4 or 1x5: [radius num_points X Y] or
% [radius num_points X Y Z], with a radius greater than zero and a whole
% number of points greater than zero
flag_is_a_point_zone = flag_is_good_matrix && zoneSize(1)==1 && any(zoneSize(2)==[4 5]) && ...
    zoneDefinition(1,1)>0 && zoneDefinition(1,2)>0 && zoneDefinition(1,2)==round(zoneDefinition(1,2));

% A segment zone is 2x2 or 2x3: [X_start Y_start; X_end Y_end], or the same
% with Z values
flag_is_a_segment_zone = flag_is_good_matrix && zoneSize(1)==2 && any(zoneSize(2)==[2 3]);

if flag_is_a_point_zone
    flag_is_a_point_zone_type = 1;

    % Set the zone values to limits of 2D
    new_zoneDefinition = zoneDefinition(1,1:4);
    if zoneSize(2)==5
        warning('backtrace','on');
        warning('The Laps code zone types do not yet support 3D zone definitions. The %s zone, specified as a 3D point, is being flattened into 2D by ignoring the z-axis value.', stringLabel);
    end

elseif flag_is_a_segment_zone
    flag_is_a_point_zone_type = 0;

    % Set the zone values to limits of 2D
    new_zoneDefinition = zoneDefinition(1:2,1:2);
    if zoneSize(2)==3
        warning('backtrace','on');
        warning('The Laps code zone types do not yet support 3D zone definitions. The %s zone, specified as a 3D point, is being flattened into 2D by ignoring the z-axis value.', stringLabel);
    end

else
    error('Laps:checkZoneType:badZone', 'The %s input must be a zone type: either a 1x4 or 1x5 variable in the case of a point zone, with a radius and a whole number of points that are both greater than zero, or a 2x2 or 2x3 variable in the case of a segment zone. Type ''help fcn_Laps_breakDataIntoLapIndices'' for more details.', stringLabel);
end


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
    
    % Nothing to plot        
    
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
