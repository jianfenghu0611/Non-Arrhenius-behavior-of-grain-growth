clear; 
clc; 
close all;
% 定义符号变量 
syms n D y  % 原方程
% equation = 4*x + 2 + y == 10; 
% % 化简方程 
% simplified_equation = solve(equation, y); 
% disp(simplified_equation)
 
C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
T = 1000;
r = 0.1;
ae = 70;

M = c2 * exp(-ae*c1/T);

C1 = 1E-13;

equation = M*r*(n-1)/D*exp(-C*y*D/(n-1)) == C1;

simplified_equation = solve(equation, n); 

D = [2e-8:2e-8:1e-7,3e-7:2e-7:1e-6,3e-6:2e-6:1e-5];

y = [1e-13:0.5e-12:1e-11];

[d, Y] = meshgrid(D, y);

simplified_equation


