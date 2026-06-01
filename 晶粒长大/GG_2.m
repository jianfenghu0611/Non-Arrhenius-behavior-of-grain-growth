clear;

% 创建一个矩阵来存储每个点的坐标
points = zeros(3, 125);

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

ax = gca;
set(ax, 'xlim', [0,7], 'xtick', [0:1:7]);
set(ax, 'ylim', [0,5], 'ytick', [0:1:5]);
set(ax, 'zlim', [0,6], 'ztick', [0:1:6]);

pointIndex = 14;
xCoord = points(1, pointIndex);
yCoord = points(2, pointIndex);
zCoord = points(3, pointIndex);

% 时间间隔为1
time = 0:10;
for i = 1:length(time)
    t = time(i);
    pointsize = pointSize(t);
    
    % 检查是否碰到相邻点并修改点的大小
    for j = 1:size(points, 2)
        if j ~= pointIndex && norm(points(:, j) - [xCoord; yCoord; zCoord]) < pointsize/2
            points(:, j) = NaN;  % 设置相邻点为NaN，表示消失
            pointsize = pointsize * 2;  % 点的大小增大一倍
            break;  % 只需要处理第一个碰到的相邻点即可
        end
    end
    
    hold on;
    scatter3(points(1,:), points(2,:), points(3,:), 'filled', 'SizeData', pointsize);
    hold off;
    pause(1.6); % 添加延迟，以观察尺寸变化
end

function size = pointSize(time)
    size = 50 + 200 * time; % 线性函数
end