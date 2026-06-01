%定义D 和 n的范围，利用公式算出台阶能值  
%定义一个最小的D值，利用D值来定义n值的范围出来；
clear; 
clc; 
close all;

% 定义符号变量 
syms n D y  

C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
T = 1000;
r = 0.1;
ae = 70;

M = c2 * exp(-ae*c1/T);

C1 = [1E-7,1E-13,1E-19];

% % 定义方程
% equation = M*r*(n-1)/D*exp(-C*y*D/(n-1)) == C1;

% 初始化数组
D_values = [2e-8:2e-8:1e-7,3e-7:2e-7:1e-6, 3e-6:2e-6:1e-5];%, 3e-7:2e-7:1e-6, 3e-6:2e-6:1e-5
d_min = 1e-8;
n_range_all = [];
y_values = [];

% 初始化结果数组

for k = 1:length(C1)
    C1_value = C1(k);
    % 定义方程
    equation = M*r*(n-1)/D*exp(-C*y*D/(n-1)) == C1_value;
    % 解方程并填充结果数组
    for i = 1:length(D_values)
        d_value = D_values(i);
        n_max = d_value / d_min;
        n_range = linspace(1.1,n_max,20);
        n_range_all = [n_range_all;n_range];
        for j = 1:length(n_range)
            n_value = n_range(j);
            y_solution = vpasolve(subs(equation, [D, n], [d_value, n_value]), y);%通过在vpasolve 函数中设置 '3000' 参数，提供一个包含初始值的结构体，其中包含变量的初始猜测。这可能有助于算法更容易找到解。 
            %如果没有设置'3000'这个猜想值，只要n值超过2000就会出现空集（没有解）
    %subs(equation,[D,y],[D_values(j),y_values(i)])：这部分将值D_values(j)和y_values(i)代入符号方程方程。 它用循环当前迭代时的特定值替换符号变量D和y。  
    %vpasolve（。..，n）：vpasolve函数用于求解变量n的符号方程，第一个参数是代入特定值后获得的方程，第二个参数是寻求解的变量（在本例中为n）。
            % 检查解集是否为空
            if isempty(y_solution)
                y_values(i, j) = NaN; % 或者其他你认为合适的值   如果 vpasolve 返回空解集，表示方程在特定的参数组合下可能没有实数解。
            else
                y_values(i, j) = double(y_solution);
            end
        end
    end
    D_values_reshaped = repmat(D_values',1,20);%这是一个重复矩阵函数repmat 右上角有'是表示转置的意思，加上这个才可以变成5*20的矩阵，否者就是20*5的矩阵；
    surf(D_values_reshaped, n_range_all, y_values);
    xlabel('D');
    ylabel('n');
    zlabel('y');
    title('3D Relationship between D, y, and n');
    hold on;
    n_range_all = [];%加入这一行就是让之前n_range_all矩阵中有数值，再在清空，变成零矩阵；这样子再次for循环，存入的数据就不会重合到一起，就不会报错，surf函数画图的维度不一致的情况出来；
end
% 绘制3D图
% [X,Y] = meshgrid(D_values,n_range_all);
% 将D_values变成一个5x20的矩阵
% D_values_reshaped = repmat(D_values',1,20);%这是一个重复矩阵函数repmat 右上角有'是表示转置的意思，加上这个才可以变成5*20的矩阵，否者就是20*5的矩阵；
% surf(D_values_reshaped, n_range_all, y_values);
% xlabel('D');
% ylabel('n');
% zlabel('y');
% title('3D Relationship between D, y, and n');

ax = gca;
%  set(ax,'xlim',[30,200],'xtick',[20:20:200]);

set(ax,'Xscale','log') 
xticks = [2e-8,1e-7,1e-6,1e-5];% 1e-6,1e-5,1e-4,1e-3,1e-2 
xticklabels = arrayfun(@(x) sprintf('%.0e', x), xticks, 'UniformOutput', false); %将1e-13替换成0 % xticklabels(strcmp(xticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'XTick',xticks,'XTickLabel',xticklabels); 
set(ax,'XLim',[min(xticks), max(xticks)]); 
set(gca,'XDir','reverse');%对X方向反转


set(ax,'Zscale','log')
zticks = [1e-19,1e-18,1e-17,1e-16,1e-15,1e-14,1e-13];% 1e-6,1e-5,1e-4,1e-3,1e-2
zticklabels = arrayfun(@(x) sprintf('%.0e', x), zticks, 'UniformOutput', false);
%将1e-13替换成0
% zticklabels(strcmp(zticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'ZTick',zticks,'ZTickLabel',zticklabels);
set(ax,'ZLim',[min(zticks), max(zticks)]);

