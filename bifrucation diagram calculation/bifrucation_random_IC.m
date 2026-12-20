
clear
clc

% ============================================================
% Extraction of local maxima for bifurcation-diagram analysis
%
% The time-series data are loaded for each parameter value.
% For each parameter value, one of 51 trajectories generated
% using different initial conditions is selected.
%
% The first 50,000 time steps are discarded as transient data.
% Local maxima are then extracted from the remaining trajectory,
% and the final 32 maxima are retained for the bifurcation diagram.
% ============================================================

load time.dat

global T_0

% Number of initial-condition realizations
N_IC = 51;

% Number of parameter values
N_param = 625;

% Number of local maxima retained
N_max = 46;

% Transient removal
N_transient = 50000;

% Parameter definition
T_02 = 15 + 0.0400*(0:N_param-1);

% ------------------------------------------------------------
% Loop over the different initial-condition realizations
% ------------------------------------------------------------

for i = 1:N_IC

    fprintf('Processing initial condition %d of %d\n', i, N_IC);

    % --------------------------------------------------------
    % Loop over the parameter values
    % --------------------------------------------------------

    for j = 1:N_param

        T_0 = T_02(j);

        % ----------------------------------------------------
        % Load the corresponding time-series data
        % ----------------------------------------------------

        filename = sprintf('xmplot_%d.dat', j);
        load(filename, '-ascii');

        % Select the trajectory corresponding to the
        % i-th initial-condition realization
        v = xmplot(i,:);

        % ----------------------------------------------------
        % Remove transient portion
        % ----------------------------------------------------

        vx1 = v(N_transient:end);

        % ----------------------------------------------------
        % Calculate local maxima
        % ----------------------------------------------------

        lmx = locmax(vx1);
        vx2 = vx1(lmx);

        % ----------------------------------------------------
        % Store the final N_max local maxima
        % ----------------------------------------------------

        bifx(j,:) = vx2(end-N_max+1:end);

    end

    % --------------------------------------------------------
    % Save bifurcation data for this initial condition
    % --------------------------------------------------------

    save(sprintf('bifx_%d.dat',i), 'bifx', '-ascii');

    % --------------------------------------------------------
    % Plot bifurcation diagram
    % --------------------------------------------------------

    figure(1)
    clf

    plot(T_02,bifx,'.')

    xlabel('T_0')
    ylabel('Local maxima of x')
    title(sprintf('Bifurcation diagram - Initial condition %d',i))
    grid on

end