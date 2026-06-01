%D值是从纳米级到微米级   利用指数来定义坐标  生长速率分布图
clear;
clear gce;
clc;
close all;

C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
T = 1000;
r = 0.1;
ae = 70;
epsilon = 7.5e-11;
M = c2 * exp(-ae*c1/T);

D = [2e-8:2e-8:1e-7,3e-7:2e-7:1e-6,3e-6:2e-6:1e-5];


n_range = linspace(1.1,30,50); 

for i = 1:length(D)
    d_value = D(i);
    
    for j = 1:length(n_range)
        n_value = n_range(j);
        z_value = M*r*(n_value-1)*1/d_value*exp(-C*epsilon*d_value/[T*(n_value-1)]);
        Z(i,j) = z_value;
        if z_value < 1E-13
            z_value = 1E-13;
                plot3(D(i), n_value, z_value, 'o', 'MarkerFaceColor', '0.5,0.5,0.5', 'MarkerEdgeColor', 'none','MarkerSize', 7);
                scatter3(D(i), n_value, z_value,'o', 'MarkerEdgeColor','none','MarkerFaceColor', [0.00 0.45 0.74],'SizeData',60);
            hold on;
        else
               plot3(D(i), n_value, z_value, 'o', 'MarkerFaceColor','0.5,0.5,0.5','MarkerEdgeColor', 'none','MarkerSize', 7);
               scatter3(D(i), n_value, z_value,'o', 'MarkerEdgeColor','none','MarkerFaceColor', [0.92 0.45 0.45],'SizeData',60);
            hold on;
        end
    end
end


grid on;




% 添加图例
% legend(line, 'Connect Points');
xlabel('D(m)');
ylabel('n');
zlabel('dD/dt(m/s)');
title('Three-Dimensional numerical simulation grain growth rate distribution map');
brighten(0.75)% 减弱色图
% colorbar('vert')%增加一个垂直色轴
% % colorbar('horiz') 增加一个水平色轴
% shading flat;  %颜色渲染
% shading interp;
% colormap jet;


ax = gca;
% set(ax,'xlim',[30,200],'xtick',[20:20:200]);
set(ax,'Xscale','log') 
xticks = [1e-8,1e-7,1e-6,1e-5];% 1e-6,1e-5,1e-4,1e-3,1e-2 
xticklabels = arrayfun(@(x) sprintf('%.0e', x), xticks, 'UniformOutput', false); %将1e-13替换成0 % xticklabels(strcmp(xticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'XTick',xticks,'XTickLabel',xticklabels); 
set(ax,'XLim',[min(xticks), max(xticks)]); 

set(ax,'ylim',[1,32],'ytick',[1:5:32]);%,'xtick',[1:1:6]
% 
set(ax,'Zscale','log')
zticks = [1e-13,1e-12,1e-11,1e-10,1e-9,1e-8,1e-7,1e-6,1e-5,1e-4,1e-3,1e-2,1e-1];% 1e-6,1e-5,1e-4,1e-3,1e-2
zticklabels = arrayfun(@(x) sprintf('%.0e', x), zticks, 'UniformOutput', false);
%将1e-13替换成0
zticklabels(strcmp(zticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'ZTick',zticks,'ZTickLabel',zticklabels);
set(ax,'ZLim',[min(zticks), max(zticks)]);

set(gca,'XDir','reverse');%对Y方向反转

% set(gca,'ygrid','off');

axProjection3D('Y');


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

