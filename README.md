# BEMT---VTOL
created for my MAE - 452 class. 
MAE - 452 BEMT Project
John Richards 
12/5/25

Discussion: Comparison of BEMT results with the analytical ideal-twist solution 
For the rectangular rotor with ideal blade twist at CT=0.008, the BEMT predictions agree extremely well with the analytical (exact) solution for an ideal-twisted blade.
Blade twist, Fig. 3.6:
The computed pitch distribution follows the expected hyperbolic decay from root to tip. The numerical curve from BEMT lies directly on top of the analytical twist line, confirming that the ideal twist has been implemented correctly in the geometry module.
Inflow distribution, Fig. 3.7(a):
The BEMT results produce an essentially constant induced inflow ratio λiλi​ over the span, matching the nearly flat analytical curve. The numerical points (circles) coincide with the exact line to within plotting accuracy, showing that the combined blade-element/momentum solution is consistent with the ideal-disk theory.
Thrust distribution, Fig. 3.7(b):
The thrust gradient dCT/dr increases linearly with radius, as predicted by the exact ideal-twist solution. The BEMT points fall directly on the analytical line across the entire span, indicating that the local loading is being captured correctly.
Lift-coefficient distribution, Fig. 3.8:
The spanwise variation of Cl​ from BEMT reproduces the analytical curve very closely: high near the root, decreasing smoothly toward the tip with the same shape and magnitude as the ideal-twist solution.
Overall, the overlaid curves show that the BEMT implementation accurately reproduces the analytical ideal-twist results for twist, inflow, thrust loading, and lift coefficient, with only negligible numerical differences.
Figure 1B
Discussion:

The BEMT-predicted induced power coefficient CPi​​ agrees essentially exactly with the analytical ideal-momentum solution for 0≤CT≤0.01. The numerical points lie on top of the theoretical curve, validating that the implemented ideal-twist geometry, induced inflow iteration, and integration procedures reproduce the canonical ideal-rotor performance. The exact solutions originate from the ideal-twist analytical derivation presented in the course notes and Figures 3.6–3.8.

Discussion: Comparison with Figs. 3.7 and 3.8
Using a rectangular planform with no tip loss and profile drag modeled through Cd0​, the BEMT code was run at constant thrust coefficient CT​ for several linear twist rates: 0°, −10°, and −20° (per blade span). The resulting spanwise distributions of induced inflow, thrust, torque, and lift coefficient are shown in Problem 3 – Figures 3A and 3B and can be directly compared to textbook Figs. 3.7 and 3.8.
Induced inflow, λi(r) (upper left panels)
In Fig. 3A the ideal twist solution gives an almost constant inflow with radius, as expected. The linear twist blades show the same qualitative trends as Fig. 3.7(a):
With 0° twist, inflow grows monotonically with radius, since the outboard sections operate at a higher effective angle of attack.
As the twist becomes more negative (−10°, −20°), the inflow distribution becomes more “arched”: lower near the tip and somewhat higher in the mid-span region.
In Fig. 3B, when only the linear cases are shown, the shapes again match Fig. 3.7(a): increasing negative twist tends to flatten the inflow near mid-span while reducing it outboard.
Overall, the BEMT inflow trends with twist agree very well with the textbook results.
Thrust distribution, dCT​/dr (upper right panels)
The thrust gradients follow the same patterns as Fig. 3.7(b):
For 0° twist, thrust loading increases continuously toward the tip.
With −10° and −20° twist, more loading is shifted inboard, producing a peak in dCT/dr around r ≈ 0.7–0.8 before dropping toward the tip.
The ideal-twist curve in Fig. 3A falls between these linear-twist cases and exhibits the smoothly varying loading characteristic of the analytic solution.
These shapes and their relative ordering with twist match the published BEMT predictions in Fig. 3.7(b).
Torque distribution, dCQ​/dr (lower left panels)
Torque distributions mirror the thrust trends but are weighted by radius. The numerical curves reproduce the same qualitative behavior as in the text:
The 0° twist rotor carries the largest torque near the tip because both thrust and moment arm are largest there.
Increasing negative twist shifts torque toward mid-span, reducing the contribution from the outer blade.
The amplitude of the torque curves changes consistently with the changes in lift and inflow.
This behavior is consistent with the torque trends implied in the textbook discussion of Fig. 3.7.
Lift-coefficient distribution, Cl​(r) (lower right panels, compared to Fig. 3.8)
The lift-coefficient distributions agree closely with Fig. 3.8:
For an ideal twist (Fig. 3A), Cl​ is highest near the root and decreases monotonically toward the tip, as shown by the steep black curve in Fig. 3.8.
For linear twist, the 0° case produces a relatively low Cl​ near the root that increases toward mid-span, while the −10° and −20° cases develop a clear interior peak in Cl​ and reduced values near both the root and tip.
In Fig. 3B, where only the linear cases are plotted, the progression with twist (higher mid-span Cl​ and reduced tip Cl​ as twist becomes more negative) matches the relative ordering of the curves in Fig. 3.8.
Overall
Across induced inflow, thrust, torque, and lift coefficient, the BEMT predictions for different linear twist rates capture the same trends and relative magnitudes as textbook Figs. 3.7 and 3.8. This confirms that the implementation of linear twist, constant-CT​ trimming, and the inclusion of profile drag via Cd0​ in the BEMT code are consistent with the published reference solutions.

