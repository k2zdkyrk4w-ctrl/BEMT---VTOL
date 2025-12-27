% Problem1.m  –  VTOL BEMT Project, Problem 1
% Rectangular planform, ideal twist, CT = 0.008, no tip loss, no profile drag

clear; clc; close all;

%% ------------------------------------------------------------------------
%  Single-case run: CT_req = 0.008, ideal twist
% -------------------------------------------------------------------------
input_file = 'rect_ideal_twist.in.txt';   % ideal-twist input file

DATA = read_inputs(input_file);

% For clarity, lock CT_req to the start value
DATA.CT_req = DATA.CT_req_start;

% Geometry, BEMT solution, and power for this CT
DATA = do_geom(DATA);
DATA = do_bemt(DATA);        % also computes DATA.exact_* for ideal twist
DATA = calc_power(DATA);

% Convenience variables (numerical BEMT)
r_num      = DATA.r;
lambda_num = real(DATA.lambda);
dCT_num    = real(DATA.dCT);
Cl_num     = real(DATA.Cl);

% Exact ideal-twist solution from exact_ideal (called inside do_bemt)
r_ex       = DATA.exact_r;
theta_ex   = DATA.exact_theta;      % radians
lambda_ex  = DATA.exact_lambda;
dCT_ex     = DATA.exact_dCT;
Cl_ex      = DATA.exact_Cl;

% For Fig. 3.6: local pitch / tip pitch (dimensionless)
theta_ratio = theta_ex / theta_ex(end);   % theta(r)/theta_tip


%% ------------------------------------------------------------------------
%  Figure 1A – Blade twist, inflow, thrust dist., Cl dist.
% -------------------------------------------------------------------------
figure(1); clf;
set(gcf,'Color','w');

% 1) Blade twist (Fig. 3.6)
subplot(2,2,1);
plot(r_ex, theta_ratio,'b-','LineWidth',1);
xlabel('r','FontSize',10);
ylabel('Local pitch angle/tip pitch','FontSize',10);
title('Blade twist, Fig. 3.6','FontSize',11);
xlim([0 1]);
ylim([0 5]);                 % tighten axis like sample
yticks(0:1:5);
grid off;

% 2) Inflow distribution (Fig. 3.7a)
subplot(2,2,2);
plot(r_ex, lambda_ex,'b-','LineWidth',1); hold on;
plot(r_num, lambda_num,'bo','MarkerSize',4);
xlabel('r','FontSize',10);
ylabel('\lambda_i','FontSize',10);
title('Inflow dist., Fig. 3.7a','FontSize',11);
xlim([0 1]);
ylim([0.06318 0.06330]);     % very tight axis
grid off;
legend('Exact solution','BEMT','FontSize',9,'Location','best');

% 3) Thrust distribution (Fig. 3.7b) – dCT/dr
subplot(2,2,3);
dCTdr_ex  = dCT_ex  / DATA.exact_dr;
dCTdr_num = dCT_num / DATA.dr;
plot(r_ex, dCTdr_ex,'b-','LineWidth',1); hold on;
plot(r_num, dCTdr_num,'bo','MarkerSize',4);
xlabel('r','FontSize',10);
ylabel('dC_T/dr','FontSize',10);
title('Thrust dist., Fig. 3.7b','FontSize',11);
xlim([0 1]);
ylim([0 0.016]);             % match sample scale
grid off;
legend('Exact solution','BEMT','FontSize',9,'Location','best');

% 4) Lift coefficient distribution (Fig. 3.8)
subplot(2,2,4);
plot(r_ex, Cl_ex,'b-','LineWidth',1); hold on;
plot(r_num, Cl_num,'bo','MarkerSize',4);
xlabel('r','FontSize',10);
ylabel('C_l','FontSize',10);
title('Lift coeff. dist., Fig. 3.8','FontSize',11);
xlim([0 1]);
ylim([0 2]);                 % match sample scaling
grid off;
legend('Exact solution','BEMT','FontSize',9,'Location','best');

% If your MATLAB supports it, you can uncomment this:
% sgtitle('Problem 1');


%% ------------------------------------------------------------------------
%  Figure 2 –  C_Pi vs C_T  (Exact vs BEMT)
% -------------------------------------------------------------------------

% CT range 0 ≤ CT ≤ 0.01 in steps of 0.002
CT_list = 0:0.002:0.01;
nCT     = numel(CT_list);

% Exact induced power from ideal momentum theory
CPi_exact = CT_list.^1.5 / sqrt(2);

% Allocate BEMT CPi
CPi_bemt  = zeros(1,nCT);

for k = 1:nCT
    CTk = CT_list(k);
    
    % Reload base inputs each time for clarity
    ROT = read_inputs(input_file);
    ROT.CT_req_start = CTk;
    ROT.CT_req_end   = CTk;
    ROT.CT_req       = CTk;
    
    ROT = do_geom(ROT);
    ROT = do_bemt(ROT);
    ROT = calc_power(ROT);
    
    CPi_bemt(k) = real(ROT.CPi);
end

% --------- Polished plotting block (matches sample) ----------
figure(2); clf;
set(gcf,'Color','w');

% Plot exact curve
plot(CT_list, CPi_exact, 'b-', 'LineWidth', 1.1); hold on;

% Plot BEMT points
plot(CT_list, CPi_bemt, 'bo', 'MarkerSize', 5, 'LineWidth', 1);

% Axis labels
xlabel('C_T', 'FontSize', 11);
ylabel('C_{Pi}', 'FontSize', 11);

% Title (formatted like sample)
title('C_{Pi} vs. C_T     Exact solution from ideal momentum theory', ...
      'FontSize', 12, 'FontWeight', 'normal');

% Axis limits (slightly padded)
xlim([0 0.01]);
ylim([0 8e-4]);

% Y-axis tick formatting: show ×10^{-4}
ytickformat('%.1e');

% No grid, clean look
grid off;

% Legend formatting
legend('Exact','BEMT', ...
    'FontSize',10, ...
    'Location','northwest');

% Add small text label at top-left showing the ×10^{-4} factor
text(0.0002, 7.8e-4, '\times 10^{-4}', ...
     'FontSize', 10, 'Color', 'k');
