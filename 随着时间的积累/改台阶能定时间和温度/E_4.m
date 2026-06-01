clear;
clear gce;
clc;
close all;

C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
r = 0.1;
ae = 100;
T = 1150;
epsilon = 1e-12;

M = c2 * exp(-ae*c1/T);

D_0 = [2e-8,4e-8];%,5e-8,6e-8,7e-8,8e-8,9e-8,1e-7;,6e-8,8e-8,1e-7

y = [0:300:30000];

Z = zeros(length(y), length(D_0));
for i = 1:length(y)
   
     y_value = y(i);
    
    for j = 1:length(D_0)
        D_0_value = D_0(j);
%         D0 = D_0_value;
        if D_0_value == 2e-8
%               if i == 2
%                 D0 = Z(i-1,j);
% %                 n_max = D0/1.8e-8;
%                 n_value = 1.1;
%              elseif i >2
%                 D0 = Z(i-1,j);
%                 D1 = Z(i-2,j);
%                 bi = D0 / D1;
%                 if bi <= 1.003
%                     n_value = 1.1;
%                 else 
%                     n_max = D0/2e-8;
%                      if n_max > 2000
%                         n_max = 5;
%                     end
%                     n_value = unifrnd(1.1,n_max); 
%                 end
%             else 
                n_value = 1.1;
                D0 = D_0_value;
             

        elseif D_0_value == 3e-8
             if i == 2
                D0 = Z(i-1,j);
                n_max = D0/Z(i-1,1);
                n_value = unifrnd(1.05,n_max);
             elseif i > 2
                D0 = Z(i-1,j);
                D1 = Z(i-2,j);
                bi = D0 / D1;
                 if bi <= 1.003
                    n_value = 1.3;
                 else
                   n_max = D0/Z(i-1,1);
                    if n_max > 2000
                        n_max = 5;
                    end
                   n_value = unifrnd(1.05,n_max);
                 end
            else 
                n_value = 1.1;
                D0 = D_0_value;
            end
            
        elseif D_0_value == 4e-8
            if i == 2
                D0 = Z(i-1,j);
                n_max = D0/Z(i-1,1);
                n_value = unifrnd(1.05,n_max);
                n_suiji = n_value;
                z_value = M*r*(n_suiji-1)*1/D_0_value*exp(-C*epsilon*D_0_value/(T*(n_suiji-1)));
            elseif i > 2
                D0 = Z(i-1,j);
       
                if  z_value <= 1E-13
                    n_value = n_suiji;
                else
                    n_max = D0/Z(i-1,1);
                    n_min = D0/D_0_value;
                    n_min_1 = D0/1e-7;

                     if n_max <=  5
                         n_value = unifrnd(n_min,n_max);
                     elseif n_max > 5 && n_max < 2000
                         n_value = unifrnd(n_min_1,n_max);
                     elseif n_max > 2000
                         n_value = unifrnd(2,5);
                    end
%                     n_value = unifrnd(n_min,n_max);
                end
            else 
                n_value = 1.1;
                D0 = D_0_value;
            end 
         elseif D_0_value == 5e-8
            if i == 2
                D0 = Z(i-1,j);
                n_max = D0/Z(i-1,1);
                n_value = unifrnd(1.05,n_max);
            elseif i > 2
               D0 = Z(i-1,j);
               D1 = Z(i-2,j);
               bi = D0 / D1;
                 if bi <= 1.01
                    n_value = 1.7;
                 else
                   n_max = D0/Z(i-1,1);
                    n_min = D0/D_0_value;
                    n_min_1 = D0/1e-7;
                     if n_max <=  5
                         n_value = unifrnd(n_min,n_max);
                     elseif n_max > 5 && n_max < 2000
                         n_value = unifrnd(n_min_1,n_max);
                     elseif n_max > 2000
                         n_value = unifrnd(2,5);
                     end
                 end 
             end
        elseif D_0_value == 6e-8
            if i == 2
                D0 = Z(i-1,j);
                n_max = D0/Z(i-1,1);
                n_value = unifrnd(1.05,n_max);
            elseif i > 2
                D0 = Z(i-1,j);