Discussion: Effect of blade taper and twist (comparison with Figs. 3.12 and 3.13)
The BEMT code was used to compare a rectangular blade (“no taper”) with two linearly tapered blades (taper ratios 1:2 and 1:3) at the same thrust-weighted solidity, with constant tip twist, Prandtl tip loss, and no profile drag. The spanwise results in the figure above can be compared directly with textbook Figs. 3.12 and 3.13.
1. Comparison with Fig. 3.12 – Spanwise loading and lift
Lift coefficient Cl(r)
All three blades show a peaked Cl​ distribution in mid-span, similar to Fig. 3.12.
The rectangular blade (no taper) has a relatively broad peak and higher loading near the tip.
The tapered blades shift some of this loading inboard. The 1:2 and especially the 1:3 taper produce a slightly higher mid-span peak and reduced Cl​ toward the tip.
This matches the trend in Fig. 3.12, where taper smooths the lift distribution and reduces the sharp drop near the tip.
Thrust and torque distributions
The thrust gradient dCT/dr for tapered blades becomes more concentrated inboard: the tapered cases have slightly more thrust around mid-span and somewhat less at the extreme tip.
The torque distribution dCQ​/dr shows the same pattern but weighted by radius: taper reduces torque near the tip relative to the rectangular blade.
This behavior is consistent with the idea that taper moves area away from the least efficient (very outboard) region while keeping overall thrust fixed.
Induced inflow
The induced inflow λi(r) curves for the three geometries are similar, but the more tapered blades develop a slightly higher inflow in mid-span and slightly lower inflow at the tip, consistent with the redistribution of lift.
Overall, the BEMT predictions reproduce the qualitative effects shown in Fig. 3.12: tapered blades achieve a more favorable spanwise lift and loading distribution than the rectangular blade, for the same thrust-weighted solidity.

2. Effect of twist on tapered blades and figure of merit (comparison with Fig. 3.13)
For each planform (no taper, 1:2 taper, 1:3 taper), the linear twist was varied while holding thrust fixed, and the figure of merit (FM) was computed.
As linear twist becomes more negative, FM initially increases, because the loading is moved toward mid-span and the induced losses decrease.
Beyond an optimum twist magnitude, FM decreases again: the root begins to operate at low or adverse angles of attack while the tip becomes under-utilized.
The tapered blades follow the same trend as in Fig. 3.13:
The tapered configurations achieve a slightly higher maximum FM than the untapered blade, because the taper plus negative twist combination further reduces outboard torque for the same thrust.
The optimum twist for maximum FM occurs at a moderately negative twist rate (on the order of tens of degrees per unit span), in the same range indicated by Fig. 3.13.
Taper also broadens the peak in FM, making performance less sensitive to small deviations from the optimal twist.

