%% Problem 1 – Check BEMT code against ideal-rotor solution
%   Rectangular blade, solidity ≈ 0.1, CT = 0.008
%   Compare BEMT vs Ideal Rotor (correct ideal-twist solution)

clear; clc; close all;

% ---- 1) Choose input file for rectangular rotor ----
input_file = 'rect.in.txt';   

% ---- 2) Read inputs and build geometry ----
DATA = read_inputs(input_file);
DATA = do_geom(DATA);

% Force analysis type and CT for Problem 1:
DATA.anal_type = 2;       
DATA.CT_req    = 0.008;   

% ---- 3) Run BEMT for this case ----
DATA = do_bemt(DATA);
DATA = calc_power(DATA);

% ---- 4) Compute CORRECT exact ideal-twist solution ----
DATA = exact_ideal(DATA);

% Convenience variables
r_bemt   = DATA.r;
theta_b  = DATA.theta;
lambda_b = DATA.lambda;
dCTdr_b  = DATA.dCT ./ DATA.dr;
Cl_b     = DATA.Cl;

% Extract ideal distributions
r_ex      = DATA.exact_r;
theta_ex  = DATA.exact_theta;
lambda_ex = DATA.exact_lambda;
dCTdr_ex  = DATA.exact_dCTdr;        % <-- Correct thrust distribution
Cl_ex     = DATA.exact_Cl;

% Normalize pitch by tip pitch
theta_tip_ex = theta_ex(end);
theta_tip_b  = theta_b(end);

% ---- Plots ----
figure(1);

% 4a) Local pitch / twist
subplot(2,2,1);
plot(r_ex, theta_ex/theta_tip_ex, 'k-', 'LineWidth', 1.5); hold on;
plot(r_bemt, theta_b/theta_tip_b, 'ro', 'LineWidth', 1.4);
grid on;
xlabel('r/R'); ylabel('\theta / \theta_{tip}');
legend('Exact ideal','BEMT','Location','Best');
title('Local pitch angle / tip pitch');

% 4b) Inflow distribution
subplot(2,2,2);
plot(r_ex, lambda_ex, 'k-','LineWidth',1.5); hold on;
plot(r_bemt, lambda_b, 'ro','LineWidth',1.4);
grid on;
xlabel('r/R'); ylabel('\lambda_i');
legend('Exact ideal','BEMT','Location','Best');
title('Inflow distribution');

% 4c) Thrust distribution dCT/dr
subplot(2,2,3);
plot(r_ex, dCTdr_ex, 'k-','LineWidth',1.5); hold on;
plot(r_bemt, dCTdr_b, 'ro','LineWidth',1.4);
grid on;
xlabel('r/R'); ylabel('dC_T/dr');
legend('Exact ideal','BEMT','Location','Best');
title('Thrust distribution');

% 4d) Lift coefficient distribution
subplot(2,2,4);
plot(r_ex, Cl_ex, 'k-','LineWidth',1.5); hold on;
plot(r_bemt, Cl_b, 'ro','LineWidth',1.4);
grid on;
xlabel('r/R'); ylabel('C_l');
legend('Exact ideal','BEMT','Location','Best');
title('Lift coefficient distribution');

sgtitle('Problem 1: Ideal rotor – Exact vs BEMT');

% ---- Global outputs ----
disp('--- Problem 1 Global Outputs ---');
fprintf('CT    = %.5f\n', DATA.CT);
fprintf('CPi   = %.5f\n', DATA.CPi);
fprintf('CP0   = %.5f\n', DATA.CP0);
fprintf('CP    = %.5f\n', DATA.CP);
fprintf('K     = %.5f\n', DATA.K);
fprintf('FM    = %.5f\n', DATA.FM);


%% Problem 2 – Effect of tip loss (Fig. 3.18 style)
%   - Rectangular planform, NO twist
%   - Prandtl tip-loss model ON vs OFF
%   - NO profile drag (Cd0 = Cd1 = Cd2 = 0)
%   - For given solidity, show effect of tip loss on thrust distribution
%     (dCT/dr vs r/R)

clear; clc; close all;

% ---- 1) Choose input file for rectangular rotor ----
input_file = 'rect.in.txt';

% ---- 2) Read base inputs ----
DATA_base = read_inputs(input_file);

% Enforce Problem 2 specifics:
DATA_base.plan_type   = 1;      % rectangular
DATA_base.twist_type  = 1;      % linear-twist option, but tip_twist = 0 -> no twist
DATA_base.tip_twist   = 0.0;    % no spanwise twist
DATA_base.Cd0         = 0.0;    % no profile drag
DATA_base.Cd1         = 0.0;
DATA_base.Cd2         = 0.0;
DATA_base.anal_type   = 2;      % constant CT (iterate on theta_0)
DATA_base.CT_req      = 0.008;  % target CT

