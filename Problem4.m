% VTOL Project - Problem 4
% John C. Richards
% Effect of linear tip twist on rotor power vs thrust
%
% Uses: read_inputs, do_geom, do_bemt, calc_power
%
% NOTE: This script does NOT modify do_bemt or do_bemt_given_theta0.
%       It only uses anal_type = 1 (theta_0 given) to avoid CT-iteration
%       issues and then plots CPi, CP, k, FM versus the resulting CT.

clear; clc; close all;

%% ------------------------------------------------------------
%  Base rotor from input file
% -------------------------------------------------------------
input_file = 'rect.in.txt';
BASE = read_inputs(input_file);

% We want a 4-bladed rotor with solidity = 0.1.
% The rect.in file already has sigma = 0.1 for Nb = 2.
% If we just change Nb -> 4, solidity would double, so we
% halve the chord to keep sigma = 0.1.
chord_scale = BASE.Nb / 4;   % = 2/4 = 0.5
BASE.Nb = 4;
BASE.cr = BASE.cr * chord_scale;
BASE.ct = BASE.ct * chord_scale;

% Common options for Problem 4
BASE.tip_loss_option = 1;    % Prandtl tip loss ON
BASE.anal_type       = 1;    % theta_0 given (NO CT iteration)
BASE.twist_type      = 1;    % linear twist
BASE.Cd0             = 0.01; % drag polar: Cd = 0.01 + 0.025*alpha + 0.65*alpha^2
BASE.Cd1             = 0.025;
BASE.Cd2             = 0.65;

% We will sweep theta_0 to generate a range of CT values
theta0_list = linspace(1, 6, 10);   % degrees; gives CT roughly 0.001–0.01
NT  = numel(theta0_list);

% Tip-twist values (deg) for three linear twists
tip_twist_list = [0, -10, -20];     % 0°, -10°, -20°
NTW = numel(tip_twist_list);

% Storage arrays: (theta_0 index, twist case)
CT   = zeros(NT, NTW);
CPi  = zeros(NT, NTW);
CP   = zeros(NT, NTW);
Kval = zeros(NT, NTW);
FM   = zeros(NT, NTW);

%% ------------------------------------------------------------
%  Sweep theta_0 for each linear twist case
% -------------------------------------------------------------
for j = 1:NTW
    tip_tw = tip_twist_list(j);

    for i = 1:NT
        ROT = BASE;
        ROT.theta_0   = theta0_list(i);   % root pitch (deg)
        ROT.tip_twist = tip_tw;          % linear tip twist (deg at r=1)

        % Geometry + BEMT + power
        ROT = do_geom(ROT);
        ROT = do_bemt(ROT);      % uses anal_type = 1 (no CT iteration)
        ROT = calc_power(ROT);

        % Store results
        CT(i,j)   = ROT.CT;
        CPi(i,j)  = ROT.CPi;
        CP(i,j)   = ROT.CP;
        Kval(i,j) = ROT.K;
        FM(i,j)   = ROT.FM;
    end
end

% For nicer curves, sort data in CT for each twist case
CTs   = zeros(size(CT));
CPis  = zeros(size(CPi));
CPs   = zeros(size(CP));
Ksort = zeros(size(Kval));
FMsort= zeros(size(FM));

for j = 1:NTW
    [CTs(:,j), idx] = sort(CT(:,j));
    CPis(:,j)  = CPi(idx,j);
    CPs(:,j)   = CP(idx,j);
    Ksort(:,j) = Kval(idx,j);
    FMsort(:,j)= FM(idx,j);
end

%% ------------------------------------------------------------
%  Figure 4 – power and performance vs CT
% -------------------------------------------------------------
figure(1);

colors = {'b','r','m'};  % 0°, -10°, -20°

% (a) Induced CP vs CT
subplot(2,2,1); hold on;
for j = 1:NTW
    plot(CTs(:,j), CPis(:,j), colors{j}, 'LineWidth', 1.0);
end
xlabel('C_T'); ylabel('C_{Pi}');
title('Induced C_P vs. C_T');
xlim([0 0.01]);
% axis tight;  % optional
legend('Linear, 0 deg','Linear, -10 deg','Linear, -20 deg', ...
       'Location','NorthWest');
set(gca,'FontSize',10);

% (b) Total CP vs CT
subplot(2,2,2); hold on;
for j = 1:NTW
    plot(CTs(:,j), CPs(:,j), colors{j}, 'LineWidth', 1.0);
end
xlabel('C_T'); ylabel('C_P');
title('Total C_P vs. C_T');
xlim([0 0.01]);
set(gca,'FontSize',10);

% (c) Induced power factor k vs CT
subplot(2,2,3); hold on;
for j = 1:NTW
    plot(CTs(:,j), Ksort(:,j), colors{j}, 'LineWidth', 1.0);
end
xlabel('C_T'); ylabel('\kappa');
title('Induced power factor \kappa vs. C_T');
xlim([0 0.01]);
ylim([1.0 1.4]);   % to look like textbook figure
set(gca,'FontSize',10);

% (d) Figure of merit vs CT
subplot(2,2,4); hold on;
for j = 1:NTW
    plot(CTs(:,j), FMsort(:,j), colors{j}, 'LineWidth', 1.0);
end
xlabel('C_T'); ylabel('FM');
title('FM vs. C_T');
xlim([0 0.01]);
ylim([0.2 0.9]);   % similar range to sample Figure 4
set(gca,'FontSize',10);

sgtitle('Figure 4: Effect of linear tip twist on rotor power vs. thrust');
