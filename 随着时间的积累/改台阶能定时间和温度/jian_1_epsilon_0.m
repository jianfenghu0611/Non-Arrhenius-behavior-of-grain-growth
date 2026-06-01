%最终改进版本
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
epsilon =0;
Dmin = 3e-8;
M = c2 * exp(-ae*c1/T);

D_0 = [4e-8:0.5e-8:2e-7];%初始的晶粒尺寸
D_0_1 = [40:5:200];%设置x轴的值

n_value_suiji = zeros(1,length(D_0));%记录所有的n随机值，可索引里面的值来判断每一个随机值。
D_y = zeros(1,length(D_0));
y = [0:500:10000];
% z_value_pan = zeros(length(y),length(D_0));
Z = zeros(length(y), length(D_0));
for i = 1:length(y)
   
     y_value = y(i);
    
    for j = 1:length(D_0)
            if i == 1
            Z(i,j) = D_0(j);
            elseif i == 2 
                D_0_value = D_0(j);
                n_max = D_0_value/Dmin;
                n_value = unifrnd(1.3,n_max);
                n_value_suiji(1,j) = n_value;
                s_value = M * r * (n_value - 1);                           
                j_value = s_value;
    
                x_value = fzero(@(x) my_fun1(x, j_value, y_value, D_0_value), 1e-3);
                 if x_value > 0
                    Z(i,j) = x_value;
                end
%             Z(i,j) = x_value;
            else
                D_0_value = D_0(j);
                D0 = Z(i-2,j);
                D0_1 = Z(i-1,j);
                n_value = n_value_suiji(1,j);
                s_value = M * r * (n_value - 1);                           
                j_value = s_value;
    
                x_value = fzero(@(x) my_fun1(x, j_value, y_value, D_0_value), 1e-3);
                 if x_value > 0
                    Z(i,j) = x_value;
                 end
            end
     end
end

[X,Y] = meshgrid(D_0_1, y);
surf(X, Y, Z);
xlabel('D0(nm)');
ylabel('t(s)');
zlabel('D(m)');
title('Three-Dimensional Numerical Fitting Curve');

ax = gca;
set(ax,'ylim',[0,10000],'ytick',[0:1000:10000]);
ax.YAxis.Exponent = 0;%加入这一行使得y轴坐标没有使用科学计数法来显示。
set(ax,'xlim',[30,205],'xtick',[20:10:205]);

set(ax,'Zscale','log')
zticks = [1e-8, 1e-7,1e-6,1e-5,1e-4,1e-3,1e-2,1e-1];
zticklabels = arrayfun(@(x) sprintf('%.0e', x), zticks, 'UniformOutput', false);
set(ax,'ZTick',zticks,'ZTickLabel',zticklabels);
set(ax,'ZLim',[min(zticks), max(zticks)])

% shading interp;

function result = my_fun1(x, j_value, y_value, D_0_value)
    tmp = 1/2*x*x - 1/2*D_0_value*D_0_value - j_value*y_value;
    result = tmp;
end
