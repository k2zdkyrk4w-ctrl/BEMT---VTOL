% VTOL Project - Problem 3
% John C. Richards
% Effect of linear tip twist compared with ideal twist
% Uses: read_inputs, do_geom, do_bemt, calc_power, exact_ideal

clear; clc; close all;

% ------------------------------------------------------------
% Common rotor setup from input file
% ------------------------------------------------------------
input_file = 'rect.in.txt';
BASE = read_inputs(input_file);

% Use CT-given analysis for this problem
BASE.anal_type = 2;          % CT given
BASE.CT_req    = 0.008;      % target thrust coefficient

% No “slope” Cd1, Cd2 in this project
BASE.Cd1 = 0.0;
BASE.Cd2 = 0.0;

% Convenience for plotting
LW = 1.0;

%% ============================================================
%  PART A:  Figure 3A  (no tip loss, no profile drag)
% =============================================================

% ---------- Ideal twist case (black curve) ----------
IDEAL = BASE;
IDEAL.twist_type      = 2;    % ideal twist
IDEAL.tip_loss_option = 0;    % no tip loss
IDEAL.Cd0             = 0.0;  % no profile drag

IDEAL = do_geom(IDEAL);
IDEAL = do_bemt(IDEAL);       % calls exact_ideal internally
IDEAL = calc_power(IDEAL);

% ---------- Linear twist, tip twist 0 deg ----------
LIN0 = BASE;
LIN0.twist_type      = 1;   % linear twist
LIN0.tip_twist       = 0;   % tip pitch relative to root
LIN0.tip_loss_option = 0;   % no tip loss
LIN0.Cd0             = 0.0; % no profile drag

LIN0 = do_geom(LIN0);
LIN0 = do_bemt(LIN0);
LIN0 = calc_power(LIN0);

% ---------- Linear twist, tip twist -10 deg ----------
LINm10 = BASE;
LINm10.twist_type      = 1;
LINm10.tip_twist       = -10;
LINm10.tip_loss_option = 0;
LINm10.Cd0             = 0.0;

LINm10 = do_geom(LINm10);
LINm10 = do_bemt(LINm10);
LINm10 = calc_power(LINm10);

% ---------- Linear twist, tip twist -20 deg ----------
LINm20 = BASE;
LINm20.twist_type      = 1;
LINm20.tip_twist       = -20;
LINm20.tip_loss_option = 0;
LINm20.Cd0             = 0.0;

LINm20 = do_geom(LINm20);
LINm20 = do_bemt(LINm20);
LINm20 = calc_power(LINm20);

% ------------------------------------------------------------
% Figure 3A plots
% ------------------------------------------------------------
figure(1);

% ----- (a) Induced inflow, Fig. 3.7a -----
subplot(2,2,1);
plot(IDEAL.exact_r,  IDEAL.exact_lambda, 'k', 'LineWidth', LW); hold on;
plot(LIN0.r,   LIN0.lambda,   'b', 'LineWidth', LW);
plot(LINm10.r, LINm10.lambda, 'r', 'LineWidth', LW);
plot(LINm20.r, LINm20.lambda, 'm', 'LineWidth', LW);
ylim([0 0.10]);
xlabel('r'); ylabel('\lambda_i');
title('Induced inflow, Fig. 3.7a');
legend('Ideal twist', 'Linear, 0 deg', 'Linear, -10 deg', ...
       'Linear, -20 deg', 'Location', 'SouthEast');
set(gca,'FontSize',10);

% ----- (b) Thrust distribution, Fig. 3.7b -----
% NOTE: book plots dC_T/dr; our dCT already has a factor dr.
subplot(2,2,2);
plot(IDEAL.exact_r,  IDEAL.exact_dCT ./ IDEAL.exact_dr, ...
     'k', 'LineWidth', LW); hold on;
plot(LIN0.r,   LIN0.dCT   ./ LIN0.dr,   'b', 'LineWidth', LW);
plot(LINm10.r, LINm10.dCT ./ LINm10.dr, 'r', 'LineWidth', LW);
plot(LINm20.r, LINm20.dCT ./ LINm20.dr, 'm', 'LineWidth', LW);
ylim([0 0.03]);
xlabel('r'); ylabel('dC_T/dr');
title('Thrust dist., Fig. 3.7b');
set(gca,'FontSize',10);

% ----- (c) Torque distribution (induced only) -----
% dC_Q/dr (induced) = lambda * dC_T/dr = (lambda*dCT)/dr = dCPi/dr
subplot(2,2,3);
plot(IDEAL.exact_r, IDEAL.exact_lambda .* ...
     (IDEAL.exact_dCT ./ IDEAL.exact_dr), 'k', 'LineWidth', LW); hold on;
plot(LIN0.r,   LIN0.dCPi   ./ LIN0.dr,   'b', 'LineWidth', LW);
plot(LINm10.r, LINm10.dCPi ./ LINm10.dr, 'r', 'LineWidth', LW);
plot(LINm20.r, LINm20.dCPi ./ LINm20.dr, 'm', 'LineWidth', LW);
ylim([0 2.5e-3]);
xlabel('r'); ylabel('dC_Q/dr');
title('Torque dist.');
set(gca,'FontSize',10);