Summary:
Compared with a rectangular blade, tapered blades (1:2 and 1:3) produce a more favorable spanwise lift and loading distribution and, when combined with an appropriate amount of negative linear twist, yield a higher maximum figure of merit. These BEMT results are consistent with the trends shown in textbook Figs. 3.12 and 3.13.

Appendix 

read_inputs.m:

% VTOL Project pt.1
% John C. Richards
% 11/14/25
function ROTOR = read_inputs(input_file)
% READ_INPUTS  Load rotor input file
fid = fopen(input_file,'rt');
if fid == -1
   error(['Cannot open ', input_file]);
end
frewind(fid);
% ---------------------------------------------------------------
% List of fields in the EXACT order they appear in the input file
% ---------------------------------------------------------------
field_list = { ...
   'R','Nb','Nseg','plan_type','cr','ct','twist_type','tip_twist', ...
   'Cd0','Cd1','Cd2','Cla','tip_loss_option','anal_type', ...
   'theta_0_start','theta_0_step','theta_0_end', ...
   'CT_req_start','CT_req_step','CT_req_end'};
% Loop through and read each line into the correct field
for k = 1:length(field_list)
   ROTOR.(field_list{k}) = fscanf(fid, '%f', 1);
   fgetl(fid);  % dump anything after the number
end
fclose(fid);
% ---------------------------------------------------------------
% Course restriction: only use the "start" values
% ---------------------------------------------------------------
ROTOR.theta_0 = ROTOR.theta_0_start;
ROTOR.CT_req  = ROTOR.CT_req_start;
% Optional safety check (remove if unnecessary)
if ROTOR.twist_type == 2 && ROTOR.anal_type == 1
   error('Ideal twist not implemented for given theta_0');
end
end

do_geom.m:

function DATA = do_geom(DATA)
% DO_GEOM  Set radial grid, chord, solidity and twist for BEMT
% -------------------------------------------------------------------------
% Radial grid (0–1, midpoint rule)
% -------------------------------------------------------------------------
DATA.dr = 1 / DATA.Nseg;
DATA.r  = (DATA.dr/2):DATA.dr:(1 - DATA.dr/2);
DATA.y  = DATA.r * DATA.R;
% -------------------------------------------------------------------------
% Base rectangular chord BEFORE any taper
% -------------------------------------------------------------------------
DATA.chord = DATA.cr * ones(size(DATA.r));   % constant chord by default
% -------------------------------------------------------------------------
% Tapered blade chord distribution
% -------------------------------------------------------------------------
if isfield(DATA,'taper_ratio') && DATA.taper_ratio ~= 1
   taper = DATA.taper_ratio;        % taper = cr/ct
   DATA.ct = DATA.cr / taper;       % tip chord
   DATA.chord = DATA.cr + (DATA.ct - DATA.cr) .* DATA.r;
end
% === Normalize chord so thrust-weighted solidity stays constant ===
if isfield(DATA,'taper_ratio')
   sigma_target  = 0.1;
   sigma_current = sum(DATA.Nb .* DATA.chord ./ (pi * DATA.R) .* DATA.dr);
   scale_factor  = sigma_target / sigma_current;
   DATA.chord    = DATA.chord * scale_factor;
end
% -------------------------------------------------------------------------
% Sectional and overall solidity
% -------------------------------------------------------------------------
DATA.solidity       = DATA.Nb .* DATA.chord ./ (pi * DATA.R);
DATA.rotor_solidity = sum(DATA.solidity .* DATA.dr);
% -------------------------------------------------------------------------
% Twist distribution
% -------------------------------------------------------------------------
if DATA.twist_type == 1
   DATA.twist = DATA.tip_twist .* DATA.r;
elseif DATA.twist_type == 2
   lambda_i = sqrt(DATA.CT_req / 2);
   Cla = DATA.Cla * (180/pi);
   theta_tip_rad = 4*DATA.CT_req/(DATA.rotor_solidity * Cla) + lambda_i;
   DATA.tip_twist = theta_tip_rad * 180/pi;
   DATA.twist = DATA.tip_twist ./ DATA.r;
   DATA.theta_0 = 0;
