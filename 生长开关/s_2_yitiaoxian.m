%定义D 和 台阶能的范围，利用公式算出n值---只画出一条直线；
%三维图   最开始的公式
clear; 
clc; 
close all;

% 定义符号变量 
syms n D y  

C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
T = 1050;
r = 0.1;
ae = 70;

M = c2 * exp(-ae*c1/T);

C1 = 1E-13;

% 定义方程
equation = M*r*(n-1)/D*exp(-C*y*D/(n-1)) == C1;

% 初始化数组
D_values = [2e-8:2e-8:1.8e-7,	2.00E-07	2.20E-07	2.40E-07	2.60E-07	2.80E-07	3.00E-07	3.20E-07	3.40E-07	3.50E-07	4.50E-07	5.50E-07 1E-06 2E-06 1E-05
];%, 2e-8:2e-8:1e-7, 3e-7:2e-7:1e-6,3e-6:2e-6:1e-5,1e-5:5e-6:4e-5 D_values = [2e-8:2e-8:1e-7, 1.5e-7:1.2e-7:7e-7,7e-7:1e-7:1e-6,1e-6:1e-7:2e-6,2.5e-6:1e-6:1e-5];  %[2e-8:2e-8:1e-7, 3e-7:2e-7:1e-6,3e-6:2e-6:1e-5]   2e-8:2e-8:1e-7, 1.5e-7:1.2e-7:7e-7,7e-7:1e-7:1e-6,1e-6:1e-7:2e-6,2.5e-6:1e-6:1e-5
y_values = [1.5e-16];%1.5e-16,2.5e-16 ,4.25e-15 1.35e-15,

% 初始化结果数组
n_values = zeros(length(y_values), length(D_values));

% 解方程并填充结果数组
for i = 1:length(y_values)
    for j = 1:length(D_values)
        n_solution = vpasolve(subs(equation, [D, y], [D_values(j), y_values(i)]), n,3000);%通过在vpasolve 函数中设置 '3000' 参数，提供一个包含初始值的结构体，其中包含变量的初始猜测。这可能有助于算法更容易找到解。 
        %如果没有设置'3000'这个猜想值，只要n值超过2000就会出现空集（没有解）
%subs(equation,[D,y],[D_values(j),y_values(i)])：这部分将值D_values(j)和y_values(i)代入符号方程方程。 它用循环当前迭代时的特定值替换符号变量D和y。  
%vpasolve（。..，n）：vpasolve函数用于求解变量n的符号方程，第一个参数是代入特定值后获得的方程，第二个参数是寻求解的变量（在本例中为n）。
        % 检查解集是否为空
        if isempty(n_solution)
            n_values(i, j) = NaN; % 或者其他你认为合适的值   如果 vpasolve 返回空解集，表示方程在特定的参数组合下可能没有实数解。
        else
            n_values(i, j) = double(n_solution);
        end
    end
end

% 绘制3D图
figure;
y_values_1 = repmat(y_values,22,1)';%重复九个元素，是为了使得其标量的长度与D_values相一致； 右上角有小点 是转置的意思；
plot3(D_values, n_values, y_values_1);%plot3是三维点或线图；
xlabel('D');
ylabel('n');
zlabel('y');
title('3D Relationship between D, y, and n');

ax = gca;
% set(ax,'xlim',[30,200],'xtick',[20:20:200]);
set(ax,'Xscale','log') 
xticks = [1e-8,1e-7,1e-6,1e-5];% 1e-6,1e-5,1e-4,1e-3,1e-2 

xticklabels = arrayfun(@(x) sprintf('%.0e', x), xticks, 'UniformOutput', false); %将1e-13替换成0 % xticklabels(strcmp(xticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'XTick',xticks,'XTickLabel',xticklabels); 
set(ax,'XLim',[min(xticks), max(xticks)]); 
set(gca,'XDir','reverse');%对X方向反转

set(ax,'Zscale','log') 
zticks = [1e-18,1e-17,1e-16,1e-15];% 1e-6,1e-5,1e-4,1e-3,1e-2 
zticklabels = arrayfun(@(x) sprintf('%.0e', x), zticks, 'UniformOutput', false); %将1e-13替换成0 % xticklabels(strcmp(xticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'ZTick',zticks,'ZTickLabel',zticklabels); 
set(ax,'ZLim',[min(zticks), max(zticks)]); 

