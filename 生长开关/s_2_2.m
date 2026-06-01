%定义D 和 台阶能的范围，利用公式算出n值
%这里以y为Z轴；
clear; 
clc; 
close all;

% 定义符号变量 
syms n D y  

C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
T = 1000;
r = 0.1;
ae = 70;

M = c2 * exp(-ae*c1/T);

C1 = 1E-13;

% 定义方程
equation = M*r*(n-1)/D*exp(-C*y*D/(n-1)) == C1;

% 初始化数组
D_values = [2e-8:3e-8:1e-7,3e-7:2e-7:1e-6];%, 3e-6:2e-6:1e-5  , 3e-7:2e-7:1e-6
y_values_2 = [linspace(1e-17,9.9e-17,30),linspace(1e-16,9.9e-16,30),linspace(1e-15,9.9e-15,30),linspace(1e-14,9.72e-14,30)]; %4.50E-16	2.94E-16	2.18E-16	1.72E-16	5.42E-17	3.16E-17	2.22E-17	1.70E-17	1.37E-17	1.15E-17	9.89E-18	8.66E-18   [1e-18:5e-18:1e-16,1.5e-16,2.5e-16,2.25e-15,3.95e-15,4.25e-15,5e-15:5e-16:1e-14];

% 初始化结果数组
n_values = zeros(length(y_values_2), length(D_values));

% %画等高线  固定一个台阶能
% y_values = [1.5e-16,2.5e-16,2.25e-15,3.95e-15,4.25e-15];%1e-18,1e-17,5e-17,1e-16,5e-16,
% % 解方程并填充结果数组
% for i = 1:length(y_values)
%      for j = 1:length(D_values)
%         n_solution = vpasolve(subs(equation, [D, y], [D_values(j), y_values(i)]), n,3000);%通过在vpasolve 函数中设置 '3000' 参数，提供一个包含初始值的结构体，其中包含变量的初始猜测。这可能有助于算法更容易找到解。 
%         %如果没有设置'3000'这个猜想值，只要n值超过2000就会出现空集（没有解）
% %subs(equation,[D,y],[D_values(j),y_values(i)])：这部分将值D_values(j)和y_values(i)代入符号方程方程。 它用循环当前迭代时的特定值替换符号变量D和y。  
% %vpasolve（。..，n）：vpasolve函数用于求解变量n的符号方程，第一个参数是代入特定值后获得的方程，第二个参数是寻求解的变量（在本例中为n）。
%         % 检查解集是否为空
%         if isempty(n_solution)
%             n_values(i, j) = NaN; % 或者其他你认为合适的值   如果 vpasolve 返回空解集，表示方程在特定的参数组合下可能没有实数解。
%         else
%             n_values(i, j) = double(n_solution);
%         end
%      end
%      % 绘制3D图
% %     figure;
%     y_values_1 = repmat(y_values(i),length(D_values),1)';%重复D_values长度数值个元素，是为了使得其标量的长度与D_values相一致； 右上角有小点 是转置的意思；
%     plot3(D_values, n_values(i,:),y_values_1);%plot3是三维点或线图；
%     hold on;
% end



% y_values = [];
% 解方程并填充结果数组

% 解方程并填充结果数组
for i = 1:length(y_values_2)
    for j = 1:length(D_values)
        n_solution = vpasolve(subs(equation, [D, y], [D_values(j), y_values_2(i)]), n);%通过在vpasolve 函数中设置 '3000' 参数，提供一个包含初始值的结构体，其中包含变量的初始猜测。这可能有助于算法更容易找到解。 
        %如果没有设置'3000'这个猜想值，只要n值超过2000就会出现空集（没有解）
%subs(equation,[D,y],[D_values(j),y_values(i)])：这部分将值D_values(j)和y_values(i)代入符号方程方程。 它用循环当前迭代时的特定值替换符号变量D和y。  
%vpasolve（。..，n）：vpasolve函数用于求解变量n的符号方程，第一个参数是代入特定值后获得的方程，第二个参数是寻求解的变量（在本例中为n）。
        % 检查解集是否为空
        if isempty(n_solution)
            n_values(i, j) = NaN; % 或者其他你认为合适的值   如果 vpasolve 返回空解集，表示方程在特定的参数组合下可能没有实数解。
        else
            n_values(i, j) = double(n_solution);
        end
    end
