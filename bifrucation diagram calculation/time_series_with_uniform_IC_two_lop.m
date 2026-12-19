clear all
clc 

a = 0;
b = 100;    % t_end
M = 100000;


global T_0
% \Delta T_0 range
for j=1:1000 
    j
 T_0 = 0 + (0.0400)*(j-1);
  T_02(j) = T_0;
  %random IC in between [-0.03, 0.03]
for i = 1:51
    i
    xmin=-0.03;xmax=0.03;
    wx=xmin+(xmax-xmin)*rand(1);
    wx3(i) = wx;
 
    Za = [wx, 0];       % Initial condition: position, velocity

    [T, Z] = rks4('mensys', a, b, Za, M); 
    xx = Z(:,1); % displacement
    yy = Z(:,2); % velocity
    
    xmplot(i,:)=xx;
    ymplot(i,:)=yy;

    

    %Optional: comment out plots to avoid 4000 figure updates
%     figure(1)
%     plot(T, xx, 'r.-')
%     xlabel('time')
%     ylabel('x')  
%     grid on
%     pause(1)
%     
%     figure(2)
%     plot(T, yy, 'b.-')
%     xlabel('time')
%     ylabel('y')
%     grid on
%     pause(0.1)

    clear xx yy
end
save(sprintf('xmplot_%d.dat', j), 'xmplot', '-ascii');
save(sprintf('ymplot_%d.dat', j), 'ymplot', '-ascii');
end

save time.dat T -ascii