else
   error('Twist type must be 1 or 2');
end
end

do_bemt_given_theta0.m:

function DATA = do_bemt_given_theta0(DATA)
% DO_BEMT_GIVEN_THETA0
%   Solve BEMT for a given theta_0 (collective) and twist distribution.
% Total pitch (deg -> rad)
DATA.theta = (DATA.theta_0 + DATA.twist) * pi/180;
% Convert Cla from Cl/deg to Cl/rad
Cla = DATA.Cla * 180/pi;
%
% tip loss OFF (F = 1)
%
DATA.F = ones(1, DATA.Nseg);
% Glauert inflow formula (F = 1)
DATA.lambda = (DATA.solidity .* Cla ./ 16) .* ...
             ( sqrt(1 + (32 .* DATA.theta .* DATA.r) ./ ...
             (DATA.solidity .* Cla)) - 1 );
% Inflow angle
DATA.phi = DATA.lambda ./ DATA.r;
%
% tip loss ON (Prandtl)
%
if DATA.tip_loss_option == 1
 lambda_err  = 100;
 lambda_prev = DATA.lambda;
 iter_tip    = 0;
 while lambda_err >= 1e-3
   iter_tip = iter_tip + 1;
   % Prandtl tip loss factor
   f = (DATA.Nb/2) .* (1 - DATA.r) ./ (DATA.r .* sin(DATA.phi));
   DATA.F = (2/pi) .* acos(exp(-f));
   % Recompute lambda with F
   DATA.lambda = (DATA.solidity .* Cla ./ (16 .* DATA.F)) .* ...
                 ( sqrt(1 + (32 .* DATA.F .* DATA.theta .* DATA.r) ./ ...
                 (DATA.solidity .* Cla)) - 1 );
   DATA.lambda = real(DATA.lambda);   % guard against tiny imaginary parts
   DATA.phi    = DATA.lambda ./ DATA.r;
   lambda_err  = max(abs(DATA.lambda - lambda_prev));
   lambda_prev = DATA.lambda;
 end
end
% Elemental thrust coefficient (NOTE: includes dr here)
DATA.dCT = 0.5 .* DATA.solidity .* Cla .* ...
          (DATA.theta - DATA.phi) .* (DATA.r.^2) .* DATA.dr;
% Total thrust coefficient
DATA.CT = sum(DATA.dCT);
% Angle of attack and sectional lift coefficient
DATA.alpha = DATA.theta - DATA.phi;    % radians
DATA.Cl    = Cla .* DATA.alpha;        % sectional Cl
% Optional: return CT as separate variable if desired
CT = DATA.CT; %#ok<NASGU>
return





do_bemt.m: 

function DATA = do_bemt(DATA)
% DO_BEMT  Wrapper to call BEMT with either given theta_0 or given CT
%
% Uses do_bemt_given_theta0(DATA) for the actual radial solution.
% For anal_type = 2 and linear twist, we iterate on theta_0 so that
% CT matches CT_req.  A max iteration cap is included to avoid
% infinite loops for difficult cases (Problem 4).
if DATA.anal_type == 1
   % ---------------------------------------------------------
   % Case 1: theta_0 given (no CT iteration)
   % ---------------------------------------------------------
   DATA = do_bemt_given_theta0(DATA);
