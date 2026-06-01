clear;
clc;
close all;


C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
r = 0.1;
ae = 100;
T = 1150;
epsilon = 6e-12;

M = c2 * exp(-ae*c1/T);

D_0 = [2e-8:0.5e-8:6e-8];%初始的晶粒尺寸

y = [0:600:30000];

Z = zeros(length(y), 20);



mu = 2; % 均值
sigma = 1; % 标准差
data = [];
while length(data) < 100
    temp = abs(mu + sigma*randn(100, 1)); % 生成一百个数据
    temp(temp < 1 | temp > 4) = []; % 删除小于1和大于4的值
    data = [data; temp];%把两次的数据给整合到一起
end
data = 0.01*data(1:100); % 截取前一百个数据
histogram(data, 'BinLimits', [0.01, 0.04], 'BinWidth', 0.005); % 绘制分布图

pause(1.5);

sorted_data = sort(data); % 将数据从小到大排列

new_data = sorted_data(91:end); % 去除后200个数据，重新建立矩阵


x = randperm(20);
y = randperm(20);
z = randperm(20);

% 创建一个矩阵来存储每个点的坐标
points = [x; y; z];

% 随机选择其中的10个点
indices = randperm(20, 10);
selected_points = points(:, indices);

% 绘制散点图
% scatter3(x, y, z);

% 时间间隔为1
% time = 0:10;
% for i = 1:length(time)
    for j = 1:length(selected_points)
           pointIndex = j;
%         t = time(i);
%         a = new_data(j);
%         if t == 0
           pointsize = new_data(j);
%         else
%            pointsize = pointSize(a);
%         end
           xCoord = points(1, pointIndex);
           yCoord = points(2, pointIndex);
           zCoord = points(3, pointIndex);

           [x1, y1, z1] = sphere;
           x1 = x1 * pointsize + xCoord;
           y1 = y1 * pointsize + yCoord;
           z1 = z1 * pointsize + zCoord;
           surf(x1, y1, z1, 'FaceColor', 'r', 'EdgeColor', 'none', 'FaceAlpha', 0.9);

% 
%            scatter3(xCoord, yCoord, zCoord, 'filled', 'SizeData', pointsize);
           hold on;
           pause(0.5); % 添加延迟，以观察尺寸变化
%            hold off;
    end
    for i = 1:10
        point1 = points(:,i);

        for d = 1:10
            if i ~= d
            point2 = points(:,d);
            distance = norm(point1 - point2);
            radius1 = new_data(i);
            radius2 = new_data(d);
             if distance <= radius1 + radius2
                disp('两个球相碰在一起');  %使得n值变小；
            else
                disp('两个球没有相碰在一起');%n值还是遵循min-max的范围值。
             end
            else
            continue;
            end
 
        end
    end

% 设置视角
view(3);

% end

% % 定义线性函数来控制点的尺寸
% function size = pointSize(a)
%     size =50*a; % 线性函数
% end
