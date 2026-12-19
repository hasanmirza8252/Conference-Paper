clear all
clc 

a = 0;
b = 100;    % t_end
M = 100000;

global T_0
for i = 1:51
    wx=-0.03+(0.0012)*(i-1);
    
    
    T_0=10;
   
    
    Za = [wx, 0];       % Initial condition: position, velocity

    [T, Z] = rks4('mensys', a, b, Za, M); 
    xx = Z(:,1); % displacement
    yy = Z(:,2); % velocity

    % Save numerical data in .dat format
 save(sprintf('xxplot_%d.dat', i), 'xx', '-ascii');
 save(sprintf('yyplot_%d.dat', i), 'yy', '-ascii');

% Plot time series (Optional)
figure(1)
plot(T, xx, 'b.-')
xlabel('Time (s)')
ylabel('x (Displacement)')
grid on
title(sprintf('Displacement Time Series for Iteration %d', i))
 saveas(gcf, sprintf('xxplot_%d.jpg', i)); % Save as JPG
 saveas(gcf, sprintf('xxplot_%d.fig', i)); % Save as JPG

figure(2)
plot(T, yy, 'r.-')
xlabel('Time (s)')
ylabel('y (Velocity)')
grid on
title(sprintf('Velocity Time Series for Iteration %d', i))
 saveas(gcf, sprintf('yyplot_%d.jpg', i)); % Save as JPG
  saveas(gcf, sprintf('yyplot_%d.fig', i)); % Save as JPG

pause(0.1) % Small delay to avoid excessive figure updates

    clear wx xx yy
end
% 
% save time.dat T -ascii
