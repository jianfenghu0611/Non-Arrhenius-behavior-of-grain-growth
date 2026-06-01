clear;
clc;
% 
% % % data = randn(100, 1);
% % % 
% % % data = 5 + 2 * randn(2, 2);
% % a = randn(5,5);%在MATLAB中，randn是一个用于生成服从标准正态分布（均值为0，标准差为1）的随机数的函数。它的名称"randn"代表"random normal"，即随机产生正态分布的随机数。
% % data = 10 + 3 * randn(5, 5);
% % 
% % data = randn(1000, 1); % 生成1000个服从标准正态分布的随机数
% % % histogram(data); % 绘制分布图
% % histogram(data, 'NumBins', 30);%函数的作用是绘制一个直方图，其中data是要绘制直方图的数据集，'NumBins'是一个可选参数，用于指定直方图的柱子数量。
% 
% data = 3 + randn(1000, 1); % 生成1000个服从标准正态分布的随机数
% histogram(data, 'BinLimits', [1, 5], 'BinWidth', 0.5); % 绘制分布图
% 
% % 
% % data = randn(1000, 1); % 原始数据矩阵
% % sorted_data = sort(data); % 将数据从小到大排列
% % new_data = sorted_data(801:end); % 去除后200个数据，重新建立矩阵

% point1 = [1, 2, 3]; % 第一个点的坐标
% point2 = [4, 6, 8]; % 第二个点的坐标
% distance = pdist2(point1, point2); % 计算两个点之间的圆心距
% 
% radius1 = 2; % 第一个球的半径
% radius2 = 3; % 第二个球的半径
% 
% if distance <= radius1 + radius2
%     disp('两个球相碰在一起');
% else
%     disp('两个球没有相碰在一起');
% end

% 第一个球的圆心坐标和半径
center1 = [1, 2, 3];
radius1 = 7;

% 第二个球的圆心坐标和半径
center2 = [4, 6, 8];
radius2 = 3;

% 计算两个球的圆心距
distance = norm(center1 - center2);

% 创建一个新的三维图
figure;

% 绘制第一个球的圆心
plot3(center1(1), center1(2), center1(3), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');

hold on;

% 绘制第二个球的圆心
plot3(center2(1), center2(2), center2(3), 'bo', 'MarkerSize', 10, 'MarkerFaceColor', 'b');

% 判断两个球是否相碰
if distance <= radius1 + radius2
    text((center1(1)+center2(1))/2, (center1(2)+center2(2))/2, (center1(3)+center2(3))/2, ...
        '两个球相碰', 'Color', 'r');
else
    text((center1(1)+center2(1))/2, (center1(2)+center2(2))/2, (center1(3)+center2(3))/2, ...
        '两个球不相碰', 'Color', 'r');
end

% 设置坐标轴标签
xlabel('X');
ylabel('Y');
zlabel('Z');

% 设置图像标题
title('两个球是否相碰');

% 设置视角
view(3);

hold off;


