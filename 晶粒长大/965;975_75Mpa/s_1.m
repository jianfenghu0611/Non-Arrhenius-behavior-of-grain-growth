%改善所选点的问题——以前不会出现[7,7,9] [7,7,10] 这样的两个点出来；因为x轴没有重复的。 即下面的第二段程序。

clear;
clc;
close all;
% 
% x = randi([1, 25], 1, 50);
% y = randi([1, 25], 1, 50);
% z = randi([1, 25], 1, 50);
% 
% % 创建一个矩阵来存储每个点的坐标
% points = [x; y; z];
% 
% % 随机选择其中的30个点
% indices = randperm(50, 30);
% selected_points = points(:, indices);

% x = randperm(25);
% y = randperm(25);
% z = randperm(25);
% 
% % 创建一个矩阵来存储每个点的坐标
% points = [x; y; z];
% 
% % 随机选择其中的10个点
% indices = randperm(25, 5);%改改
% selected_points = points(:, indices);

% 在Matlab中，randperm和randi函数都用于生成随机数，但它们有不同的用途和语法：
% 
% randperm函数：
% 
% 语法：randperm(n, k) 生成1到n之间的k个不重复的随机整数。
% 返回值：返回一个包含k个不重复随机整数的向量。
% 示例：randperm(10, 5) 可以生成1到10之间的5个不重复的随机整数。
% randi函数：
% 
% 语法：randi([a, b], m, n) 生成一个大小为m×n的矩阵，其中元素取值范围在a到b之间。
% 返回值：返回一个大小为m×n的矩阵，其中元素为a到b之间的随机整数。
% 示例：randi([1, 100], 3, 3) 可以生成一个3×3的矩阵，其中元素为1到100之间的随机整数。
% 总的来说，randperm函数用于生成不重复的随机整数序列，而randi函数用于生成随机整数矩阵。根据具体的需求选择合适的函数来生成随机数。
% 
% t = [1, 2, 3, 4, 5]; % 示例数据
% 
% for i = 1:length(t)
%     if i == length(t)
%         disp('This is the last iteration');
%         % 在这里写下您想要在最后一次迭代时执行的代码
%     end
% end

% a = [0.2 0.2 0.2; 0.1 0.1 0.1; 0.3 0.3 0.3];
% 
% num_rows = size(a, 1); % 获取矩阵a的行数
% 
% for i = 1:num_rows
%     % 生成随机排列的索引
%     random_index = randperm(num_rows);
%     
%     % 选择矩阵a的每一行
%     selected_row = a(random_index(i), :);
%     
%     % 显示选择的行
%     disp(['Randomly selected row ', num2str(i), ': ', num2str(selected_row)]);
% end

a = [0.2 0.2 0.2; 0.1 0.1 0.1; 0.3 0.3 0.3];
random_index = a(randperm(3,1),:);