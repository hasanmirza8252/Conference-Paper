clear; clc;

a = 0;
b = 100;        % Final time
M = 100000;

global T_0
T_0 = 39.9;     % Fixed temperature

% Fixed initial condition
x0 = 0.03;
v0 = 0;

Za = [x0, v0];

% ========================
% Solve system
% ========================
[T, Z] = rks4('mensys', a, b, Za, M);

xx = Z(:,1);    % Displacement
yy = Z(:,2);    % Velocity

% ========================
% Plot displacement
% ========================
figure(1)
plot(T, xx, 'b-')
xlabel('Time (s)')
ylabel('Displacement (m)')
title(sprintf('Time Series, \DeltaT_0 = %.2f ^\circC', T_0))
grid on

% ========================
% Phase portrait
% ========================
figure(2)
plot(xx, yy, 'b-', 'LineWidth', 1)
xlabel('Displacement, x')
ylabel('Velocity, \dot{x}')
title(sprintf('Phase Portrait, \DeltaT_0 = %.2f ^\\circC', T_0))
grid on
box on

