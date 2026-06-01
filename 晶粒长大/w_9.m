% mu = 5; % 均值
% sigma = 2; % 标准差
% data = abs(mu + sigma*randn(100, 1)); % 生成数据
% data(data < 2) = []; % 删除小于2的值
% data(data > 8) = []; % 删除大于8的值
% histogram(data, 'BinLimits', [2, 8], 'BinWidth', 0.5); % 绘制分布图

%可以在0.01到0.04内的数值进行，正态分布
% mu = 2; % 均值
% sigma = 1; % 标准差
% data = [];
% while length(data) < 100
%     temp = abs(mu + sigma*randn(100, 1)); % 生成一百个数据
%     temp(temp < 1 | temp > 4) = []; % 删除小于1和大于4的值
%     data = [data; temp];%把两次的数据给整合到一起
% end
% data = 0.01*data(1:100); % 截取前一百个数据
% histogram(data, 'BinLimits', [0.01, 0.04], 'BinWidth', 0.005); % 绘制分布图
clc;
x = randperm(20);
y = randperm(20);
z = randperm(20);

% 创建一个矩阵来存储每个点的坐标
points = [x; y; z];

% 随机选择其中的10个点
indices = randperm(20, 10);
selected_points = points(:, indices);%这里冒号：是索引的作用，即上面indices选出的十个随机数，这里冒号可以索引其数字所对应的数列。



