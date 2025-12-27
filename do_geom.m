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
