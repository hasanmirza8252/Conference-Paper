clear; clc;

a = 0;
b = 100;        % Final time
M = 100000;

global T_0
T_0 = 10;       % ✅ Fixed temperature

% ✅ Fixed initial condition
x0 = 0.03;      % choose any value (e.g. 0.01, 0.02, 0.03)
v0 = 0;

Za = [x0, v0];

% Solve system
[T, Z] = rks4('mensys', a, b, Za, M);

xx = Z(:,1);   % displacement
yy = Z(:,2);   % velocity

% ========================
% Save data
% ========================
% save('xx_fixedIC.dat', 'xx', '-ascii');
% save('yy_fixedIC.dat', 'yy', '-ascii');
% save('time.dat', 'T', '-ascii');

% ========================
% Plot displacement
% ========================
figure(1)
plot(T, xx, 'b-')
xlabel('Time (s)')
ylabel('Displacement (m)')
title(sprintf('Time Series with \DeltaT_0=21.52^{\circ}C', x0, T_0))
grid on
%saveas(gcf, 'xx_fixedIC.jpg');

%========================
%Plot velocity
%========================
figure(2)
plot(T, yy, 'r-')
xlabel('Time (s)')
ylabel('Velocity y')
title(sprintf('Velocity (x0 = %.3f, T_0 = %.2f)', x0, T_0))
grid on
