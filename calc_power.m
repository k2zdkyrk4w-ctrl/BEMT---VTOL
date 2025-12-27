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