% ---- 3) Case A: NO tip loss ----
DATA_noTL                 = DATA_base;
DATA_noTL.tip_loss_option = 0;   % 0 = no tip-loss model
DATA_noTL                 = do_geom(DATA_noTL);
DATA_noTL                 = do_bemt(DATA_noTL);
DATA_noTL                 = calc_power(DATA_noTL);

r_noTL    = DATA_noTL.r;
dCTdr_no  = DATA_noTL.dCT ./ DATA_noTL.dr;

% ---- 4) Case B: WITH Prandtl tip loss ----
DATA_TL                 = DATA_base;
DATA_TL.tip_loss_option = 1;    % 1 = enable Prandtl tip-loss model
DATA_TL                 = do_geom(DATA_TL);
DATA_TL                 = do_bemt(DATA_TL);
DATA_TL                 = calc_power(DATA_TL);

r_TL    = DATA_TL.r;
dCTdr_TL= DATA_TL.dCT ./ DATA_TL.dr;

% ---- 5) Plot thrust distribution dCT/dr vs r/R ----
figure(2);
plot(r_noTL, dCTdr_no, 'k-',  'LineWidth', 1.5); hold on;
plot(r_TL,   dCTdr_TL, 'r--', 'LineWidth', 1.5);
grid on;
xlabel('r/R');
ylabel('dC_T/dr');
title('Problem 2: Effect of tip loss on thrust distribution');
legend('No tip losses', 'With Prandtl tip loss', 'Location','Best');

% ---- 6) Also show induced inflow lambda vs r/R ----
figure(3);
plot(DATA_noTL.r, DATA_noTL.lambda, 'k-',  'LineWidth', 1.5); hold on;
plot(DATA_TL.r,   DATA_TL.lambda,   'r--', 'LineWidth', 1.5);
grid on;
xlabel('r/R');
ylabel('\lambda_i');
title('Problem 2: Effect of tip loss on induced inflow');
legend('No tip losses', 'With Prandtl tip loss', 'Location','Best');

% CT check:
disp('--- Problem 2 Global Outputs ---');
fprintf('Target CT_req = %.5f\n', DATA_base.CT_req);
fprintf('No tip loss:  CT = %.5f\n', DATA_noTL.CT);
fprintf('With tip loss: CT = %.5f\n', DATA_TL.CT);


%% Problem 3 – Effect of linear tip twist (Figures 3A & 3B)
%   Figure 3A:
%     - Rectangular, solidity ~ 0.1, 2-bladed
%     - CT = 0.008
%     - No tip-loss, no profile drag
%     - Compare ideal twist vs linear tip twist (0, -10, -20 deg)
%   Figure 3B:
%     - Same geometry & CT
%     - With tip loss, Cd0 = 0.01 (Cd1 = Cd2 = 0)
%     - Linear tip twist (0, -10, -20 deg)

clear; clc; close all;

% ---- 1) Base geometry ----
input_file = 'rect.in.txt';
BASE = read_inputs(input_file);

% Force rectangular, 2-bladed, and known CT
BASE.plan_type  = 1;          % rectangular
BASE.Nb         = 2;
BASE.anal_type  = 2;          % CT given
BASE.CT_req     = 0.008;      % from partial solutions
BASE.twist_type = 1;          % linear twist
BASE.tip_twist  = 0.0;        % will override per case

% Geometry once, to get rotor_solidity, etc.
BASE = do_geom(BASE);

% ---- 2) Exact ideal-twist solution (for Figure 3A) ----
DATA_exact   = BASE;
DATA_exact   = exact_ideal(DATA_exact);  % fills exact_r, exact_lambda, exact_dCT, exact_Cl
r_ex         = DATA_exact.exact_r;
lambda_ex    = DATA_exact.exact_lambda;
dCTdr_ex     = DATA_exact.exact_dCT ./ DATA_exact.exact_dr;
Cl_ex        = DATA_exact.exact_Cl;
theta_tip_ex = DATA_exact.exact_theta(end);        % tip pitch (rad)
theta_ex_norm= DATA_exact.exact_theta / theta_tip_ex; 

% ---- 3) Linear tip twist cases (0, -10, -20 deg) – NO tip loss, NO drag ----
tip_twist_list_deg = [0, -10, -20];
nCases             = numel(tip_twist_list_deg);

results_A = cell(1, nCases);