end
D_values_reshaped = repmat(D_values',7,12);%这是一个重复矩阵函数repmat 右上角有'是表示转置的意思，加上这个才可以变成5*20的矩阵，否者就是20*5的矩阵；
y_values_reshaped = repmat(y_values_2',1,7);
% 绘制3D图
% figure;
surf(D_values, n_values, y_values_reshaped);
xlabel('D');
ylabel('n');
zlabel('y');
title('3D Relationship between D, y, and n');

ax = gca;
% set(ax,'xlim',[30,200],'xtick',[20:20:200]);
set(ax,'Xscale','log') 
xticks = [1e-8,1e-7,1e-6];% 1e-6,1e-5,1e-4,1e-3,1e-2 
xticklabels = arrayfun(@(x) sprintf('%.0e', x), xticks, 'UniformOutput', false); %将1e-13替换成0 % xticklabels(strcmp(xticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'XTick',xticks,'XTickLabel',xticklabels); 
set(ax,'XLim',[min(xticks), max(xticks)]); 
set(gca,'XDir','reverse');%对X方向反转

set(ax,'Zscale','log') 
zticks = [1e-18,1e-17,1e-16,1e-15];% 1e-6,1e-5,1e-4,1e-3,1e-2 
zticklabels = arrayfun(@(x) sprintf('%.0e', x), zticks, 'UniformOutput', false); %将1e-13替换成0 % xticklabels(strcmp(xticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'ZTick',zticks,'ZTickLabel',zticklabels); 
set(ax,'ZLim',[min(zticks), max(zticks)]); 

axProjection3D('z')

% colormap(ax, [0 0 1; 1 0 0]); % 蓝色至红色

function axProjection3D(varargin)
% @author : slandarer
% 公众号  : slandarer随笔
% 知乎    : hikari


% 获取参数
if isa(varargin{1},'matlab.graphics.axis.Axes')
    ax=varargin{1};varargin(1)=[];
else
    ax=gca;
end
hold(ax,'on')
ax.XLim=ax.XLim;
ax.YLim=ax.YLim;
ax.ZLim=ax.ZLim;
state=upper(varargin{1});
if length(varargin)>1
    faceColor=varargin{2};
else
    faceColor=[.5,.5,.5];%灰色
end
[~,state,~]=intersect('XYZ',state);

% 记录子图形对象
ChildrenList(length(ax.Children))=ax.Children(end);
for n=1:length(ax.Children)
    ChildrenList(n)=ax.Children(n);
end
for n=length(ChildrenList):-1:1
    if strcmp(ChildrenList(n).Tag,'AP3D')
        ChildrenList(n)=[];
    end
end

% 绘制投影
minLim=[ax.XLim(1),ax.YLim(2),ax.ZLim(1)];
for i=1:length(state)
    ii=state(i);
    for n=1:length(ChildrenList)
        switch true
            % Patch对象投影 
            case isa(ChildrenList(n),'matlab.graphics.primitive.Patch')
            tobj=copyobj(ChildrenList(n),ax);
            tobj.Vertices(:,ii)=minLim(ii);
            tobj.FaceColor=faceColor;
            tobj.FaceAlpha=.5;
            tobj.EdgeColor=faceColor./5;
            tobj.EdgeAlpha=.9;
            tobj.Tag='AP3D';
            % Surface对象投影
            case isa(ChildrenList(n),'matlab.graphics.chart.primitive.Surface')||isa(ChildrenList(n),'matlab.graphics.primitive.Surface')
            tobj=copyobj(ChildrenList(n),ax);
            switch ii
                case 1,tobj.XData(:,:)=minLim(ii);
                case 2,tobj.YData(:,:)=minLim(ii);
                case 3,tobj.ZData(:,:)=minLim(ii);
            end
            tobj.FaceColor=faceColor;
            tobj.FaceAlpha=.5;
            tobj.EdgeColor=faceColor./5;
            tobj.EdgeAlpha=.9;
            tobj.Tag='AP3D';
            % Line对象投影
            case isa(ChildrenList(n),'matlab.graphics.chart.primitive.Line')||isa(ChildrenList(n),'matlab.graphics.primitive.Line')
            tobj=copyobj(ChildrenList(n),ax);
            switch ii
                case 1,tobj.XData(:,:)=minLim(ii);
                case 2,tobj.YData(:,:)=minLim(ii);
                case 3,tobj.ZData(:,:)=minLim(ii);
            end
            tobj.Color=[faceColor,.5];
            tobj.Tag='AP3D';
            % 三维参数化曲线
            case isa(ChildrenList(n),'matlab.graphics.function.ParameterizedFunctionLine')
            tobj=copyobj(ChildrenList(n),ax);
            switch ii
                case 1,tobj.XFunction=@(t)t.*0+minLim(ii);
                case 2,tobj.YFunction=@(t)t.*0+minLim(ii);
                case 3,tobj.ZFunction=@(t)t.*0+minLim(ii);
            end
            tobj.Color=[faceColor,.5];
            tobj.Tag='AP3D';
            % 三维参数化曲面
            case isa(ChildrenList(n),'matlab.graphics.function.ParameterizedFunctionSurface')
            tobj=copyobj(ChildrenList(n),ax);
            switch ii
                case 1,tobj.XFunction=minLim(ii);
                case 2,tobj.YFunction=minLim(ii);
                case 3,tobj.ZFunction=minLim(ii);
            end
            tobj.FaceColor=faceColor;%设置图形对象的面颜色属性为变量faceColor的值。faceColor可能是一个RGB颜色值，用来表示面的颜色。
            tobj.FaceAlpha=.5;%设置图形对象的面透明度属性为0.5。透明度为1表示完全不透明，透明度为0表示完全透明。
            tobj.EdgeColor=faceColor./5;%设置图形对象的边缘颜色属性为faceColor除以5的值。此处可能对面的边缘设置了一个稍微淡一些的颜色。
            tobj.Tag='AP3D';
        end
    end
end
end