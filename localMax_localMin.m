% ===== Main Script =====
a = 0;              % Start time
b = 100;            % End time
M = 100000;         % Number of steps
% Initial condition: displacement and velocity
Za = [0.03, 0];    

global T_0 Omega
T_0 = 5;            % Base temperature

% Frequency range for simulation
ome_start = 29;     % Hz
ome_end = 35;       % Hz
step = 0.1;         % Step size in Hz
ome_list = ome_start:step:ome_end;

% Preallocate arrays
Amp = zeros(size(ome_list));
%Eq  = zeros(size(ome_list));

% ===== Frequency Loop =====
for j = 1:length(ome_list)
    ome = ome_list(j);
    Omega = 2*pi*ome;   % Convert Hz ? rad/s

    % Integrate system (your solver)
    [t, Z] = rks4('mensys', a, b, Za, M);
    xx = Z(:,1);  % Displacement
    
    % Take steady-state portion (last 200 points)
    steady_state = xx(end-50000:end-1);

    % ---- Local maxima and minima ----
    idx_max = locmax(steady_state);   % Local maxima
    idx_min = locmin(steady_state);   % Local minima
    
    if ~isempty(idx_max) && ~isempty(idx_min)
        max_avg = mean(steady_state(idx_max));   % Average of peaks
        min_avg = mean(steady_state(idx_min));   % Average of valleys
        
        % ---- Amplitude & Equilibrium ----
        Amp(j) = (max_avg - min_avg)/2;
        Eq(j)  = (max_avg + min_avg)/2;
    else
        Amp(j) = 0;
        Eq(j)  = mean(steady_state);
    end

    % Warm start for continuation
    Za = Z(end,:);  
    
    % ---- Debug Plot for one chosen frequency ----
    % if ome >= 29 && ome <= 30   % Example: show around 35 Hz
    %     figure
    %     plot(steady_state, 'k', 'LineWidth', 1.2); hold on
    %     plot(idx_max, steady_state(idx_max), 'ro', 'MarkerFaceColor', 'r')
    %     plot(idx_min, steady_state(idx_min), 'bo', 'MarkerFaceColor', 'b')
    %     xlabel('Sample index');
    %     ylabel('Displacement [m]');
    %     title(sprintf('Local maxima (red) & minima (blue) at %.2f Hz', ome));
    %     legend('Steady-state','Maxima','Minima');
    %     grid on
    % end
end

%====== Plots ======

%Amplitude vs Frequency
figure
plot(ome_list, Amp, 'b', 'LineWidth', 1.5)
xlabel('\Omega [Hz]', 'FontSize', 12)
ylabel('Amplitude [m]', 'FontSize', 12)
title('Frequency Response Curve (\DeltaT_0 = 5)', 'FontSize', 12)
grid on

% Equilibrium vs Frequency
figure
plot(ome_list, Eq, 'r', 'LineWidth', 1.5)
xlabel('\Omega [Hz]', 'FontSize', 12)
ylabel('Equilibrium Position [m]', 'FontSize', 12)
title('Equilibrium Position vs Frequency (\DeltaT_0 = 5)', 'FontSize', 12)
grid on