for i = 1:nCases
    DATAi                 = BASE;
    DATAi.tip_twist       = tip_twist_list_deg(i);  % deg
    DATAi.tip_loss_option = 0;                      % no tip loss
    DATAi.Cd0             = 0.0;                    % no profile drag
    DATAi.Cd1             = 0.0;
    DATAi.Cd2             = 0.0;

    DATAi = do_geom(DATAi);
    DATAi = do_bemt(DATAi);      % iterates on theta_0 to hit CT_req
    DATAi = calc_power(DATAi);   % gives CPi etc.

    results_A{i} = DATAi;
end

% ---- 4) Plot Figure 3A-style distributions ----
figure(10); clf;
mk = {'ro-','bs-','gd-'};

% (a) Induced inflow lambda
subplot(2,2,1);
plot(r_ex, lambda_ex, 'k-', 'LineWidth', 1.5); hold on;
for i = 1:nCases
    DATAi = results_A{i};
    plot(DATAi.r, DATAi.lambda, mk{i}, 'LineWidth', 1.2);
end
grid on;
xlabel('r/R'); ylabel('\lambda_i');
title('Problem 3A: Induced inflow (no tip loss, no drag)');
legend_entries = [{'Ideal twist'}, ...
    arrayfun(@(x) sprintf('Linear, %d deg', x), tip_twist_list_deg, 'UniformOutput', false)];
legend(legend_entries{:}, 'Location','Best');

% (b) Thrust distribution dCT/dr
subplot(2,2,2);
plot(r_ex, dCTdr_ex, 'k-', 'LineWidth', 1.5); hold on;
for i = 1:nCases
    DATAi = results_A{i};
    plot(DATAi.r, DATAi.dCT ./ DATAi.dr, mk{i}, 'LineWidth', 1.2);
end
grid on;
xlabel('r/R'); ylabel('dC_T/dr');
title('Problem 3A: Thrust distribution');

% (c) Torque / induced power distribution dCPi/dr = lambda * dCT/dr
subplot(2,2,3);
plot(r_ex, lambda_ex .* dCTdr_ex, 'k-', 'LineWidth', 1.5); hold on;
for i = 1:nCases
    DATAi   = results_A{i};
    dCTdr_i = DATAi.dCT ./ DATAi.dr;
    dCPidr_i= DATAi.lambda .* dCTdr_i;
    plot(DATAi.r, dCPidr_i, mk{i}, 'LineWidth', 1.2);
end
grid on;
xlabel('r/R'); ylabel('dC_{Pi}/dr');
title('Problem 3A: Torque / induced power distribution');

% (d) Lift coefficient distribution Cl
subplot(2,2,4);
plot(r_ex, Cl_ex, 'k-', 'LineWidth', 1.5); hold on;
for i = 1:nCases
    DATAi = results_A{i};
    plot(DATAi.r, DATAi.Cl, mk{i}, 'LineWidth', 1.2);
end
grid on;
xlabel('r/R'); ylabel('C_l');
title('Problem 3A: Lift coefficient distribution');

sgtitle('Problem 3A: Linear tip twist vs ideal twist (no tip loss, no drag)');

% ---- 5) Linear tip twist with tip loss and Cd0 = 0.01 (Figure 3B) ----
results_B = cell(1, nCases);

for i = 1:nCases
    DATAi                 = BASE;
    DATAi.tip_twist       = tip_twist_list_deg(i);
    DATAi.tip_loss_option = 1;      % with tip loss
    DATAi.Cd0             = 0.01;   % profile drag only via Cd0
    DATAi.Cd1             = 0.0;
    DATAi.Cd2             = 0.0;

    DATAi = do_geom(DATAi);
    DATAi = do_bemt(DATAi);
    DATAi = calc_power(DATAi);

    results_B{i} = DATAi;
end

% ---- 6) Plot Figure 3B-style distributions ----
figure(11); clf;

% (a) Induced inflow lambda
subplot(2,2,1); hold on;
for i = 1:nCases
    DATAi = results_B{i};
    plot(DATAi.r, DATAi.lambda, mk{i}, 'LineWidth', 1.2);
end
grid on;
xlabel('r/R'); ylabel('\lambda_i');
title('Problem 3B: Induced inflow (tip loss, C_{d0}=0.01)');
legend(arrayfun(@(x) sprintf('Linear, %d deg', x), tip_twist_list_deg, 'UniformOutput', false), ...
       'Location','Best');

% (b) Thrust distribution dCT/dr
subplot(2,2,2); hold on;
for i = 1:nCases
    DATAi = results_B{i};
    plot(DATAi.r, DATAi.dCT ./ DATAi.dr, mk{i}, 'LineWidth', 1.2);
