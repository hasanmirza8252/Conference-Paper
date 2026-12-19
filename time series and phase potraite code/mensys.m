function A=mensys(t,Z)
x=Z(1);y=Z(2);
%fixed parameters
kn2=pi*pi   ; %k_n^2
cl2= 3566*3566; %cl^2       %Longitudinal wave velocity
kn4= pi*pi*pi*pi  ;%k_n^4   %wave number
F_0=1; rho= 2*10^-4;        
F0rHO=F_0/rho;% (F_0/rho)   %Transverse wave velocity
beta = 0.1;                 % viscus damping
lambda= 2.5434*10^3;        % Lambda is the dot product of cross-section area and Young's modulus

alpha =17*10^-6;            %linear thermal expansion coefficient
Omega= 192.767; %           %angular frequency 
f_n=0.1;                    %Fourier component of time independent magnetic field
phi=pi/48;                  %Phase shift
% driven Mathieu-Duffing oscillator 
% selected \Delta T_0 as control parameter
global T_0 
A=[y,-2*beta*y-kn2*(F0rHO-((2.1*lambda*alpha*T_0)/(2*rho))...
    - ((0.1*lambda*alpha*T_0)/(2*rho))*cos(2*Omega*t-2*phi))*x-(cl2/4)*kn4*x.^3+f_n*cos(Omega*t)];