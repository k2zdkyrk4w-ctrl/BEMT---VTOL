% Problem2.m – VTOL BEMT Project, Problem 2
% Rectangular planform, NO twist, Prandtl tip loss model, no profile drag.
% Compare 2-blade and 4-blade rotors at CT = 0.008.

clear; clc; close all;

%% ------------------------------------------------------------------------
%  Base input (no twist, Cd = 0)
% -------------------------------------------------------------------------
input_file = 'rect_tiploss.in.txt';   % twist_type = 1, tip_twist = 0, Cd = 0

% Target thrust coefficient
CT_target = 0.008;


%% ------------------------------------------------------------------------
%  CASE DEFINITIONS
%  Case A: Nb=2, no tip loss
%  Case B: Nb=2, with Prandtl tip loss
%  Case C: Nb=4, with Prandtl tip loss (same chord → higher solidity)
% -------------------------------------------------------------------------

% ---------- Case A: Nb = 2, NO tip loss ----------
A = read_inputs(input_file);
A.Nb             = 2;
A.tip_loss_option = 0;          % OFF
A.CT_req_start   = CT_target;
A.CT_req_end     = CT_target;
A.CT_req         = CT_target;

A = do_geom(A);
A = do_bemt(A);
A = calc_power(A);

% ---------- Case B: Nb = 2, WITH tip loss ----------
B = read_inputs(input_file);
B.Nb             = 2;
B.tip_loss_option = 1;          % ON
B.CT_req_start   = CT_target;
B.CT_req_end     = CT_target;
B.CT_req         = CT_target;

B = do_geom(B);
B = do_bemt(B);
B = calc_power(B);

% ---------- Case C: Nb = 4, WITH tip loss ----------
C = read_inputs(input_file);
C.Nb             = 4;           % 4 blades, same chord
C.tip_loss_option = 1;          % ON
C.CT_req_start   = CT_target;
C.CT_req_end     = CT_target;
C.CT_req         = CT_target;

C = do_geom(C);
C = do_bemt(C);
C = calc_power(C);


%% ------------------------------------------------------------------------
%  Figure 2A – Effect of tip loss on thrust distribution (Fig. 3.18)
%  2-blade rotor, with and without tip loss, same CT = 0.008
% -------------------------------------------------------------------------

% Thrust gradient dCT/dr (convert from per-segment to per-radius)
dCTdr_A = real(A.dCT) / A.dr;   % no tip loss
dCTdr_B = real(B.dCT) / B.dr;   % with tip loss

figure(1); clf;
set(gcf,'Color','w');

plot(A.r, dCTdr_A, 'b-',  'LineWidth', 1.1); hold on;
plot(B.r, dCTdr_B, 'b--', 'LineWidth', 1.1);

xlabel('r', 'FontSize', 11);
ylabel('dC_T/dr', 'FontSize', 11);
title('Effect of tip loss, Fig. 3.18', 'FontSize', 12);
xlim([0 1]);
ylim([0 0.03]);
grid off;

legend('No tip losses','With Prandtl tip loss', ...
       'FontSize',10, 'Location','northwest');

% -------------------------------------------------------------------------
%  Figure caption in report: "Figure 2A: Replicating Fig. 3.18 in book to
%  check tip loss model in BEMT code."
% -------------------------------------------------------------------------


%% ------------------------------------------------------------------------
%  Figure 2B – Effect of Prandtl tip loss model
%  Curves: No tip loss (2 blades), Tip loss 2 blades, Tip loss 4 blades
% -------------------------------------------------------------------------

% Convenience variables
rA = A.r; rB = B.r; rC = C.r;

lambdaA = real(A.lambda);
lambdaB = real(B.lambda);
lambdaC = real(C.lambda);

dCTdr_A = real(A.dCT) / A.dr;
dCTdr_B = real(B.dCT) / B.dr;
dCTdr_C = real(C.dCT) / C.dr;

