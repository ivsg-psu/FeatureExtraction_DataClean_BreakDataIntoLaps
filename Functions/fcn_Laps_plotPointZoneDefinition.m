function cellArrayOfPlotHandles = fcn_Laps_plotPointZoneDefinition(zoneDefinition, plotStyleByPosition, figNumByPosition, options)
% fcn_Laps_plotPointZoneDefinition
% Plots the point zone definition given by the input variable, zoneDefinition.
%
% Accepts as an optional second input standard plot style specifications,
% for example 'r-' for a red line.
%
% As optional third input, plots this in a user-specified figure. Returns
% the plot handle as the output.
%
% FORMAT:
%
%       cellArrayOfPlotHandles = fcn_Laps_plotPointZoneDefinition(zoneDefinition, (PlotStyle=plotStyle), (FigNum=figNum))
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
%      zoneDefinition: the definition of the zone as given in a point zone
%      style, namely:
%           [radius num_points X Y],
%      where X,Y denote the coordinates of the zone center, and radius is
%      the radius.
%
%      (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      PlotStyle: the standard plot specification style allowing line and
%      color, for example 'r-'. Type "help plot" for a listing of options.
%
%      FigNum: a figure number to plot into. If empty or omitted, plots
%      into the current figure (creating one if none exists). If set to
%      -1, input checking is skipped and the plot also goes into the
%      current figure.
%
% OUTPUTS:
%
%      cellArrayOfPlotHandles: a [2 x 1] cell array of handles: {1} is the
%      center marker (DisplayName 'Point zone center') and {2} is the
%      boundary circle (DisplayName 'Point zone boundary').
%
% DEPENDENCIES:
%
%      (none outside base MATLAB)
%
% EXAMPLES:
%
%       See the script: script_test_fcn_Laps_plotPointZoneDefinition.m for
%       a full test suite.
%
% This function was written on 2022_04_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2022_04_10 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_plotPointZoneDefinition
%   % * Wrote the code
% 
% 2022_04_12 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_plotPointZoneDefinition
%   % * Fixed minor bug with showing the arrowhead
% 
% 2022_07_23 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_plotPointZoneDefinition
%   % * Made argument list consistent with segment zone
%   % * Allow zone to be 2D or 3D
%   % * Fixed minor bug with arrow being different color than line segment
% 
% 2025_04_25 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_plotPointZoneDefinition
%   % * Added global debugging options
% 
% 2025_07_03 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_plotPointZoneDefinition
%   % * Cleanup of Debugging area codes
%   % * Turn on fast mode for Path calls
%
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In fcn_Laps_plotPointZoneDefinition
%   % * Fixed errors in comments
%   % * Standardized header comments into current convention
%   % * Variable renaming to avoid underscores
%   % * Changed output handles to a column cell array
%   % * Initialize a default output
%   % * When figNum is empty, omitted, or -1, now plots into the current
%   %   % figure instead of opening a new one (consistent with the other
%   %   % Laps plotting functions)
%   % * Added DisplayName labels to the center and boundary lines
%   % * Changed optional inputs from positional arguments to Name=Value
%   %   % pairs, declared in a bare arguments block (names and defaults
%   %   % only). Clean break: positional optional inputs no longer work.
%   %   % Option names: PlotStyle, FigNum
%   % * Fast mode is now FigNum=-1. Input checks are still gated by fast
%   %   % mode and MATLABFLAG_LAPS_FLAG_CHECK_INPUTS, as before
%   % * narginchk removed; the arguments block checks the input count
%
% 2026_12_27 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_Laps_plotPointZoneDefinition
%   % * Inputs are checked with MATLAB's own functions, each error with
%   %   % its own ID, in place of fcn_DebugTools_checkInputsToFunctions
%   % * Every plotting call is given its axes handle
%   % * Added the template version line (function v1.2)
%   % * Section titles and the end of the file are as in the template; no
%   %   % change to the code
%   % * Optional inputs given by position, as before 2026_11_18, work
%   %   % again next to Name=Value. The same input given both ways is an
%   %   % error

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
    zoneDefinition
    plotStyleByPosition = [] % Older form: the optional inputs by position
    figNumByPosition = []
    options.PlotStyle = [] % Line spec such as 'r-'; [] for default colors
    options.FigNum = []    % Figure to plot into; [] for current figure, -1 for fast mode
end

% The older form gives the optional inputs by position. Put them into
% options, which is all the code below reads.
% MATLAB accepts shortened option names, so it takes the old call
% (zone,'p',5), a star marker in figure 5, for PlotStyle=5. A plot style
% is never a number, so a number there is that old call. The old call
% (zone,'p',[]) cannot be told from PlotStyle=[], and plots in the default
% colors.
if isnumeric(options.PlotStyle) && ~isempty(options.PlotStyle)
    plotStyleByPosition = 'p';
    figNumByPosition = options.PlotStyle;
    options.PlotStyle = [];
end
if ~isempty(plotStyleByPosition)
    if ~isempty(options.PlotStyle)
        error('Laps:plotPointZoneDefinition:givenTwice', ...
            'The plot style is given twice: by position and as PlotStyle. Give it once.');
    end
    options.PlotStyle = plotStyleByPosition;
end
if ~isempty(figNumByPosition)
    if ~isempty(options.FigNum)
        error('Laps:plotPointZoneDefinition:givenTwice', ...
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

        % Check the zoneDefinition input, 4 or 5 columns, 1 row
        if ~isnumeric(zoneDefinition) || ~ismatrix(zoneDefinition) || size(zoneDefinition,1)~=1 || ...
                ~any(size(zoneDefinition,2)==[4 5]) || any(isnan(zoneDefinition))
            error('Laps:plotPointZoneDefinition:badZone', ...
                'zoneDefinition must be a 1 x 4 row [radius num_points X Y] or a 1 x 5 row [radius num_points X Y Z], with no NaN.');
        end

    end
end

% Check for plot style input
flag_plotStyle_is_specified = 0; % Set default flag value
temp = options.PlotStyle;
if ~isempty(temp)
    plotStyle = temp;
    flag_plotStyle_is_specified = 1;
end

% Does user want to show the plots?
figNum = [];
flag_do_plots = 1; % Always plot: this is a plotting function
if (0==flag_max_speed)
    temp = options.FigNum;
    if ~isempty(temp) % Did the user NOT give an empty figure number?
        figNum = temp;
        flag_do_plots = 1;
    end
end

% If no figure was given (or -1 was given), plot into the current figure
if isempty(figNum)
    temp_h = gcf;
    figNum = temp_h.Number;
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
cellArrayOfPlotHandles = cell(2,1); % Center, boundary. A 3rd (radius arrow) is added only if enabled below

% Do the plot
radius  = zoneDefinition(1,1);
Xcenter = zoneDefinition(1,3);
Ycenter = zoneDefinition(1,4);

angles = (0:0.01:2*pi)';
x_circle = Xcenter + radius * cos(angles);
y_circle = Ycenter + radius * sin(angles);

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
    dimension_of_points = 2;

    % Find size of plotting domain
    allPoints = [Xcenter Ycenter; x_circle y_circle];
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

    axis(axesHandle,'equal');

    % Plot the center point
    if flag_plotStyle_is_specified
        cellArrayOfPlotHandles{1,1} = plot(axesHandle,Xcenter,Ycenter,plotStyle,'Markersize',20,'DisplayName','Point zone center');
        set(cellArrayOfPlotHandles{1},'Marker','+');
    else
        cellArrayOfPlotHandles{1,1} = plot(axesHandle,Xcenter,Ycenter,'+','Markersize',20,'DisplayName','Point zone center');
        main_color = get(cellArrayOfPlotHandles{1},'Color');
    end

    % Plot the boundary circle
    if flag_plotStyle_is_specified
        cellArrayOfPlotHandles{2,1} = plot(axesHandle,x_circle,y_circle,plotStyle,'Linewidth',2,'Markersize',20,'DisplayName','Point zone boundary');
    else
        cellArrayOfPlotHandles{2,1} = plot(axesHandle,x_circle,y_circle,'-','color',main_color,'Linewidth',2,'DisplayName','Point zone boundary');
    end

    % Plot the radius arrow?
    if 1==0
        U = radius*cos(45*pi/180);
        V = radius*sin(45*pi/180);
        if flag_plotStyle_is_specified
            cellArrayOfPlotHandles{3,1} = quiver(axesHandle,Xcenter,Ycenter,U,V,0,plotStyle,'Linewidth',2,'Markersize',20,'ShowArrowHead','on','MaxHeadSize',2);
        else
            cellArrayOfPlotHandles{3,1} = quiver(axesHandle,Xcenter,Ycenter,U,V,0,'color',main_color,'Linewidth',2,'ShowArrowHead','on','MaxHeadSize',2);
        end
    end

    axis(axesHandle,goodAxis);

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

% (none)
