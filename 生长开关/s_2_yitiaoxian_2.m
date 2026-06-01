%定义D 和 台阶能的范围，利用公式算出n值---只画出一条直线；
%二维图   能量公式
clear; 
clc; 
close all;

% 定义符号变量 
syms x y  

C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
T = 1000;
r = 0.1;
ae = 70;

M = c2 * exp(-ae*c1/T);

C1 = 1E-13;

% 定义方程
equation = M*y*exp(-C*x^2/(T*y)) == C1;

% 初始化数组
x_values = [5E-12,1E-12,5E-13,1E-13,5E-14,1E-14,5E-15,1E-15,5E-16,1E-16,5E-17,1E-17,5E-18];

% % 初始化结果数组
% n_values = zeros(length(y_values), length(D_values));

% 解方程并填充结果数组
for i = 1:length(x_values)
        y_solution = vpasolve(subs(equation, x, x_values(i)), y);%通过在vpasolve 函数中设置 '3000' 参数，提供一个包含初始值的结构体，其中包含变量的初始猜测。这可能有助于算法更容易找到解。 
        %如果没有设置'3000'这个猜想值，只要n值超过2000就会出现空集（没有解）
%subs(equation,[D,y],[D_values(j),y_values(i)])：这部分将值D_values(j)和y_values(i)代入符号方程方程。 它用循环当前迭代时的特定值替换符号变量D和y。  
%vpasolve（。..，n）：vpasolve函数用于求解变量n的符号方程，第一个参数是代入特定值后获得的方程，第二个参数是寻求解的变量（在本例中为n）。
        % 检查解集是否为空
        if isempty(y_solution)
            y_values(i) = NaN; % 或者其他你认为合适的值   如果 vpasolve 返回空解集，表示方程在特定的参数组合下可能没有实数解。
        else
            y_values(i) = double(y_solution);
        end
end

% 绘制3D图
figure;
% y_values_1 = repmat(1e-16,13,1)';%重复九个元素，是为了使得其标量的长度与D_values相一致； 右上角有小点 是转置的意思；
plot(x_values,  y_values);%plot是二维点或线图；
xlabel('x');
ylabel('y');
title('2D Relationship between y and x');

ax = gca;
% set(ax,'xlim',[30,200],'xtick',[20:20:200]);
% set(ax,'Xscale','log') 
% xticks = [1e-8,1e-7,1e-6,1e-5];% 1e-6,1e-5,1e-4,1e-3,1e-2 
% 
% xticklabels = arrayfun(@(x) sprintf('%.0e', x), xticks, 'UniformOutput', false); %将1e-13替换成0 % xticklabels(strcmp(xticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
% set(ax,'XTick',xticks,'XTickLabel',xticklabels); 
% set(ax,'XLim',[min(xticks), max(xticks)]); 

set(ax,'Xscale','log') 
xticks = [1e-18,1e-17,1e-16,1e-15,1e-14,1e-13,1e-12];% 1e-6,1e-5,1e-4,1e-3,1e-2 
xticklabels = arrayfun(@(x) sprintf('%.0e', x), xticks, 'UniformOutput', false); %将1e-13替换成0 % xticklabels(strcmp(xticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'XTick',xticks,'XTickLabel',xticklabels); 
set(ax,'XLim',[min(xticks), max(xticks)]); 

