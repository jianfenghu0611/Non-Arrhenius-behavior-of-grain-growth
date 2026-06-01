clear;
clc;
close all;

% 第一个球的圆心坐标和半径
center1 = [1, 2, 3];
radius1 = 0.1;

% 第二个球的圆心坐标和半径
center2 = [4, 6, 8];
radius2 = 0.03;

% 计算两个球的圆心距
distance = norm(center1 - center2);

% 创建一个新的三维图
figure;

% 绘制第一个球
[x1, y1, z1] = sphere;
x1 = x1 * radius1 + center1(1);
y1 = y1 * radius1 + center1(2);
z1 = z1 * radius1 + center1(3);
surf(x1, y1, z1, 'FaceColor', 'r', 'EdgeColor', 'none', 'FaceAlpha', 0.5);

hold on;

% 绘制第二个球
[x2, y2, z2] = sphere;
x2 = x2 * radius2 + center2(1);
y2 = y2 * radius2 + center2(2);
z2 = z2 * radius2 + center2(3);
surf(x2, y2, z2, 'FaceColor', 'b', 'EdgeColor', 'none', 'FaceAlpha', 0.5);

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