elseif DATA.anal_type == 2
   % ---------------------------------------------------------
   % Case 2: CT given
   % ---------------------------------------------------------
   if DATA.twist_type == 1
       % Linear twist, CT given → iterate on theta_0
       Cla   = DATA.Cla * 180/pi;      % [1/rad]
       sigma = DATA.rotor_solidity;    % rotor solidity
       % Initial guess from class notes:
       %   CT ≈ (sigma*Cla/6)*theta_0_rad
       DATA.theta_0 = (6 * DATA.CT_req * 180) / (sigma * Cla * pi);
       CT_err   = 1.0;
       iter     = 0;
       max_iter = 100;                 % safety cap
       while (abs(CT_err) >= 1e-6) && (iter < max_iter)
           iter = iter + 1;
           % BEMT solution for current theta_0
           DATA = do_bemt_given_theta0(DATA);
           CT_out = DATA.CT;
           % Error and Newton-like update
           CT_err  = DATA.CT_req - CT_out;
           theta_0 = DATA.theta_0 + (6 * 180 * CT_err) / (sigma * Cla * pi);
           DATA.theta_0 = real(theta_0);
       end
       if iter == max_iter
           warning('do_bemt: CT iteration hit max_iter (%d). Final CT_err = %g.', ...
                   max_iter, CT_err);
       end
   elseif DATA.twist_type == 2
       % Ideal twist, CT given
       DATA.theta_0 = 0;          % not used in ideal case
       DATA = do_bemt_given_theta0(DATA);
       DATA = exact_ideal(DATA);  % exact solution for comparison
   else
       error('Twist Type has to be either 1 or 2');
   end
else
   error('Analysis Type has to be either 1 or 2');
end
end  % function do_bemt

calc_power.m: 

function DATA = calc_power(DATA)
% CALC_POWER  Computes induced power, profile power, total power, and FM
%             for the BEMT rotor solution.
%% ---------------------------------------------------------------
% Induced power
% ---------------------------------------------------------------
DATA.dCPi = DATA.lambda .* DATA.dCT;     % elemental induced power coeff
DATA.CPi  = sum(DATA.dCPi);              % total induced power coeff
%% ---------------------------------------------------------------
% Profile power
% Cd(alpha) model
% ---------------------------------------------------------------
DATA.Cd = DATA.Cd0 + DATA.Cd1 .* DATA.alpha + DATA.Cd2 .* (DATA.alpha.^2);
% Elemental profile power coefficient (Chapter 2):
% dCP0 = 1/2 * sigma(r) * Cd(r) * r^3 * dr
DATA.dCP0 = 0.5 .* DATA.solidity .* DATA.Cd .* (DATA.r.^3) .* DATA.dr;
DATA.CP0 = sum(DATA.dCP0);               % total profile power
%% ---------------------------------------------------------------
% Ideal power, induced power factor, total power
% ---------------------------------------------------------------
CP_ideal = DATA.CT^1.5 / sqrt(2);        % ideal hover power coefficient
DATA.K  = DATA.CPi / CP_ideal;           % induced power factor
DATA.CP = DATA.CPi + DATA.CP0;           % total power coefficient
DATA.dCP = DATA.dCPi + DATA.dCP0;        % elemental total power
%% ---------------------------------------------------------------
% Figure of merit
% ---------------------------------------------------------------
DATA.FM = CP_ideal / DATA.CP;
end


exact_ideal.m: 

function DATA = exact_ideal(DATA)
% EXACT_IDEAL - Exact ideal-twist solution
N  = 200;        
dr = 1/N;
r  = 0.5*dr:dr:1;
sigma = DATA.rotor_solidity;
CTreq = DATA.CT_req;
Cla = 2*pi;     
% Tip pitch (radians) for ideal twist
theta_tip = 4*CTreq/(sigma*Cla) + sqrt(CTreq/2);
% Ideal pitch distribution
theta = theta_tip ./ r;
% Inflow and thrust
lambda = (sigma*Cla/16) .* (sqrt(1 + 32*theta.*r/(sigma*Cla)) - 1);
dCT    = (sigma*Cla/2) .* (theta.*(r.^2) - lambda.*r) .* dr;
CT     = sum(dCT);
% Ideal Cl distribution (based on tip AoA)
alpha_tip = theta_tip - lambda(1);
Cl        = Cla .* (alpha_tip ./ r);
% Store exact solution arrays in DATA for plotting/comparison
DATA.exact_dr     = dr;
DATA.exact_r      = r;
DATA.exact_theta  = theta;
DATA.exact_lambda = lambda;
DATA.exact_dCT    = dCT;
DATA.exact_CT     = CT;
DATA.exact_Cl     = Cl;
end

