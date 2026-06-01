clear;
clc;
% 
% % 定义x、y、z的取值范围
% x = 1:0.1:5;
% y = 2:0.1:6;
% z = 3:0.1:7;
% 
% % 生成x、y的取值范围网格
% [X, Y] = meshgrid(x, y);
% 
% % 计算方程的结果
% Z = 10 - X - Y;
% 
% % 画出三维关系图
% surf(X, Y, Z);
% xlabel('x');
% ylabel('y');
% zlabel('z');
% title('x + y + z = 10');

% %矩阵并列
% A = [];
% B = [1 2 3]; 
% C = [7 9 3];
% A = [B;C];
% 
% A = [];
% 
% D = [1 7 9];
% E = [4 8 10];
% 
% A = [D;E];

% 创建3D曲面和线
[X,Y,Z] = peaks;
surf(X,Y,Z);
hold on;
plot3(X(1,:), Y(1,:), Z(1,:), 'r', 'LineWidth', 2);

% 设置渲染器为zbuffer
set(gcf, 'Renderer', 'zbuffer');

% 其他绘图设置
xlabel('X');
ylabel('Y');
zlabel('Z');
title('3D曲面和线');

% 显示图例等
legend('3D曲面', '线');