end
grid on;
xlabel('r/R'); ylabel('dC_T/dr');
title('Problem 3B: Thrust distribution');

% (c) Torque / induced power distribution dCPi/dr
subplot(2,2,3); hold on;
for i = 1:nCases
    DATAi   = results_B{i};
    dCTdr_i = DATAi.dCT ./ DATAi.dr;
    dCPidr_i= DATAi.lambda .* dCTdr_i;
    plot(DATAi.r, dCPidr_i, mk{i}, 'LineWidth', 1.2);
end
grid on;
xlabel('r/R'); ylabel('dC_{Pi}/dr');
title('Problem 3B: Torque / induced power distribution');

% (d) Lift coefficient distribution Cl
subplot(2,2,4); hold on;
for i = 1:nCases
    DATAi = results_B{i};
    plot(DATAi.r, DATAi.Cl, mk{i}, 'LineWidth', 1.2);
end
grid on;
xlabel('r/R'); ylabel('C_l');
title('Problem 3B: Lift coefficient distribution');

sgtitle('Problem 3B: Linear tip twist (tip loss, C_{d0}=0.01)');

% ---- 7) CT check ----
disp('--- Problem 3 Global CT check ---');
fprintf('Target CT_req = %.5f\n', BASE.CT_req);
for i = 1:nCases
    fprintf('3A: tip twist %3d deg, CT = %.5f\n', ...
        tip_twist_list_deg(i), results_A{i}.CT);
end
for i = 1:nCases
    fprintf('3B: tip twist %3d deg, CT = %.5f\n', ...
        tip_twist_list_deg(i), results_B{i}.CT);
end


%% Problem 4 – Power vs Thrust for different linear tip twists (Figure 4)
%   - Rectangular planform, solidity ~ 0.1
%   - 4-bladed rotor
%   - With Prandtl tip-loss model
%   - Full profile drag:
%         Cd = 0.01 + 0.025*alpha + 0.65*alpha^2
%   - Linear tip twist: 0, -10, -20 deg
%   - Sweep CT and plot:
%       * CPi vs CT
%       * CP  vs CT
%       * kappa (= CPi / CP_ideal) vs CT
%       * FM vs CT

clear; clc; close all;

% ---- 1) Base geometry from input file ----
input_file = 'rect.in.txt';
BASE = read_inputs(input_file);

% Enforce Problem 4 specifics
BASE.plan_type       = 1;     % rectangular
BASE.Nb              = 4;     % 4-bladed
BASE.twist_type      = 1;     % linear twist
BASE.tip_loss_option = 1;     % use Prandtl tip-loss model
BASE.anal_type       = 2;     % CT given (iterate on theta_0)

% Full drag polar coefficients:
BASE.Cd0 = 0.01;
BASE.Cd1 = 0.025;
BASE.Cd2 = 0.65;

BASE = do_geom(BASE);

% ---- 2) Define CT sweep ----
CT_list = 0.002 : 0.001 : 0.010;
nCT     = numel(CT_list);

% ---- 3) Define linear tip-twist cases (deg) ----
tip_twist_list_deg = [0, -10, -20];
nTwist             = numel(tip_twist_list_deg);

% Preallocate arrays: (nCT x nTwist)
CT_out   = zeros(nCT, nTwist);
CPi_out  = zeros(nCT, nTwist);
CP_out   = zeros(nCT, nTwist);
K_out    = zeros(nCT, nTwist);
FM_out   = zeros(nCT, nTwist);

% ---- 4) Loop over twist cases and CT values ----
for j = 1:nTwist
    tip_twist_deg = tip_twist_list_deg(j);

    for i = 1:nCT
        DATA = BASE;                    % start from base each time

        DATA.tip_twist = tip_twist_deg; % set this twist case
        DATA.CT_req    = CT_list(i);    % target CT for this point

        % Rebuild geometry (twist distribution depends on tip_twist)
        DATA = do_geom(DATA);

        % Run BEMT + power calc
        DATA = do_bemt(DATA);           % iterates on theta_0 to match CT_req
        DATA = calc_power(DATA);

        % Store outputs (use actual CT from solution)
        CT_out(i,j)  = DATA.CT;
        CPi_out(i,j) = DATA.CPi;
        CP_out(i,j)  = DATA.CP;
        K_out(i,j)   = DATA.K;
        FM_out(i,j)  = DATA.FM;
    end
end

% ---- 5) Plot CPi vs CT, CP vs CT, K vs CT, FM vs CT ----
figure(20); clf;