%                 D1 = Z(i-2,j);
                bi = D0 /D_0_value;
                 if bi <= 1.01
                    n_value = 1.8;
                 else
                   n_max = D0/Z(i-1,1);
                   n_min = D0/D_0_value;
                   n_min_1 = D0/1e-7;
                     if n_max <=  5
                         n_value = unifrnd(n_min,n_max);
                     elseif n_max > 5 && n_max < 2000
                         n_value = unifrnd(n_min_1,n_max);
                     elseif n_max > 2000
                         n_value = unifrnd(2,5);
                     end
                 end
            else 
                n_value = 1.1;
                D0 = D_0_value;
            end 
         elseif D_0_value == 7e-8
            if i == 2
                D0 = Z(i-1,j);
                n_max = D0/Z(i-1,1);
                n_value = unifrnd(1.05,n_max);
            elseif i > 2
                D0 = Z(i-1,j);
                D1 = Z(i-2,j);
                bi = D0 / D1;
                 if bi <= 1.01
                    n_value = unifrnd(1.1,1.2);
                 else
                    n_max = D0/Z(i-1,1);
                     if n_max > 2000
                        n_max = 5;
                    end
                    n_value = unifrnd(1.05,n_max);
                 end
            else 
                n_value = 1.1;
                D0 = D_0_value;
            end 
        elseif D_0_value == 8e-8
            if i == 2
                D0 = Z(i-1,j);
                n_max = D0/Z(i-1,1);
                n_value = unifrnd(1.05,n_max);
            elseif i > 2
                D0 = Z(i-1,j);
%                 D1 = Z(i-2,j);
                bi = D0 / D_0_value;
                 if bi <= 1.01
                    n_value = 2.07;
                 else
                    n_max = D0/Z(i-1,1);
                    n_min = D0/D_0_value;
                    n_min_1 = D0/1e-7;
                     if n_max <=  5
                         n_value = unifrnd(n_min,n_max);
                     elseif n_max > 5 && n_max < 2000
                         n_value = unifrnd(n_min_1,n_max);
                     elseif n_max > 2000
                         n_value = unifrnd(2,5);
                    end
                 end
            else 
                n_value = 1.1;
                D0 = D_0_value;
             end 
        elseif D_0_value == 9e-8
            if i == 2
                D0 = Z(i-1,j);
                n_max = D0/Z(i-1,1);
                n_value = unifrnd(1.05,n_max);
            elseif i > 2
                D0 = Z(i-1,j);
                D1 = Z(i-2,j);
                bi = D0 / D1;
                 if bi <= 1.01
                    n_value = unifrnd(1.1,1.2);
                 else
                    n_max = D0/Z(i-1,1);
                     if n_max > 2000
                        n_max = 5;
                    end
                    n_value = unifrnd(1.05,n_max);
                 end
            else 
                n_value = 1.1;
                D0 = D_0_value;
            end 
        elseif D_0_value == 1e-7
             if i == 2
                D0 = Z(i-1,j);
                n_max = D0/Z(i-1,1);
                n_value = unifrnd(1.05,n_max);
             elseif i > 2
                D0 = Z(i-1,j);
%                 D1 = Z(i-2,j);
                bi = D0 / D_0_value;
                   if bi <= 1.01
                    n_value = 3.5;%之前是3.5
                   else
                   n_max = D0/Z(i-1,1);
                   n_min = D0/D_0_value;
                    
                     if n_max > 5 && n_max < 2000
                         n_value = unifrnd(n_min,n_max);
                     elseif n_max > 2000
                         n_value = unifrnd(2,5);
                     end
                   end
             else 
                n_value = 1.1;
                D0 = D_0_value;
            end 
        end
%      end
%   end

            s_value = c2 * exp(-ae*c1/T) * r * (n_value - 1);
            c_value = C * epsilon ./ [T * (n_value - 1)];

            
            j_value = s_value;
            f_value = c_value;
            x_value = fzero(@(x) my_fun(x, f_value, j_value, y_value, D0), 1E-10);
            
%             if i >= 2 && x_value < Z(i-1,j)
%                  x_value = Z(i-1,j);
%             end
            if  isnan(x_value) || isinf(x_value)
                x_value = Z(i-1,j);
            end
            Z(i,j) = x_value;
        
     end
end

[X,Y] = meshgrid(D_0, y);
surf(X, Y, Z);
xlabel('D0');
ylabel('t');
zlabel('D');
title('Three-Dimensional Numerical Fitting Curve');

ax = gca;
set(ax,'ylim',[0,32500],'ytick',[0:500:32500]);
set(ax,'xlim',[2e-8,1.2e-7],'xtick',[2e-8:2e-8:1.2e-7]);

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

% function result_v = my_fun1(n_value,d_value)
%     
%     z_value = M*r*(n_value-1)*1/d_value*exp(-C*epsilon*d_value/[T*(n_value-1)]);
%     
%     result_v = z_value;
% 
% 
% end
