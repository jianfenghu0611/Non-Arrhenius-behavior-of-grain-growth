clear;
clc;
close all;

% x = 3;
% y = 4;
% z = 5;
% sz = 2;
% bubblechart3(x,y,z,sz);


% x = rand(1,10); % x坐标数据
% y = rand(1,10); % y坐标数据
% z = rand(1,10); % z坐标数据
% s = rand(1,10)*100; % 气泡大小数据
% c = rand(1,10); % 气泡颜色数据
% 
% bubblechart3(x,y,z,s,c);

%三维的
% 生成随机的坐标和半径
% x = rand(1,10);
% y = rand(1, 10);
% z = rand(1, 10);
% radius = rand(1, 10)*100;
% 
% % 绘制气泡图
% bubblechart3(x, y, z, radius);
% 
% function bubblechart3(x, y, z, radius)
%     % 绘制气泡图
%     scatter3(x, y, z, radius);
%     axis equal;
% end

% x = 1:20;
% y = randi([1,20],1,20);
% 
% % 将长度单位转换为磅（points）
% bubble_size_cm = randi([1,20],1,20);
% bubble_size_points = cm2points(bubble_size_cm);
% 
% % 创建气泡图
% bubblechart(x, y, bubble_size_points);
% x = 1:20;
% y = randi([1,20],1,20);
% 
% % 将长度单位转换为磅（points）
% cm_to_inch = 0.393701; % 1厘米等于0.393701英寸
% cm_to_points = 28.3465; % 1英寸等于28.3465磅
% bubble_size_cm = randi([1,20],1,20);
% bubble_size_points = bubble_size_cm * cm_to_points * cm_to_inch;
% 
% % 创建气泡图
% bubblechart(x, y, bubble_size_points);



% bubblechart(x,y,sz);

% % 生成数据点坐标
% x = [1, 2, 3, 4, 5];
% y = [2, 3, 1, 4, 5];
% 
% % 计算每个数据点到原点的欧几里得距离
% distances = sqrt(x.^2 + y.^2);
% 
% % 将距离乘以2作为气泡的直径
% sz = 2 * distances;
% 
% % 创建气泡图
% bubblechart(x, y, sz);

x = [1,3];
y = [1,1];
sz = [200,1200];
bubblechart(x, y, sz);
% x = [1, 3];
% y = [1, 1];
% distance = abs(x(2) - x(1)); % 计算两个气泡之间的距离
% sz = [distance/2, distance/2]; % 设置气泡的大小，使其直径之和等于距离
% 
% bubblechart(x, y, sz, 'MarkerFaceColor', 'r'); % 创建相切的气泡图并填充颜色
% 
% grid on;
% set(gca, 'GridLineStyle', ':', 'GridColor', 'b', 'GridAlpha', 1); % 添加网格虚线

