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
