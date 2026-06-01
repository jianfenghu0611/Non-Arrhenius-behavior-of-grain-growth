%以这个为主；最新完善
clear;
clear gce;
clc;
close all;


C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
r = 0.1;
ae = 70;
T = 975;
epsilon =3.95e-12;

M = c2 * exp(-ae*c1/T);

D0_min = 2e-8;%初始的晶粒尺寸

t = [0:12:900];

z_value_pan = zeros(1,61);%改改    记录第一次不同晶粒计算的初始速度，来判断后续它是否会一直生长或者停滞。
Z = zeros(length(t), 61);
A = zeros(1,61);%改改     记录碰撞的颗粒是哪一个
t_peng = zeros(1,length(t));

mu = 6; % 均值
sigma = 33; % 标准差
data = [];
while length(data) < 118
    temp = abs(mu + sigma*randn(100, 1)); % 生成一百个数据  Matlab中，可以使用randn函数来生成服从标准正态分布的随机数。
    temp(temp < 2 | temp > 20) = []; % 删除小于1和大于4的值
    data = [data; temp];%把两次的数据给整合到一起
end
data = 0.01*data(1:118); % 截取前两百个数据   前面乘以0.01是因为我定义一个空间为20*20*20um（单位um） 要变成nm单位就要乘以0.01.
histogram(data, 'BinLimits', [0.01, 0.2], 'BinWidth', 0.02); % 绘制分布图

pause(1.5);

sorted_data = sort(data); % 将数据从小到大排列

new_data = sorted_data(58:end); % 改改    去除后200个数据，重新建立矩阵


x = randi([1, 30], 1, 61);%x、y、z分别会生成1-30范围内的60个随机点
y = randi([1, 30], 1, 61);
z = randi([1, 30], 1, 61);

% 创建一个矩阵来存储每个点的坐标
points = [x; y; z];

% 随机选择其中的61个点
indices = randperm(61, 61);%改改
selected_points = points(:, indices);

for i = 1:length(t)
     y_value = t(i);
%    for j = 1:length(selected_points)
    
      for k = 1:length(new_data)
        D_0_value = 1E-6*new_data(k);%因为数值取出来的是半径，但带入公式计算的是直径
     

            if i == 2
                D0 = Z(i-1,k);
                n_max = D0/D0_min;
                n_value = n_max;
                n_suiji(1,k) = n_value;
%                 z_value = M*r*(n_suiji-1)*1/D_0_value*exp(-C*epsilon*D_0_value/(T*(n_suiji-1)));
                z_value_pan(k) = 1.1e-13;%区别于之前的晶粒生长程序，这里所选出来的点直接都是判断为—都是生长的晶粒。
            elseif i > 2
                D0 = Z(i-1,k);
                b = z_value_pan(k);
                    a = A(k);
                    if k == a
                        n_value = unifrnd(2,5);
                    else

                        if  b <= 1E-13
                            n_value = n_suiji;
                        else
                            n_max = D0/D0_min;
                            n_min = n_suiji(k);
        
                             if n_max > 2000
                                  n_value = unifrnd(2,5);
                             else 
                                 n_value = unifrnd(n_min,n_max);
                            end
        
                        end
                    end
               
                
            else 
               n_value = 1.5;
               D0 = D_0_value;
            end 

     
            s_value = c2 * exp(-ae*c1/T) * r * (n_value - 1);
            c_value = C * epsilon ./ [T * (n_value - 1)];

            
            j_value = s_value;
            f_value = c_value;
            x_value = fzero(@(x) my_fun(x, f_value, j_value, y_value, D0), 1E-10);
            
            if  isnan(x_value) || isinf(x_value)
                x_value = Z(i-1,k);
            end
            
            Z(i,k) = x_value;
        
    
           pointIndex = k;

           pointsize = 1E6*x_value/2;
           xCoord = selected_points(1, pointIndex);
           yCoord = selected_points(2, pointIndex);
           zCoord = selected_points(3, pointIndex);

           [x1, y1, z1] = sphere;
           x1 = x1 * pointsize + xCoord;
           y1 = y1 * pointsize + yCoord;
           z1 = z1 * pointsize + zCoord;

%            color = rand(1, 3);  % 随机生成一个RGB颜色
%            color = [0.1 0.1 0.5];%只有一个颜色
           color_1 = [0 0.4470 0.7410;0.4660 0.6740 0.1880;0.9290 0.6940 0.1250];%RGB三元组 颜色分别为蓝、绿、黄  红[0.6350 0.0780 0.1840]
           color = color_1(randperm(3,1),:);%只选上面三种颜色；
           surf(x1, y1, z1,'FaceColor', color,'EdgeColor', 'none', 'FaceAlpha', 0.5);
           if i == length(t) %如果没有这个if语句，那么就可以看到整个晶粒生长的过程。因为每长大一次，都会记录下来。
            hold on;   
           end
         
           pause(0.01); % 添加延迟，以观察尺寸变化
      end
           for q = 1:61
           point1 = selected_points(:,q);

             for d = 1:61
                if q ~= d
                point2 = selected_points(:,d);
                distance = norm(point1 - point2);
                radius1 = Z(i,q)*1E6/2;%半径要除以2
                radius2 = Z(i,d)*1E6/2;
                 if distance <= radius1 + radius2
                    disp('两个球相碰在一起');  %使得n值变小；
                    A(q) = q;%记录有哪个球相撞到一起；
                    t_peng(i) = y_value;
                else
                    disp('两个球没有相碰在一起');%n值还是遵循min-max的范围值。
                 end
                else
                continue;%continue语句用于跳过当前循环中的剩余代码，直接进入下一次循环。在这段代码中，如果q等于d，即两个球是同一个球，那么会直接跳过当前循环，进入下一次循环。
                end
               
             end
           end   
           hold on;%这样子写，既可以看到晶粒生长的过程，也可以只保留最后一张晶粒生长的图形；
           if i == length(t)-1
               clf;
           end
%            if i == length(t)%加这一段if就只有最后的图形保留
%             hold on;   
%            end
end


% 设置视角
view(3);
 ax = gca;
 set(ax,'xlim',[0,30],'xtick',[0:5:30]);
 set(ax,'ylim',[0,30],'ytick',[0:5:30]);
 set(ax,'zlim',[0,30],'ztick',[0:5:30]);
%  set(ax,'xlim',[-25,50],'xtick',[-25:5:50]);
%  set(ax,'ylim',[-25,50],'ytick',[-25:5:50]);
%  set(ax,'zlim',[-25,50],'ztick',[-25:5:50]);

function result = my_fun(x, f_value, j_value, y_value, D0)
    tmp = exp(f_value*x) * (f_value*x-1) - exp(f_value*D0) * (f_value*D0-1)-(f_value*f_value*j_value)*y_value;
      if isnan(tmp) || isinf(tmp)
      result = 1E-10;  % 当函数值为 NaN 或 Inf 时，返回一个较大的值
      else
    result = tmp;
      end
   
end
