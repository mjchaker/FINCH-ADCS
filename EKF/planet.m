%%%% Planet parameters — values now live in finch_params.m at the repo root.
%%%% This script is kept so existing callers still get R, M, G, mu in the
%%%% workspace.
addpath(fullfile(fileparts(mfilename('fullpath')), '..'));
finchp = finch_params;
R = finchp.earth.R;   %%radius of earth in meters
M = finchp.earth.M;   %%mass of earth kg
G = finchp.earth.G;   %%%universal gravitational constant in SI units
mu = finchp.earth.mu; %%gravitational constant with respect to the main body
clear finchp
