clear;
clc;
close all;

data = 10 + 5*randn(100, 1); % 生成1000个服从标准正态分布的随机数  10是平均值，3是标准偏差
histogram(data, 'BinLimits', [4, 30], 'BinWidth', 0.5); % 绘制分布图
pause(1.5);

sorted_data = sort(data); % 将数据从小到大排列

new_data = sorted_data(81:end); % 去除后200个数据，重新建立矩阵


x = randperm(20);
y = randperm(20);
z = randperm(20);

% 创建一个矩阵来存储每个点的坐标
points = [x; y; z];

% 绘制散点图
scatter3(x, y, z);

% 时间间隔为1
time = 0:10;
for i = 1:length(time)
    for j = 1:length(new_data)
        pointIndex = j;
        t = time(i);
        a = new_data(j);
        if t == 0
           pointsize = new_data(j);
        else
           pointsize = pointSize(a);
        end
           xCoord = points(1, pointIndex);
           yCoord = points(2, pointIndex);
           zCoord = points(3, pointIndex);

           scatter3(xCoord, yCoord, zCoord, 'filled', 'SizeData', pointsize);
           hold on;
           pause(0.5); % 添加延迟，以观察尺寸变化
    end
end

% 定义线性函数来控制点的尺寸
function size = pointSize(a)
    size =50*a; % 线性函数
end
