%% Practical - Data lab 
% testing solution from Roche and Druitt 2001
% "Theoretical model of Roche and Druitt (2001) for calculating the
% critical magma pressure for the onset of caldera collapse"

%% Tasks:
%%% 1:
% Does the collapse riterion depend on f=dV/V
% No, the collapse criterion calculated does not depend directly on f

%% Task 2: 
clear all; close all; clc; % emptying all variables, closing figures, and clearing command window 

% Calculating dPm with the given variables: 
% Equation variables 
% -------------------------------------------------------------------------
rho = 2700;                 % kg/m^3    Rock density 
g = 9.81;                   % m/s^2     Gravitational accelleration 
H = 5*10^3;                 % m         Roof-heigth 
D = 5*10^3;                 % m         Chamber diameter 

mu = tand(30);              % deg       Angle of friction  
theta = 80;                 % deg       Ring fault dip 

k = 0.6                     % -         constant

P1 = (rho*g*H)/2;           % Pa        Average lithostatic stress 
sigma_n = k*P1;             % Pa        Mean stress normal to plane of failure 
tau0 = 1*10^6;              % Pa        Rock cohesion 
tau_c = tau0+mu*sigma_n;    % Pa        Critical tau value (Mohr-Columb)
%--------------------------------------------------------------------------

% Equation modeified as A=B=D, and singeling out dPm (=rho*g*H-Pm)

dPm_1 = tau_c*(4*H)/D*(1-(H/(tand(theta)*D))+((rho*g*H)/tau_c)*((1/(2*tand(theta))-(H/(3*(tand(theta)^2)*D)))))


