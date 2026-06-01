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
T = 965;
epsilon = 4.5e-12;

M = c2 * exp(-ae*c1/T);

D_0 = [3e-8:5e-8:2e-7];%初始的晶粒尺寸
D_0_1 = [30:5:200];%设置x轴的值

z_value_pan = zeros(1,length(D_0));%记录第一次不同晶粒计算的初始速度，来判断后续它是否会一直生长或者停滞。
n_suiji = zeros(1,length(D_0));%记录所有的n随机值，可索引里面的值来判断每一个随机值。
y = [0:300:600];

Z = zeros(length(y), length(D_0));
for i = 1:length(y)
   
     y_value = y(i);
    
    for j = 1:length(D_0)
        D_0_value = D_0(j);
        if D_0_value == 3e-8
             n_value = 1.1;
             D0 = D_0_value;
        else

            if i == 2
                D0 = Z(i-1,j);
                n_max = D0/Z(i-1,1);
                n_value = unifrnd(1.05,n_max);
                n_suiji(j) = n_value;
                z_value = M*r*(n_value-1)*1/D_0_value*exp(-C*epsilon*D_0_value/(T*(n_value-1)));
                z_value_pan(j) = z_value;
            elseif i > 2
                D0 = Z(i-1,j);
                b = z_value_pan(j);
                if  b <= 1E-13
                    n_value = n_suiji(j);
                else
                    n_max = D0/Z(i-1,1);
                    n_min = D0/D_0_value;

                     if n_max < 1300
                         n_value = unifrnd(n_min,n_max);
                         N(i,j) = n_value;
                     else 
                         n_value = unifrnd(2,5);
                    end

                end
            else 
                n_value = 1.2;
                D0 = D_0_value;
            end 
         end
      

            s_value = c2 * exp(-ae*c1/T) * r * (n_value - 1);
            c_value = C * epsilon / [T * (n_value - 1)];

            
            j_value = s_value;
            f_value = c_value;
            x_value = fzero(@(x) my_fun(x, f_value, j_value, y_value, D0), 1E-10);
%           if i>1  
            if  isnan(x_value) || isinf(x_value) 
                x_value = Z(i-1,j);
            end
%           end
            Z(i,j) = x_value;
        
     end
end

[X,Y] = meshgrid(D_0_1, y);
surf(X, Y, Z);
xlabel('D0(nm)');
ylabel('t(s)');
zlabel('D(m)');
title('Three-Dimensional Numerical Fitting Curve');

ax = gca;
set(ax,'ylim',[0,40000],'ytick',[0:5000:40000]);
ax.YAxis.Exponent = 0;%加入这一行使得y轴坐标没有使用科学计数法来显示。
set(ax,'xlim',[30,210],'xtick',[20:10:210]);

set(ax,'Zscale','log')
zticks = [1e-8, 1e-7,1e-6,1e-5,1e-4,1e-3];
zticklabels = arrayfun(@(x) sprintf('%.0e', x), zticks, 'UniformOutput', false);
set(ax,'ZTick',zticks,'ZTickLabel',zticklabels);
set(ax,'ZLim',[min(zticks), max(zticks)])

% shading interp;

function result = my_fun(x, f_value, j_value, y_value, D0)
    tmp = exp(f_value*x) * (f_value*x-1) - exp(f_value*D0) * (f_value*D0-1)-(f_value*f_value*j_value)*y_value;
      if isnan(tmp) || isinf(tmp)
      result = 1E-10;  % 当函数值为 NaN 或 Inf 时，返回一个较大的值
      else
      result = tmp;
      end
   
end

