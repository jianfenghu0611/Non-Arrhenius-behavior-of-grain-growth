clear; 
clc; 
close all;
% 定义符号变量 
syms x y  % 原方程
% equation = 4*x + 2 + y == 10; 
% % 化简方程  就表达出y与x的关系方程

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
% 这是最开始的公式
% equation = M*r*1/x*exp(-C*y*x) == C1;

%简化公式   利用能量来简化公式
equation = M*y*exp(-C*x^2/(T*y)) == C1;

simplified_equation = solve(equation, y); 

disp(simplified_equation)