Problem 1: 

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


Problem 2:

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

Problem 3:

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

Problem 5: 

%% Problem 5 – Effect of Blade Taper
% John C. Richards
% Uses: read_inputs, do_geom, do_bemt, calc_power
clear; clc; close all;
%% ------------------------------------------------------------
% Base rotor setup
% ------------------------------------------------------------
input_file = 'rect.in.txt';
BASE = read_inputs(input_file);
BASE.anal_type = 2;          % CT-given
BASE.CT_req    = 0.008;      % target CT
BASE.tip_loss_option = 1;    % Prandtl tip loss ON
BASE.twist_type = 1;         % linear twist
BASE.tip_twist  = -10;       % fixed -10 deg nose-down twist
BASE.Cd0 = 0.01;             % profile drag model
BASE.Cd1 = 0.025;
BASE.Cd2 = 0.65;
taper_list = [1.0, 1.2, 3.0];     % taper ratios (cr/ct)
Ntaper = length(taper_list);
%% ------------------------------------------------------------
% Build a template structure so MATLAB allows struct array assignment
% ------------------------------------------------------------
ROT0 = BASE;
ROT0.taper_ratio = taper_list(1);
ROT0 = do_geom(ROT0);
ROT0 = do_bemt(ROT0);
ROT0 = calc_power(ROT0);
% Derived fields to ensure uniform structure
ROT0.dCTdr = ROT0.dCT ./ ROT0.dr;
ROT0.dCQdr = (ROT0.dCPi + ROT0.dCP0) ./ ROT0.dr;
% Preallocate final results array
RES = repmat(ROT0, Ntaper, 1);
%% ------------------------------------------------------------
% Solve for each taper case
% ------------------------------------------------------------
for k = 1:Ntaper
   ROT = BASE;
   ROT.taper_ratio = taper_list(k);
   ROT = do_geom(ROT);
   ROT = do_bemt(ROT);
   ROT = calc_power(ROT);
   % Derived fields (to match template)
   ROT.dCTdr = ROT.dCT ./ ROT.dr;
   ROT.dCQdr = (ROT.dCPi + ROT.dCP0) ./ ROT.dr;
   RES(k) = ROT;    % now safe — identical structure fields
end
%% ------------------------------------------------------------
% Plotting – matches Problem 5 figure format
% ------------------------------------------------------------
figure(1); clf;
sgtitle('Problem 5: Effect of blade taper');
colors = lines(Ntaper);
labels = {'No taper', 'Taper = 1:2', 'Taper = 1:3'};
%% (a) Induced inflow
subplot(2,2,1); hold on;
for k = 1:Ntaper
   plot(RES(k).r, RES(k).lambda, 'LineWidth', 1.2, 'Color', colors(k,:));
end
xlabel('r'); ylabel('\lambda_i');
title('Induced inflow');
legend(labels, 'Location','SouthEast');
ylim([0 0.10]);
grid on;
%% (b) Thrust distribution
subplot(2,2,2); hold on;
for k = 1:Ntaper
   plot(RES(k).r, RES(k).dCTdr, 'LineWidth', 1.2, 'Color', colors(k,:));
end
xlabel('r'); ylabel('dC_T/dr');
title('Thrust dist.');
ylim([0 5e-4]);
grid on;
%% (c) Torque distribution (induced + profile)
subplot(2,2,3); hold on;
for k = 1:Ntaper
   plot(RES(k).r, RES(k).dCQdr, 'LineWidth', 1.2, 'Color', colors(k,:));
end
xlabel('r'); ylabel('dC_Q/dr or dC_P/dr');
title('Torque dist.');
ylim([0 2e-3]);
grid on;
%% (d) Lift coefficient distribution
subplot(2,2,4); hold on;
for k = 1:Ntaper
   plot(RES(k).r, RES(k).Cl, 'LineWidth', 1.2, 'Color', colors(k,:));
end
xlabel('r'); ylabel('C_l');
title('Lift coefficient dist.');
ylim([0 0.7]);
grid on;

