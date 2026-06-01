% clear;
% % 生成一个长度为10的随机排列的数列
% x = randperm(10);
% 
% % 生成对应的y轴坐标
% y = randperm(10);
% 
% z = randperm(10);
% 
% % 创建一个矩阵来存储每个点的坐标
% points = [x; y; z];
% 
% % 绘制散点图
% scatter3(x, y,z);


clear;
x = randperm(10);
y = randperm(10);
z = randperm(10);

% 创建一个矩阵来存储每个点的坐标
points = [x; y; z];

% 绘制散点图
scatter3(x, y, z);

% 提取第3个点的坐标
pointIndex = 3;
xCoord = points(1, pointIndex);
yCoord = points(2, pointIndex);
zCoord = points(3, pointIndex);


% 时间间隔为1
time = 0:10;
for i = 1:length(time)
    t = time(i);
    pointsize = pointSize(t);
    hold on;
    scatter3(xCoord, yCoord, zCoord, 'filled', 'SizeData', pointsize);
    hold off;
    pause(1.6); % 添加延迟，以观察尺寸变化
end

% 定义线性函数来控制点的尺寸
function size = pointSize(time)
    size = 50 + 200*time; % 线性函数
end














% clear;
% initial_grains = rand(5,5,5);
% 
% 
% for t = 1:3  % Simulate 100 time steps
%     for x = 1:size(initial_grains, 1)
%         for y = 1:size(initial_grains, 2)
%             for z = 1:size(initial_grains, 3)
%                 initial_grains(x, y, z) = grain_growth(initial_grains(x, y, z), t);
%             end
%         end
%     end
% end
% 
% [X,Y,Z] = ind2sub(size(initial_grains),find(initial_grains > 0));
% scatter3(X,Y,Z,'filled');
% 
% function size = grain_growth(initial_size, time)
%     size = initial_size + time;  % Simple linear growth
% end