mk = {'ro-','bs-','gd-'};   % markers/colors per twist case
twist_labels = arrayfun(@(x) sprintf('Linear, %d deg', x), ...
                        tip_twist_list_deg, 'UniformOutput', false);

% (a) CPi vs CT
subplot(2,2,1); hold on;
for j = 1:nTwist
    plot(CT_out(:,j), CPi_out(:,j), mk{j}, 'LineWidth', 1.2);
end
grid on;
xlabel('C_T'); ylabel('C_{Pi}');
title('Induced C_P vs C_T');
legend(twist_labels{:}, 'Location','NorthWest');

% (b) CP vs CT
subplot(2,2,2); hold on;
for j = 1:nTwist
    plot(CT_out(:,j), CP_out(:,j), mk{j}, 'LineWidth', 1.2);
end
grid on;
xlabel('C_T'); ylabel('C_P');
title('Total C_P vs C_T');

% (c) kappa = CPi / CP_ideal vs CT
subplot(2,2,3); hold on;
for j = 1:nTwist
    plot(CT_out(:,j), K_out(:,j), mk{j}, 'LineWidth', 1.2);
end
grid on;
xlabel('C_T'); ylabel('\kappa');
title('Induced power factor \kappa vs C_T');

% (d) FM vs CT
subplot(2,2,4); hold on;
for j = 1:nTwist
    plot(CT_out(:,j), FM_out(:,j), mk{j}, 'LineWidth', 1.2);
end
grid on;
xlabel('C_T'); ylabel('FM');
title('Figure of merit vs C_T');

sgtitle('Problem 4: Effect of linear tip twist on rotor power vs thrust');

% ---- 6) Quick printout ----
disp('--- Problem 4 Summary (sample points) ---');
for j = 1:nTwist
    fprintf('Tip twist %3d deg:\n', tip_twist_list_deg(j));
    for i = 1:nCT
        fprintf('  CT = %.4f,  CP = %.4e,  CPi = %.4e,  K = %.3f,  FM = %.3f\n', ...
            CT_out(i,j), CP_out(i,j), CPi_out(i,j), K_out(i,j), FM_out(i,j));
    end
end


%% Problem 5 – Effect of blade taper at same thrust-weighted solidity (Figure 5)
%   - Effect of linear taper with thrust-weighted solidity maintained
%   - 2-bladed rotor
%   - With tip-loss model and full drag polar:
%         Cd = 0.01 + 0.025*alpha + 0.65*alpha^2
%   - Compare:
%        * No taper      (ct/cr = 1.0)
%        * Taper 1:2     (ct/cr = 0.5)
%        * Taper 1:3     (ct/cr = 1/3)
%   - Spanwise distributions (lambda, dCT/dr, torque, Cl)
%   - Then twist scan on tapered blades to see FM trends

clear; clc; close all;

% ---- 1) Base rectangular rotor ----
input_file = 'rect.in.txt';
BASE = read_inputs(input_file);

% Force rectangular, 2-blade, typical CT, etc.
BASE.plan_type       = 1;     % rectangular
BASE.Nb              = 2;     % 2-bladed
BASE.twist_type      = 1;     % linear twist
BASE.tip_loss_option = 1;     % with Prandtl tip-loss model
BASE.anal_type       = 2;     % CT given (iterate on theta_0)
BASE.CT_req          = 0.008; % typical CT
BASE.Cd0             = 0.01;
BASE.Cd1             = 0.025;
BASE.Cd2             = 0.65;

% Choose a single tip twist for main taper comparison
BASE.tip_twist = -10;         % deg, same for all tapers first

% Build geometry for base rectangular rotor and get target solidity
BASE = do_geom(BASE);
sigma_target = BASE.rotor_solidity;

fprintf('Problem 5: target rotor solidity = %.4f\n', sigma_target);

% ---- 2) Define taper ratios ----
taper_ratios = [1.0, 0.5, 1/3];         % ct/cr values
taper_labels = {'No taper','Taper 1:2','Taper 1:3'};
nTaper       = numel(taper_ratios);

results_taper = cell(1, nTaper);

% ---- 3) Loop over taper ratios, rescale chord to keep solidity fixed ----
for k = 1:nTaper
    TR      = taper_ratios(k);       % ct/cr
    DATA    = BASE;                  % start from base
    DATA.plan_type = 2;              % tapered

    % Initial guess: root chord from base, tip chord = TR * cr
    DATA.cr = BASE.cr;
    DATA.ct = TR * DATA.cr;

    % Compute solidity for this guess
    DATA = do_geom(DATA);
    sigma_current = DATA.rotor_solidity;

    % Scale chord to match target rotor solidity
    scale_factor = sigma_target / sigma_current;
    DATA.cr = DATA.cr * scale_factor;
    DATA.ct = DATA.ct * scale_factor;

    % Rebuild geometry with scaled chords
    DATA = do_geom(DATA);

    % Double-check solidity
    fprintf('  %s: TR=%.3f, sigma=%.4f\n', taper_labels{k}, TR, DATA.rotor_solidity);

    % Solve for CT_req and power
    DATA.CT_req = BASE.CT_req;
    DATA        = do_bemt(DATA);
    DATA        = calc_power(DATA);

    results_taper{k} = DATA;
