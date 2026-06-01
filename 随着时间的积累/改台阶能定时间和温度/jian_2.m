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

T = 950;
epsilon =4.95e-12;

M = c2 * exp(-ae*c1/T);

D_0 = [3e-8:0.6e-8:1.439e-7];%初始的晶粒尺寸 %965-[4e-8:1.28e-8:1.424e-7,1.5583e-7]; 975-[4e-8:1.54e-8:1.7865e-7] 1000-[4e-8:1.46e-8:1.715e-7]; 925-[3e-8:0.5e-8:1.1917e-7]
D_0_1 = [30:6:143.9];%设置x轴的值 % %975-[40:15.4:178.65]  965-[40:12.8:142.4,155.83]; 1000-[40:14.6:171.5]  925-[30:5:119.17] 950-
d_min = 2.74e-8;%实验数据晶粒最小值 %965-3.071e-8; 975-3.243e-8; 1000-2.697e-8;  925-2.8e-8; 950-2.74e-8;

n_suiji = zeros(1,length(D_0));%记录所有的n随机值，可索引里面的值来判断每一个随机值。
D_y = zeros(1,length(D_0));
y = [0:300:50000];
z_value_pan = zeros(length(y),length(D_0));
Z = zeros(length(y), length(D_0));
for i = 1:length(y)
   
     y_value = y(i);
    
    for j = 1:length(D_0)
        D_0_value = D_0(j);
        if D_0_value == 4e-8
             n_value = 1.1;
             D0 = D_0_value;
        else

            if i == 2%第一次长，记录下随机值；
                D0 = Z(i-1,j);
                n_max = D0/d_min;
                n_value = unifrnd(1.05,n_max);
                n_suiji(j) = n_value;
                D_y(j) = D0/n_value; %记录下一开始生长晶粒所挨的相邻晶粒。（记录所处的环境）

                z_value = M*r*(n_value-1)*1/D_0_value*exp(-C*epsilon*D_0_value/(T*(n_value-1)));
                z_value_pan(1,j) = z_value;
            elseif i == 3%判断是否生长
                D0 = Z(i-1,j);
                b = z_value_pan(1,j);
                if  b <= 1E-13
                    n_value = n_suiji(j);
                else
                    n_max = D0/d_min;
                    n_min = D0/D_0_value;
                    n_value = unifrnd(n_min,n_max);
                end
            elseif i > 3
                D0 = Z(i-1,j);
                n_value_0 = D0/D_y(j);%有了这个判断，才会出现孕育期；就是未长的晶粒一直为判读是否已经转化为生长晶粒；而已经生长晶粒每次判断肯定都是长的；
                z_value = M*r*(n_value_0-1)*1/D0*exp(-C*epsilon*D0/(T*(n_value_0-1)));
                z_value_pan(i-2,j) = z_value;        
                b = z_value_pan(i-2,j);
                if  b <= 1E-13
%                     n_value = n_suiji(j);% 这里就是停滞后还用n值的随机值；
                      n_value = n_value_0;% 这里是用停滞中的晶粒还是会缓慢生长，运用变化中的n值；
                else
                    n_max = D0/d_min;
                    n_min = D0/D_0_value;

                     if n_max < 1300
                         n_value = unifrnd(n_min,n_max);
                     else 
                         n_value = unifrnd(2,5);
                    end

                end

            else 
                n_value = 1.15;
                D0 = D_0_value;
            end 
         end
      

            s_value = c2 * exp(-ae*c1/T) * r * (n_value - 1);
            c_value = C * epsilon ./ [T * (n_value - 1)];

            
            j_value = s_value;
            f_value = c_value;
            x_value = fzero(@(x) my_fun(x, f_value, j_value, y_value, D0), 1E-10);
          if i>1  
            if  isnan(x_value) || isinf(x_value) 
                x_value = Z(i-1,j);
            end
          else
              if isnan(x_value) || isinf(x_value) %一开始它就会计算有NaN，所以这里给一个判断；让它等于原始值。
                x_value = D_0_value;
              end
          end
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
set(ax,'ylim',[0,51000],'ytick',[0:10000:51000]);
ax.YAxis.Exponent = 0;%加入这一行使得y轴坐标没有使用科学计数法来显示。
set(ax,'xlim',[30,205],'xtick',[20:10:205]);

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

