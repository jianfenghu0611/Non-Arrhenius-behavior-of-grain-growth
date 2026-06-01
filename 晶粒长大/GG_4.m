clear;
clc;
close all;


% 创建一个矩阵来存储每个点的坐标
points = zeros(3, 27);

% 生成球体的点坐标
index = 1;
for x = 1:1:3
    for y = 1:1:3
        for z = 1:1:3
            points(:, index) = [x; y; z];
            index = index + 1;
        end
    end
end

% 绘制散点图
scatter3(points(1,:), points(2,:), points(3,:), 'filled', 'SizeData', 500);
hold on;  % 添加hold on命令，使得之后的绘图不会清除原有图形

ax = gca;
set(ax,'xlim',[0,5],'xtick',[0:1:5]);
set(ax,'ylim',[0,10],'ytick',[0:1:10]);
set(ax,'zlim',[0,5],'ztick',[0:1:5]);

pointIndex = 14;
xCoord = points(1, pointIndex);
yCoord = points(2, pointIndex);
zCoord = points(3, pointIndex);

t = [1:1:7];

for i = 1:length(t)
    t_value = t(i);
    new_yCoord = yCoord + t_value;  % 计算新的y坐标
    scatter3(xCoord, new_yCoord, zCoord, 'filled', 'SizeData', 500);
    pause(1);  % 暂停1秒，使动画变化可见
end

   