%% Task 3: 
% Exploring the effects of the model parameters
dPm = [];                       % initializing, making an empty array of the loop to fill;
D = linspace(2000, 10000, 100); % D values between 2000 and 10 000 m, in 100 steps 
R = H./D;                       % Calculating R values (aspect ratio

% Calculating dPm as a function of D
for i = 1:length(D);        % Looping throgh the elements in the D-array
    dPm(i) = tau_c*(4*H)/D(i)*(1-(H/(tand(theta)*D(i)))+((rho*g*H)/tau_c)*((1/(2*tand(theta))-(H/(3*(tand(theta)^2)*D(i))))))

end

figure(1)
plot(R, dPm)
title('\DeltaP_m as a function of H/D')
xlabel('R')
ylabel('\DeltaPm')


% %% Task 4
% % The effect of other parameters 
% 
% dPm = [];                       % initializing, making an empty array of the loop to fill;
% D = linspace(2000, 10000, 100); % D values between 2000 and 10 000 m, in 100 steps 
% R = H./D;                       % Calculating R values (aspect ratio
% 
% %% Varying ring fault dip theta
% % Varying theta: 60, 70 and 80 degrees 
% theta = linspace(60, 90, 4);
% 
% % Calculating dPm as a function of D
% for j = 1:length(theta)
%     for i = 1:length(D);        % Looping throgh the elements in the D-array
%         dPm(i, j) = tau_c*(4*H)/D(i)*(1-(H/(tand(theta(j))*D(i)))+((rho*g*H)/tau_c)*((1/(2*tand(theta(j)))-(H/(3*(tand(theta(j))^2)*D(i))))))
% 
%     end
% end 
% 
% figure(2)
% plot(R, dPm(:, 1))
% hold on                                     % Keeping previous plot 
% plot(R, dPm(:, 2))
% plot(R, dPm(:, 3))
% plot(R, dPm(:, 4))
% title('\DeltaP_m as a function of H/D')
% xlabel('R')
% ylabel('\DeltaPm')
% legend('\theta = 60', '\theta = 70', '\theta = 80', '\theta = 90')
% 
% 
% %% Varying cohesion tau0
% % varying between 0.1 and 10 MPa
% tau0 = linspace(0.1, 10, 4)*10^6;              % Pa        Rock cohesion 
% tau_c = tau0+mu.*sigma_n;                      % Pa        Critical tau value (Mohr-Columb)
% 
% % Calculating dPm as a function of D and tau0
% % tau0 is used through tau_c
% for j = 1:length(tau_c)
%     for i = 1:length(D);        % Looping throgh the elements in the D-array
%         dPm(i, j) = tau_c(j)*(4*H)/D(i)*(1-(H/(tand(theta)*D(i)))+((rho*g*H)/tau_c(j))*((1/(2*tand(theta))-(H/(3*(tand(theta)^2)*D(i))))))
% 
%     end
% end 
% 
% figure(3)
% plot(R, dPm(:, 1))
% hold on                                     % Keeping previous plot 
% plot(R, dPm(:, 2))
% plot(R, dPm(:, 3))
% plot(R, dPm(:, 4))
% title('\DeltaP_m as a function of H/D')
% xlabel('R')
% ylabel('\DeltaPm')
% legend('\tau_0 = 0.1 MPa', '\tau_0 = 3.4 MPa', '\tau_0 = 6.7 MPa', '\tau_0 = 10 MPa')
% 
% 
% %% Varying coefficient of internal friction mu
% % varying between 10 and 60 degrees
% mu = linspace(0.4, 0.8, 4);              % Coefficient of internal friction 
% tau_c = tau0+mu.*sigma_n;                % Pa        Critical tau value (Mohr-Columb)
% 
% % Calculating dPm as a function of D and mu
% % mu is applied through tau_c
% for j = 1:length(tau_c)
%     for i = 1:length(D);        % Looping throgh the elements in the D-array
%         dPm(i, j) = tau_c(j)*(4*H)/D(i)*(1-(H/(tand(theta)*D(i)))+((rho*g*H)/tau_c(j))*((1/(2*tand(theta))-(H/(3*(tand(theta)^2)*D(i))))))
% 
%     end
% end 
% 
% figure(4)
% plot(R, dPm(:, 1))
% hold on                                     % Keeping previous plot 
% plot(R, dPm(:, 2))
% plot(R, dPm(:, 3))
% plot(R, dPm(:, 4))
% title('\DeltaP_m as a function of H/D')
% xlabel('R')
% ylabel('\DeltaPm')
% legend('\mu = 0.1', '\mu = 3.4', '\mu = 6.7', '\mu = 10')

%% Task 4
% The effect of other parameters 
D = linspace(2000, 10000, 100); % D values between 2000 and 10 000 m, in 100 steps 
R = H./D;                       % Calculating R values (aspect ratio

%--------------------------------------------------------------------------
% Varying ring fault dip theta
% Varying theta: 60, 70 and 80 degrees 
theta = linspace(60, 90, 4);

% Calculating dPm as a function of D
for j = 1:length(theta)
    for i = 1:length(D);        % Looping throgh the elements in the D-array
        dPm_theta(i, j) = tau_c*(4*H)/D(i)*(1-(H/(tand(theta(j))*D(i)))+((rho*g*H)/tau_c)*((1/(2*tand(theta(j)))-(H/(3*(tand(theta(j))^2)*D(i))))))
    
    end
end 
%--------------------------------------------------------------------------

%--------------------------------------------------------------------------
% Varying cohesion tau0
% varying between 0.1 and 10 MPa
theta = 80;                                    % resetting theta to 80 deg

tau0 = linspace(0.1, 10, 4)*10^6;              % Pa        Rock cohesion 
tau_c = tau0+mu.*sigma_n;                      % Pa        Critical tau value (Mohr-Columb)

% Calculating dPm as a function of D and tau0
% tau0 is used through tau_c
for j = 1:length(tau_c)
    for i = 1:length(D);        % Looping throgh the elements in the D-array
        dPm_tau(i, j) = tau_c(j)*(4*H)/D(i)*(1-(H/(tand(theta)*D(i)))+((rho*g*H)/tau_c(j))*((1/(2*tand(theta))-(H/(3*(tand(theta)^2)*D(i))))))
    
    end
end 
%--------------------------------------------------------------------------

%--------------------------------------------------------------------------
% Varying coefficient of internal friction mu
% varying between 10 and 60 degrees
tau0 = 1*10^6;                           % resetting cohesion of 1 MPa

mu = linspace(0.4, 0.8, 4);              % Coefficient of internal friction 
tau_c = tau0+mu.*sigma_n;                % Pa        Critical tau value (Mohr-Columb)

% Calculating dPm as a function of D and mu
% mu is applied through tau_c
for j = 1:length(tau_c)
    for i = 1:length(D);        % Looping throgh the elements in the D-array
        dPm_mu(i, j) = tau_c(j)*(4*H)/D(i)*(1-(H/(tand(theta)*D(i)))+((rho*g*H)/tau_c(j))*((1/(2*tand(theta))-(H/(3*(tand(theta)^2)*D(i))))))
    
    end
end 
%--------------------------------------------------------------------------

% Plotting the various tests together:
figure(10)
sgtitle('\DeltaP_m as a function of H/D')


subplot(3,1,1) 
plot(R, dPm_theta(:, 1))
hold on                                     % Keeping previous plot 
plot(R, dPm_theta(:, 2))
plot(R, dPm_theta(:, 3))
plot(R, dPm_theta(:, 4))
title('With varying ring fault dip (\theta)')
xlabel('R')
ylabel('\DeltaPm')
legend('\theta = 60', '\theta = 70', '\theta = 80', '\theta = 90')


subplot(3,1,2)
plot(R, dPm_tau(:, 1))
hold on                                     % Keeping previous plot 
plot(R, dPm_tau(:, 2))
plot(R, dPm_tau(:, 3))
plot(R, dPm_tau(:, 4))
title('With varying cohesion (\tau_o)')
xlabel('R')
ylabel('\DeltaPm')
legend('\tau_0 = 0.1 MPa', '\tau_0 = 3.4 MPa', '\tau_0 = 6.7 MPa', '\tau_0 = 10 MPa')

subplot(3,1,3)
plot(R, dPm_mu(:, 1))
hold on                                     % Keeping previous plot 
plot(R, dPm_mu(:, 2))
plot(R, dPm_mu(:, 3))
plot(R, dPm_mu(:, 4))
title('With varying coefficient of internal friction (\mu)')
xlabel('R')
ylabel('\DeltaPm')
legend('\mu = 0.1', '\mu = 3.4', '\mu = 6.7', '\mu = 10')


%% Task 5
% Varying H
clc;
H = [2, 5, 10]*10^3;                % m     Roof thickness 
D = linspace(2000, 1000, 100);      % m     Chamber diameter 


% -------------------------------------------------------------------------
rho = 2700;                 % kg/m^3    Rock density 
g = 9.81;                   % m/s^2     Gravitational accelleration 

mu = tand(30);              % deg       Angle of friction  
theta = 80;                 % deg       Ring fault dip 

k = 0.6;                    % -         constant

P1 = (rho*g*H)/2;           % Pa        Average lithostatic stress 
sigma_n = k*P1;             % Pa        Mean stress normal to plane of failure 
tau0 = 1*10^6;              % Pa        Rock cohesion 
tau_c = tau0+mu*sigma_n;    % Pa        Critical tau value (Mohr-Columb)
%--------------------------------------------------------------------------
dPm_H = [];
% Looping over various D-values, as well as different H values 
for j = 1:length(H)
    for i = 1:length(D);        % Looping throgh the elements in the D-array
        R(i,j) = H(j)./D(i);                           %       Aspect ratio 
        
        % dPm_H(i, j) = tau_c*(4*H(j))/D(i)*(1-(H(j)/(tand(theta)*D(i)))+((rho*g*H(j))/tau_c)*((1/(2*tand(theta))-(H(j)/(3*(tand(theta)^2)*D(i))))));
        dPm_H(i,j) = tau_c*(4*H(j))/D(i)*(1-(H(j)/(tand(theta)*D(i)))+((rho*g*H(j))/tau_c)*((1/(2*tand(theta))-(H(j)/(3*(tand(theta)^2)*D(i))))))
     
    end
end 

figure(2)
plot(R(:,1), dPm_H(:, 1))
hold on                                    
plot(R(:, 2), dPm_H(:, 2))
plot(R(:, 3), dPm_H(:, 3))
title('\DeltaP_m as a function of R')
xlabel('R')
ylabel('\DeltaPm')
legend('H = 2000 m', 'H = 5000 m', 'H = 10 000 m')