clear;
clc;
close all;

% 创建球体的坐标和半径
spheres = [1, 2, 1; -1, -2, 2; 2, 1, 1];
radii = [1, 2, 1];

% 创建一个Figure并设置其属性
figure;
axis equal;
hold on;

% 循环绘制每个球
for i = 1:size(spheres, 1)
    [x, y, z] = sphere(30);  % 创建球体的网格
    x = x * radii(i) + spheres(i, 1);  % 根据半径和球的位置调整x坐标
    y = y * radii(i) + spheres(i, 2);  % 根据半径和球的位置调整y坐标
    z = z * radii(i) + spheres(i, 3);  % 根据半径和球的位置调整z坐标
    
    color = rand(1, 3);  % 随机生成一个RGB颜色
    
    % 使用surf函数绘制球体，并指定颜色
    surf(x, y, z, 'FaceColor', color, 'EdgeColor', 'none');
end

% 设置坐标轴标签
xlabel('X');
ylabel('Y');
zlabel('Z');

% 设置图形标题
title('Colored Spheres');

% 显示图形
hold off;