%%%Moments of Inertia Cubesat — values now live in finch_params.m at the
%%%repo root. This script is kept so existing callers still get I, invI in
%%%the workspace.
addpath(fullfile(fileparts(mfilename('fullpath')), '..'));
finchp = finch_params;
I = finchp.sc.I;       %%kg-m^2
invI = finchp.sc.invI;
clear finchp
