clear
clc

% ============================================================
% Generation of time series using randomly selected initial
% conditions for the nonlinear oscillator.
%
% The initial displacement is randomly selected from
% [-0.03, 0], while the initial velocity is set to zero.
%
% The resulting displacement and velocity time series are
% stored for subsequent bifurcation analysis.
% ============================================================
global T_0

a = 0;
b = 100;
M = 100000;

for j = 375:1000

    T_0 = 15 + 0.0400*(j-1);
    T_02(j) = T_0;

    % Random initial displacement in [-0.03, 0]
    wx = -0.03*rand(1);

    % Initial condition: [displacement, velocity]
    Za = [wx, 0];

    [T,Z] = rks4('mensys',a,b,Za,M);

    xx = Z(:,1);
    yy = Z(:,2);

    xmplot(j,:) = xx;
    ymplot(j,:) = yy;

    save(sprintf('xmplot_%d.dat',j),'xmplot','-ascii');
    save(sprintf('ymplot_%d.dat',j),'ymplot','-ascii');

end

save('time.dat','T','-ascii');