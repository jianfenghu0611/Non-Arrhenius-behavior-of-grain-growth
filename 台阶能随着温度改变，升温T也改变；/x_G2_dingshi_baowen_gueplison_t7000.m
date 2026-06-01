clear;
clear gce;
clc;
close all;

C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
n = linspace(1.1, 2.7, 12);
r = 0.1;
ae = 100;
D0 = 3E-8;

y = [0:600:10000];

Z = zeros(length(y), length(n));
for i = 1:length(y)
    T = y(i)/6+600;%从600℃开始烧结；每600s升温100℃，即升温速率大致为10℃/min;
    epsilon = 3E-11 / (1 + T/300);%这里大致的意思，就是让台阶能随着温度的升高而降低；
%     epsilon = 0.5E-11 / (1 + y(i)/700); % 根据y的值计算epsilong的值

    if y(i) >= 2400  %给一个判断，就是达到某个温度，固定住温度，也固定住了台阶能；
        T = 1000;
        epsilon =2.615E-12;
    end
    if y(i) >= 7000
        n = linspace(1.1, 3.7, 18);
    end
    s = c2 * exp(-ae*c1/T) * r * (n - 1);
    c = C * epsilon ./ [T * (n - 1)];
    
    for j = 1:length(n)
%         for f = 1:length(c)
            y_value = y(i);
            j_value = s(j);
            f_value = c(j);
            x_value = fzero(@(x) my_fun(x, f_value, j_value, y_value, D0), 1E-10);
            
            Z(i,j) = x_value;
%         end
    end
end

[X,Y] = meshgrid(n, y);
surf(X, Y, Z);
xlabel('n');
ylabel('t');
zlabel('D');
title('Three-Dimensional Numerical Fitting Curve');

ax = gca;
set(ax,'ylim',[0,15000],'ytick',[0:600:15000]);
set(ax,'xlim',[1,4],'xtick',[1:1:4]);

set(ax,'Zscale','log')
zticks = [1e-9, 1e-8, 1e-7, 1e-6, 1e-5];
zticklabels = arrayfun(@(x) sprintf('%.0e', x), zticks, 'UniformOutput', false);
set(ax,'ZTick',zticks,'ZTickLabel',zticklabels);
set(ax,'ZLim',[min(zticks), max(zticks)])

function result = my_fun(x, f_value, j_value, y_value, D0)
    tmp = exp(f_value*x) * (f_value*x-1) - exp(f_value*D0) * (f_value*D0-1)-(f_value*f_value*j_value)*y_value;
    result = tmp;
end
