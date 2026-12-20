clear all
clc

for j=1:51
    j

%T_02(j) = T_0;

%finally load the bifurcation diagram and emerge them together

eval (['load bifx_T_',int2str(j),'.dat -ascii']); 
eval (['Bif_T0=bifx_T_',int2str(j),';']);

figure(1)
 j=325:1000
    j
 T_0 = 15 + (0.0400)*(j-1);
  T_02(j) = T_0;
plot(T_0,Bif_T0,'.')
hold on
xlabel('Initial condition')
ylabel('Local max ')
pause(1.5)
grid
end




