clc;
clear;
close all;

x = randperm(2500)*0.01;%改成这样子之后，坐标轴的位置精确到0.01
y = randperm(2500)*0.01;
z = randperm(2500)*0.01;

% 创建一个矩阵来存储每个点的坐标
points = [x; y; z];

% 随机选择其中的10个点
indices = randperm(2500, 25);%改改
selected_points_1 = points(:, indices);

% x = randperm(25);
% y = randperm(25);
% z = randperm(25);
% 
% % 创建一个矩阵来存储每个点的坐标
% points = [x; y; z];
% 
% indices = randperm(25, 25);%改改
% selected_points_2 = points(:, indices);
% 
% selected_points = [selected_points_1 ,selected_points_2];%这里的程序要用到'[]'才可以合并两个矩阵为一个矩阵，'()'使用括号会报错。


%保留之前的想法——就是randperm(25)最多只能取25个点，所以就想到两个矩阵合并到一起，就可以取到50个点了。
% x = randperm(25);
% y = randperm(25);
% z = randperm(25);
% 
% % 创建一个矩阵来存储每个点的坐标
% points = [x; y; z];
% 
% % 随机选择其中的10个点
% indices = randperm(25, 25);%改改
% selected_points_1 = points(:, indices);
% 
% x = randperm(25);
% y = randperm(25);
% z = randperm(25);
% 
% % 创建一个矩阵来存储每个点的坐标
% points = [x; y; z];
% 
% indices = randperm(25, 25);%改改
% selected_points_2 = points(:, indices);
% 
% selected_points = [selected_points_1 ,selected_points_2];%这里的程序要用到'[]'才可以合并两个矩阵为一个矩阵，'()'使用括号会报错。