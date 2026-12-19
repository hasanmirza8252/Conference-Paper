clear all
clc
load time.dat

global T_0

for i = 1:51
    i
    xmin=-0.03;xmax=0.03;
    wx=xmin+(xmax-xmin)*rand(1);
    wx3(i) = wx;
 
for j=1:500
    j
 T_0 = 15 + (0.0500)*(j-1);
  T_02(j) = T_0;
  
eval (['load xmplot_',int2str(j),'.dat -ascii']); %load time series 
eval (['v_m=xmplot_',int2str(j),';']);
v=v_m(i,:);
%calculation of local maximums of time series 
%vx=v(:,1); 
vx=v;
%figure(1)
%%%%%%%%%%%%%%%%%%%%%%%%
  %Local maxima for vx
%     subplot(2,1,1)
%     plot(time,vx)
%      title(num2str(i));
 	vx1 = vx(50000:max(size(vx)));
	lmx = locmax(vx1); % file local max: calculation position of local max of the tiem series 
 	vx2 = vx1(lmx); % local max of the time series 

   for jv = 0:31
 	bifx(j,jv+1) = vx2(max(size(vx2))-jv); 
   end
   
end   

save(sprintf('bifx_ %d.dat',i), 'bifx', '-ascii');

plot(T_02,bifx,'.')
xlabel('T_02')
ylabel('local max Vx')
title('Diagram of bifurcation')
grid
end

