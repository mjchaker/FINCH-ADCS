function params = finch_params()
%FINCH_PARAMS Shared physical and mission parameters for the FINCH ADCS repo.
%
% Single source of truth for constants that were previously hard-coded in
% each sub-project. All values are SI (m, kg, s, rad) unless a comment says
% otherwise. Scripts run with their sub-project folder as the working
% directory, so add the repo root to the path before calling:
%
%   addpath(fullfile(fileparts(mfilename('fullpath')), '..'));
%   params = finch_params;

%%% Earth
params.earth.R  = 6.371e6;   % mean radius [m]
params.earth.M  = 5.972e24;  % mass [kg]
params.earth.G  = 6.67e-11;  % universal gravitational constant [m^3 kg^-1 s^-2]
params.earth.mu = params.earth.G*params.earth.M; % gravitational parameter [m^3/s^2]

%%% Spacecraft
params.sc.m = 2.6; % mass [kg]
% NOTE: placeholder inertia carried over from the original EKF scripts.
% "orbit-propagator/Disturbance Torques/FINCH_solar_aero.m" uses
% diag([0.001731, 0.001726, 0.000264]) kg-m^2, which is consistent with a
% 2.6 kg CubeSat; reconcile against inital/"FINCH Satellite Parameter.pdf"
% before flight-representative runs.
params.sc.I    = diag([0.9, 0.9, 0.3]); % inertia tensor [kg-m^2]
params.sc.invI = inv(params.sc.I);

%%% Reference orbit (circular)
params.orbit.altitude    = 408e3;       % [m]
params.orbit.inclination = deg2rad(56); % [rad]
end