end

% ---- 4) Plot spanwise distributions for the taper ratios ----
figure(30); clf;
mk = {'k-','r--','b-.'};

% (a) Induced inflow lambda_i vs r/R
subplot(2,2,1); hold on;
for k = 1:nTaper
    DATA = results_taper{k};
    plot(DATA.r, DATA.lambda, mk{k}, 'LineWidth', 1.5);
end
grid on;
xlabel('r/R');
ylabel('\lambda_i');
title('Problem 5: Induced inflow');
legend(taper_labels, 'Location','Best');

% (b) Thrust distribution dCT/dr
subplot(2,2,2); hold on;
for k = 1:nTaper
    DATA = results_taper{k};
    plot(DATA.r, DATA.dCT ./ DATA.dr, mk{k}, 'LineWidth', 1.5);
end
grid on;
xlabel('r/R');
ylabel('dC_T/dr');
title('Problem 5: Thrust distribution');

% (c) Torque / induced power distribution (lambda * dCT/dr)
subplot(2,2,3); hold on;
for k = 1:nTaper
    DATA    = results_taper{k};
    dCTdr   = DATA.dCT ./ DATA.dr;
    dCPidr  = DATA.lambda .* dCTdr;
    plot(DATA.r, dCPidr, mk{k}, 'LineWidth', 1.5);
end
grid on;
xlabel('r/R');
ylabel('dC_{Pi}/dr');
title('Problem 5: Torque / induced power distribution');

% (d) Lift coefficient distribution Cl
subplot(2,2,4); hold on;
for k = 1:nTaper
    DATA = results_taper{k};
    plot(DATA.r, DATA.Cl, mk{k}, 'LineWidth', 1.5);
end
grid on;
xlabel('r/R');
ylabel('C_l');
title('Problem 5: Lift coefficient distribution');

sgtitle('Problem 5: Effect of taper at same thrust-weighted solidity');

% Global performance metrics
disp('--- Problem 5: Global metrics per taper (constant tip twist) ---');
for k = 1:nTaper
    DATA = results_taper{k};
    fprintf('%-10s: CT = %.5f, CP = %.5f, CPi = %.5f, FM = %.3f\n', ...
        taper_labels{k}, DATA.CT, DATA.CP, DATA.CPi, DATA.FM);
end

%% Problem 5 (Part 2) – Twist scan on tapered blades to find high-FM combos

tip_twist_scan = [0, -10, -20];   % deg
taper_indices  = [2, 3];          % Taper 1:2 and 1:3 (skip no-taper here)

fprintf('\n--- Problem 5: Twist scan for tapered blades ---\n');
for idx = 1:numel(taper_indices)
    k_taper   = taper_indices(idx);
    TR        = taper_ratios(k_taper);
    label_tap = taper_labels{k_taper};   % <-- fixed line

    fprintf('\nTaper case: %s (TR = %.3f)\n', label_tap, TR);
    for t = 1:numel(tip_twist_scan)
        DATA = BASE;
        DATA.plan_type       = 2;
        DATA.tip_loss_option = 1;
        DATA.anal_type       = 2;
        DATA.CT_req          = BASE.CT_req;
        DATA.Cd0             = BASE.Cd0;
        DATA.Cd1             = BASE.Cd1;
        DATA.Cd2             = BASE.Cd2;

        % Scale chord for this taper to keep solidity fixed
        DATA.cr = BASE.cr;
        DATA.ct = TR * DATA.cr;
        DATA    = do_geom(DATA);
        sigma_current = DATA.rotor_solidity;
        scale_factor  = sigma_target / sigma_current;
        DATA.cr = DATA.cr * scale_factor;
        DATA.ct = DATA.ct * scale_factor;
        DATA    = do_geom(DATA);

        % Assign this tip twist
        DATA.tip_twist  = tip_twist_scan(t);
        DATA.twist_type = 1;

        % Run BEMT + power
        DATA = do_bemt(DATA);
        DATA = calc_power(DATA);

        fprintf('  tip_twist = %4d deg -> CT = %.5f, FM = %.3f, CP = %.5f\n', ...
            tip_twist_scan(t), DATA.CT, DATA.FM, DATA.CP);
    end
