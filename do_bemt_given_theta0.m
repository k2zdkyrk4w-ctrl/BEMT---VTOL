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