% ----- (d) Lift coefficient distribution, Fig. 3.8 -----
subplot(2,2,4);
plot(IDEAL.exact_r, IDEAL.exact_Cl, 'k', 'LineWidth', LW); hold on;
plot(LIN0.r,   LIN0.Cl,   'b', 'LineWidth', LW);
plot(LINm10.r, LINm10.Cl, 'r', 'LineWidth', LW);
plot(LINm20.r, LINm20.Cl, 'm', 'LineWidth', LW);
ylim([0 2]);
xlabel('r'); ylabel('C_l');
title('Lift coefficient dist., Fig. 3.8');
set(gca,'FontSize',10);

sgtitle('Problem 3 – Figure 3A');

%% ============================================================
%  PART B:  Figure 3B  (tip loss ON, Cd0 = 0.01)
% ============================================================

% Base with tip loss and Cd0 = 0.01
BASE_TL = BASE;
BASE_TL.tip_loss_option = 1;
BASE_TL.Cd0             = 0.01;

% ---------- Linear 0 deg with tip loss & drag ----------
LIN0_TL = BASE_TL;
LIN0_TL.twist_type = 1;
LIN0_TL.tip_twist  = 0;

LIN0_TL = do_geom(LIN0_TL);
LIN0_TL = do_bemt(LIN0_TL);
LIN0_TL = calc_power(LIN0_TL);

% ---------- Linear -10 deg ----------
LINm10_TL = BASE_TL;
LINm10_TL.twist_type = 1;
LINm10_TL.tip_twist  = -10;

LINm10_TL = do_geom(LINm10_TL);
LINm10_TL = do_bemt(LINm10_TL);
LINm10_TL = calc_power(LINm10_TL);

% ---------- Linear -20 deg ----------
LINm20_TL = BASE_TL;
LINm20_TL.twist_type = 1;
LINm20_TL.tip_twist  = -20;

LINm20_TL = do_geom(LINm20_TL);
LINm20_TL = do_bemt(LINm20_TL);
LINm20_TL = calc_power(LINm20_TL);

% For torque, include both induced and profile:
% dC_Q/dr,total = (dCPi/dr) + (dCP0/dr)
dCQ_total_0   = LIN0_TL.dCPi   ./ LIN0_TL.dr + LIN0_TL.dCP0   ./ LIN0_TL.dr;
dCQ_total_m10 = LINm10_TL.dCPi ./ LINm10_TL.dr + LINm10_TL.dCP0 ./ LINm10_TL.dr;
dCQ_total_m20 = LINm20_TL.dCPi ./ LINm20_TL.dr + LINm20_TL.dCP0 ./ LINm20_TL.dr;

% ------------------------------------------------------------
% Figure 3B plots
% ------------------------------------------------------------
figure(2);

% ----- (a) Induced inflow -----
subplot(2,2,1);
plot(LIN0_TL.r,   LIN0_TL.lambda,   'k', 'LineWidth', LW); hold on;
plot(LINm10_TL.r, LINm10_TL.lambda, 'r', 'LineWidth', LW);
plot(LINm20_TL.r, LINm20_TL.lambda, 'm', 'LineWidth', LW);
ylim([0 0.14]);
xlabel('r'); ylabel('\lambda_i');
title('Induced inflow');
legend('Linear, 0 deg','Linear, -10 deg','Linear, -20 deg', ...
       'Location','SouthEast');
set(gca,'FontSize',10);

% ----- (b) Thrust distribution -----
subplot(2,2,2);
plot(LIN0_TL.r,   LIN0_TL.dCT   ./ LIN0_TL.dr,   'k', 'LineWidth', LW); hold on;
plot(LINm10_TL.r, LINm10_TL.dCT ./ LINm10_TL.dr, 'r', 'LineWidth', LW);
plot(LINm20_TL.r, LINm20_TL.dCT ./ LINm20_TL.dr, 'm', 'LineWidth', LW);
ylim([0 0.025]);
xlabel('r'); ylabel('dC_T/dr');
title('Thrust dist.');
set(gca,'FontSize',10);

% ----- (c) Torque distribution (induced + profile) -----
subplot(2,2,3);
plot(LIN0_TL.r,   dCQ_total_0,   'k', 'LineWidth', LW); hold on;
plot(LINm10_TL.r, dCQ_total_m10, 'r', 'LineWidth', LW);
plot(LINm20_TL.r, dCQ_total_m20, 'm', 'LineWidth', LW);
ylim([0 2.5e-3]);
xlabel('r'); ylabel('dC_Q/dr or \sigma C_{d0} r');
title('Torque dist.');
set(gca,'FontSize',10);

% ----- (d) Lift coefficient distribution -----
subplot(2,2,4);
plot(LIN0_TL.r,   LIN0_TL.Cl,   'k', 'LineWidth', LW); hold on;
plot(LINm10_TL.r, LINm10_TL.Cl, 'r', 'LineWidth', LW);
plot(LINm20_TL.r, LINm20_TL.Cl, 'm', 'LineWidth', LW);
ylim([0 1.2]);
xlabel('r'); ylabel('C_l');
title('Lift coefficient dist.');
set(gca,'FontSize',10);

sgtitle('Problem 3 – Figure 3B');