% Torque distribution ~ dCPi/dr
dCPidr_A = real(A.dCPi) / A.dr;
dCPidr_B = real(B.dCPi) / B.dr;
dCPidr_C = real(C.dCPi) / C.dr;

ClA = real(A.Cl);
ClB = real(B.Cl);
ClC = real(C.Cl);

figure(2); clf;
set(gcf,'Color','w');

% ---- (1) Induced inflow λ ----
subplot(2,2,1);
plot(rA, lambdaA, 'b-',  'LineWidth', 1.0); hold on;
plot(rB, lambdaB, 'r-',  'LineWidth', 1.0);
plot(rC, lambdaC, 'k-',  'LineWidth', 1.0);
xlabel('r', 'FontSize', 10);
ylabel('\lambda_i', 'FontSize', 10);
title('Induced inflow', 'FontSize', 11);
xlim([0 1]);
ylim([0 0.14]);
grid off;
legend('No tip losses', ...
       'Tip loss, 2 blades', ...
       'Tip loss, 4 blades', ...
       'FontSize',8, 'Location','northwest');

% ---- (2) Thrust distribution dCT/dr ----
subplot(2,2,2);
plot(rA, dCTdr_A, 'b-', 'LineWidth', 1.0); hold on;
plot(rB, dCTdr_B, 'r-', 'LineWidth', 1.0);
plot(rC, dCTdr_C, 'k-', 'LineWidth', 1.0);
xlabel('r', 'FontSize', 10);
ylabel('dC_T/dr', 'FontSize', 10);
title('Thrust dist.', 'FontSize', 11);
xlim([0 1]);
ylim([0 0.03]);
grid off;
legend('No tip losses', ...
       'Tip loss, 2 blades', ...
       'Tip loss, 4 blades', ...
       'FontSize',8, 'Location','northwest');

% ---- (3) Torque distribution dCPi/dr ----
subplot(2,2,3);
plot(rA, dCPidr_A, 'b-', 'LineWidth', 1.0); hold on;
plot(rB, dCPidr_B, 'r-', 'LineWidth', 1.0);
plot(rC, dCPidr_C, 'k-', 'LineWidth', 1.0);
xlabel('r', 'FontSize', 10);
ylabel('dC_{Pi}/dr', 'FontSize', 10);
title('Torque dist.', 'FontSize', 11);
xlim([0 1]);
ylim([0 2.5e-3]);
ytickformat('%.1e');
grid off;
legend('No tip losses', ...
       'Tip loss, 2 blades', ...
       'Tip loss, 4 blades', ...
       'FontSize',8, 'Location','northwest');

% ---- (4) Lift coefficient distribution Cl ----
subplot(2,2,4);
plot(rA, ClA, 'b-', 'LineWidth', 1.0); hold on;
plot(rB, ClB, 'r-', 'LineWidth', 1.0);
plot(rC, ClC, 'k-', 'LineWidth', 1.0);
xlabel('r', 'FontSize', 10);
ylabel('C_l', 'FontSize', 10);
title('Lift coefficient dist.', 'FontSize', 11);
xlim([0 1]);
ylim([0 0.7]);
grid off;
legend('No tip losses', ...
       'Tip loss, 2 blades', ...
       'Tip loss, 4 blades', ...
       'FontSize',8, 'Location','southeast');

% (optional)
% sgtitle('Problem 2');


%% ------------------------------------------------------------------------
%  Induced power factors K for each case (command-window output)
% -------------------------------------------------------------------------
fprintf('\nInduced power factor K = C_{Pi} / (CT^{3/2}/sqrt(2))\n');
fprintf('  2 blades, NO tip loss :  %8.5f\n', A.K);
fprintf('  2 blades, WITH tip loss:  %8.5f\n', B.K);
fprintf('  4 blades, WITH tip loss:  %8.5f\n\n', C.K);

% Figure caption for report:
% "Figure 2B: Effect of Prandtl''s tip loss model with 2-bladed and
%  4-bladed rotor, constant chord, solidity = 0.1, CT = 0.008."
