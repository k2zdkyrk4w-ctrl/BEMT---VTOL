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
