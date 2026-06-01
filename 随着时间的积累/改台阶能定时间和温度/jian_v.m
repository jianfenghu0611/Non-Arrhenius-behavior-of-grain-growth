clear;
clear gce;
clc;
close all;

C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
r = 0.1;
ae = 70;
T = 1000;
epsilon = 5e-12;

M = c2 * exp(-ae*c1/T);
D0 = 3e-8;
D_0_value = 1.5e-7;
% n_value = D_0_value/D0;
n_value = 3.9;

z_value = M*r*(n_value-1)*1/D_0_value*exp(-C*epsilon*D_0_value/(T*(n_value-1)));