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
scatter3(points(1,:), points(2,:), points(3,:), 'filled', 'SizeData', 1000);

ax = gca;
set(ax, 'xlim', [0,7], 'xtick', [0:1:7]);
set(ax, 'ylim', [0,5], 'ytick', [0:1:5]);
set(ax, 'zlim', [0,6], 'ztick', [0:1:6]);

% 时间间隔为1
time = 0:10;
for i = 1:length(time)
    t = time(i);
    pointsize = pointSize(t);
    
    % 复制一份当前点坐标用于计算相邻点
    tmpPoints = points;
    
    % 检查每个点是否与当前点相邻并处理
    for j = 1:size(points, 2)
        if j ~= pointIndex && norm(points(:, j) - points(:, pointIndex)) <= pointsize/2
            % 相邻点消失
            tmpPoints(:, j) = NaN;
            
            % 当前点增大为原来的两倍
            pointsize = pointsize * 2;
        end
    end
    
    points = tmpPoints;  % 更新点的坐标
    
    hold on;
    scatter3(points(1,:), points(2,:), points(3,:), 'filled', 'SizeData', pointsize);
    hold off;
    pause(1.6); % 添加延迟，以观察尺寸变化
end

function size = pointSize(time)
    size = 1000 + 2000 * time; % 线性函数
end