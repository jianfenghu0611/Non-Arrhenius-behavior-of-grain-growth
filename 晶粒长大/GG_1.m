% 
% clear;
% 
% x = [1:1:3];
% y = [1:1:3];
% z = [1:1:3];
% 
% % 创建一个矩阵来存储每个点的坐标
% points = [x; y; z];
% 
% % 绘制散点图
% scatter3(x, y, z);
% 
% % 提取第3个点的坐标
% pointIndex = 3;
% xCoord = points(1, pointIndex);
% yCoord = points(2, pointIndex);
% zCoord = points(3, pointIndex);
% 
% 
% % 时间间隔为1
% time = 0:10;
% for i = 1:length(time)
%     t = time(i);
%     pointsize = pointSize(t);
%     hold on;
%     scatter3(xCoord, yCoord, zCoord, 'filled', 'SizeData', pointsize);
%     hold off;
%     pause(1.6); % 添加延迟，以观察尺寸变化
% end
% 
% % 定义线性函数来控制点的尺寸
% function size = pointSize(time)
%     size = 50 + 200*time; % 线性函数
% end
% 

clear;

% 创建一个矩阵来存储每个点的坐标
points = zeros(3, 125);

% 生成球体的点坐标
index = 1;
for x = 0.5:0.5:3.5
    for y = 0.5:0.5:3.5
        for z = 0.5:0.5:3.5
            points(:, index) = [x; y; z];
            index = index + 1;
        end
    end
end

% 绘制散点图
scatter3(points(1,:), points(2,:), points(3,:), 'filled', 'SizeData', 500);%索引矩阵的特定元素：在scatter3函数中，冒号用于索引points矩阵的特定行或列。
% 例如，scatter3(points(1,:), points(2,:), points(3,:))表示使用points矩阵的第一行作为x坐标，第二行作为y坐标，第三行作为z坐标，绘制散点图。


ax = gca;
set(ax,'xlim',[0,7],'xtick',[0:1:7]);
set(ax,'ylim',[0,5],'ytick',[0:1:5]);
set(ax,'zlim',[0,6],'ztick',[0:1:6]);


pointIndex = 14;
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





function size = pointSize(time)
    size = 500 + 500*time; % 线性函数
end





