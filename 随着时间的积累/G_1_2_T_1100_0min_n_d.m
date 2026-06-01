%随着y时间的积累，晶粒分布的晶粒生长情况；
clear;
clear gce;
clc;
close all;

C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
r = 0.1;
ae = 100;
epsilon = 2.3e-12;
D_0 = [2e-8,4e-8,6e-8,8e-8,1e-7];

D_min = 1.6e-8;

T =1100;
y = [0:600:3000];

Z = zeros(length(y), length(D_0));

    for j = 1:length(D_0)
        for i = 1:length(y)

        y_value = y(i);
        D_0_value = D_0(j);
        D0 = D_0_value;
        if D_0_value == 2e-8
            if i >1
                D0 = x_value;
                n_max = D0/D_min;
                n_value = unifrnd(1.01,n_max);
            else 
                n_value = 1.1;
            end
            
        elseif D_0_value == 4e-8
            if i >1
                D0 = x_value;
                n_max = D0/D_min;
                n_value = unifrnd(1.01,n_max);
            else 
                n_value = 1.1;
            end
        elseif D_0_value == 6e-8
            if i >1
                D0 = x_value;
                n_max = D0/D_min;
                n_value = unifrnd(1.01,n_max);
            else 
                n_value = 1.1;
            end
        elseif D_0_value == 8e-8
            if i >1
                D0 = x_value;
                n_max = D0/D_min;
                n_value = unifrnd(1.01,n_max);
            else 
                n_value = 1.1;
            end
        elseif D_0_value == 1e-7
             if i >1
                D0 = x_value;
                n_max = D0/D_min;
                n_value = unifrnd(1.01,n_max);
            else 
                n_value = 1.1;
            end
        end

            s_value = c2 * exp(-ae*c1/T) * r * (n_value - 1);
            c_value = C * epsilon ./ [T * (n_value - 1)];

            
            j_value = s_value;
            f_value = c_value;
            x_value = fzero(@(x) my_fun(x, f_value, j_value, y_value, D0), 1E-10);
            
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
set(ax,'ylim',[0,6500],'ytick',[0:600:6500]);
set(ax,'xlim',[2e-8,1.2e-7],'xtick',[2e-8:2e-8:1.2e-7]);

set(ax,'Zscale','log')
zticks = [1e-8, 1e-7,1e-6,1e-5];
zticklabels = arrayfun(@(x) sprintf('%.0e', x), zticks, 'UniformOutput', false);
set(ax,'ZTick',zticks,'ZTickLabel',zticklabels);
set(ax,'ZLim',[min(zticks), max(zticks)])

% shading interp;

function result = my_fun(x, f_value, j_value, y_value, D0)
    tmp = exp(f_value*x) * (f_value*x-1) - exp(f_value*D0) * (f_value*D0-1)-(f_value*f_value*j_value)*y_value;
    result = tmp;
end