end



%% Local functions
% ========================================================================
% Everything below here are the checkpoint assignment functions
% ========================================================================

function ROTOR = read_inputs(input_file)
% READ_INPUTS  Load rotor input file 

fid = fopen(input_file,'rt');
if fid == -1
    error(['Cannot open ', input_file]);
end

frewind(fid);

field_list = { ...
    'R','Nb','Nseg','plan_type','cr','ct','twist_type','tip_twist', ...
    'Cd0','Cd1','Cd2','Cla','tip_loss_option','anal_type', ...
    'theta_0_start','theta_0_step','theta_0_end', ...
    'CT_req_start','CT_req_step','CT_req_end'};

for k = 1:length(field_list)
    ROTOR.(field_list{k}) = fscanf(fid, '%f', 1);
    fgetl(fid);
end

fclose(fid);

% Course restriction: only use the "start" values
ROTOR.theta_0 = ROTOR.theta_0_start;
ROTOR.CT_req  = ROTOR.CT_req_start;

% Optional safety check
if ROTOR.twist_type == 2 && ROTOR.anal_type == 1
    error('Ideal twist not implemented for given theta_0');
end

end


function DATA = do_geom(DATA)
% DO_GEOM  Set up radial grid, chord, solidity, and twist

% radial discretization (non-dimensional radius r = y/R)
DATA.dr = 1 / DATA.Nseg;
DATA.r  = (DATA.dr/2) : DATA.dr : (1 - DATA.dr/2);  % center of each segment
DATA.y  = DATA.r * DATA.R;                          % dimensional radial locations

% ----- chord distribution -----
% plan_type: 1 = rectangular, 2 = linearly tapered
if DATA.plan_type == 1
    % rectangular planform
    DATA.chord = DATA.cr * ones(size(DATA.r));
elseif DATA.plan_type == 2
    % linear taper from cr at root to ct at tip
    DATA.chord = DATA.cr + (DATA.ct - DATA.cr) * DATA.r;
else
    error('plan_type must be 1 (rectangular) or 2 (tapered)');
end

% ----- section solidity and overall rotor solidity -----
DATA.solidity        = DATA.Nb .* DATA.chord ./ (pi * DATA.R);  % local sigma(r)
DATA.rotor_solidity  = sum(DATA.solidity .* DATA.dr);           % rotor-average sigma

% ----- twist distribution -----
% twist_type: 1 = linear twist; 2 = ideal twist (not implemented here)
if DATA.twist_type == 1
    % linear twist: 0 at root, tip_twist at tip (still in deg)
    DATA.twist = DATA.tip_twist .* (DATA.y ./ DATA.R);
elseif DATA.twist_type == 2
    error('Ideal twist not implemented in do_geom (use exact_ideal instead)');
else
    error('Twist type can only be 1 or 2');
end

end


function DATA = do_bemt(DATA)
% DO_BEMT  Wrapper to run BEMT for either:
% anal_type = 1: given theta_0
% anal_type = 2: given CT_req (iterates on theta_0)

if DATA.anal_type == 1      % theta_0 given
    DATA = do_bemt_given_theta0(DATA);

elseif DATA.anal_type == 2  % CT given
    if DATA.twist_type == 1
        % linear twist, given CT
        CT_err = 100;
        Cla    = DATA.Cla * 180/pi;  % convert to per radian

        % Initial guess for theta_0 (deg), from notes
        DATA.theta_0 = 6 * DATA.CT_req * 180 / (DATA.rotor_solidity * Cla * pi);

        while abs(CT_err) >= 1e-6
            DATA = do_bemt_given_theta0(DATA);

            CT_out = DATA.CT;
            CT_err = DATA.CT_req - CT_out;

            % Newton-like update for theta_0 (deg)
            theta_0 = DATA.theta_0 + ...
                      6*180*CT_err/(DATA.rotor_solidity*Cla*pi);

            DATA.theta_0 = real(theta_0);  % keep it real
        end

    elseif DATA.twist_type == 2
        % ideal twist, given CT (if you decide to implement)
        DATA = do_bemt_given_theta0(DATA);
        DATA = exact_ideal(DATA);

    else
        error('Twist Type has to be either 1 or 2');
    end

else
    error('Analysis Type has to be either 1 or 2');
end

end


function DATA = do_bemt_given_theta0(DATA)
% DO_BEMT_GIVEN_THETA0
% Runs BEMT for a given collective pitch theta_0 (in degrees).

