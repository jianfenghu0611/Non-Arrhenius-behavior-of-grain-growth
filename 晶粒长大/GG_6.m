clear;
clc;
close all;

% 创建一个矩阵来存储每个点的坐标
points = zeros(3, 8);

% 生成球体的点坐标
index = 1;
for x = 1:1:2
    for y = 1:1:2
        for z = 1:1:2
            points(:, index) = [x; y; z];
            index = index + 1;
        end
    end
end

% 绘制散点图
scatter3(points(1,:), points(2,:), points(3,:), 'filled', 'SizeData', 500);
hold on;

pointIndex = 2;

% 删除点8
points(:, pointIndex) = [];

% 清除图形窗口
clf;

% 重新绘制散点图
scatter3(points(1,:), points(2,:), points(3,:), 'filled', 'SizeData', 500);