% Total pitch distribution (deg → rad)
DATA.theta = (DATA.theta_0 + DATA.twist) * pi/180;

% Lift curve slope: convert from input to Cla used in formulas (per rad)
Cla = DATA.Cla * 180/pi; 

% ---- Initial solution with tip-loss OFF (F = 1) ----
DATA.F = ones(1, DATA.Nseg);

DATA.lambda = (DATA.solidity .* Cla ./ 16) .* ...
              ( sqrt(1 + (32 .* DATA.theta .* DATA.r) ./ (DATA.solidity .* Cla)) - 1 );

DATA.phi = DATA.lambda ./ DATA.r;   % inflow angle

% ---- Tip-loss iteration (if enabled) ----
if DATA.tip_loss_option == 1
    lambda_err  = 100;
    lambda_prev = DATA.lambda;

    while lambda_err >= 1e-3
        f      = (DATA.Nb/2) .* (1 - DATA.r) ./ (DATA.r .* sin(DATA.phi));
        DATA.F = (2/pi) * acos( exp(-f) );

        % Numerical safety: avoid exactly zero F
        DATA.F(DATA.F < 1e-3) = 1e-3;

        DATA.lambda = (DATA.solidity .* Cla ./ (16 .* DATA.F)) .* ...
            ( sqrt(1 + (32 .* DATA.F .* DATA.theta .* DATA.r) ./ (DATA.solidity .* Cla)) - 1 );

        DATA.lambda = real(DATA.lambda);   % avoid imaginary values
        DATA.phi    = DATA.lambda ./ DATA.r;

        lambda_err  = max( abs(DATA.lambda - lambda_prev) );
        lambda_prev = DATA.lambda;
    end
end

% ---- Elemental / total thrust, alpha, and Cl ----
DATA.dCT   = 0.5 .* DATA.solidity .* Cla .* (DATA.theta - DATA.phi) .* (DATA.r.^2);
DATA.CT    = sum(DATA.dCT .* DATA.dr);

DATA.alpha = DATA.theta - DATA.phi;   % radians
DATA.Cl    = Cla .* DATA.alpha;       % Cl distribution

end


function DATA = exact_ideal(DATA)
% EXACT_IDEAL  Closed-form “exact” solution for ideal twist, used for comparison

N      = 200;                 % number of segments for exact solution
dr     = 1 / N;
r      = 0.5*dr : dr : 1;
sigma  = DATA.rotor_solidity;
CTreq  = DATA.CT_req;
Cla    = 2*pi;                % classical thin-airfoil slope (per rad)

theta_tip = 4*CTreq/(sigma*Cla) + sqrt(CTreq/2);
theta     = theta_tip ./ r;

lambda = (sigma*Cla/16) .* (sqrt(1 + 32*theta.*r/(sigma*Cla)) - 1);
dCT    = (sigma*Cla/2) .* (theta .* (r.^2) - lambda .* r) * dr;
CT     = sum(dCT);
alpha_tip = theta_tip - lambda(1);
Cl        = Cla .* (alpha_tip ./ r);

DATA.exact_dr     = dr;
DATA.exact_r      = r;
DATA.exact_theta  = theta;
DATA.exact_lambda = lambda;
DATA.exact_dCT    = dCT;
DATA.exact_CT     = CT;
DATA.exact_Cl     = Cl;

end


function DATA = calc_power(DATA)
% CALC_POWER  Compute induced/profile/total power and figure of merit

% Induced power
DATA.dCPi = DATA.lambda .* DATA.dCT;   % elemental induced power coeff.
DATA.CPi  = sum(DATA.dCPi);            % total induced power coeff.

% Profile power: Cd(α)
DATA.Cd   = DATA.Cd0 + DATA.Cd1.*DATA.alpha + DATA.Cd2.*(DATA.alpha.^2);

% Elemental profile power coefficient:
% dCP0 = 1/2 * sigma(r) * Cd * (r/R)^3 * dr   (using local solidity)
DATA.dCP0 = 0.5 .* DATA.solidity .* DATA.Cd .* (DATA.r.^3) .* DATA.dr;

% Total profile power coefficient
DATA.CP0  = sum(DATA.dCP0);

% Ideal power coefficient (momentum theory, ideal twist)
CP_ideal  = DATA.CT^1.5 / sqrt(2);

% Induced power factor
DATA.K    = DATA.CPi / CP_ideal;

% Total power coefficient
DATA.CP   = DATA.CPi + DATA.CP0;

% Elemental total power coefficient distribution
DATA.dCP  = DATA.dCPi + DATA.dCP0;

% Figure of merit
DATA.FM   = CP_ideal / DATA.CP;

end
