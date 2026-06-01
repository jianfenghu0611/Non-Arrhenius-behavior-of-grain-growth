%最终改进版本
%最终论文呈现  118个数据
clear;
clear gce;
clc;
close all;

C = 1.14 * 1E23;
c1 = 120.29;
c2 = 1.51E-6;
r = 0.1;
ae = 70;

T = 965;
epsilon =4.25e-12;

M = c2 * exp(-ae*c1/T);

D_0 = [2e-8:0.1e-8:1e-7];%初始的晶粒尺寸
D_0_1 = [20:1:100];%设置x轴的值
d_min = 2e-8;%实验数据晶粒最小值

n_suiji = zeros(1,length(D_0));%记录所有的n随机值，可索引里面的值来判断每一个随机值。
D_y = zeros(1,length(D_0));
y = [0:12:300];%时间间隔也会影响所运行的时间t(s) 之前0:300:10000间隔300因此时间运行起来就很大；
y_0_1 = [0:0.2:5];
z_value_pan = zeros(length(y),length(D_0));
Z = zeros(length(y), length(D_0));
for i = 1:length(y)
   
     y_value = y(i);
    
    for j = 1:length(D_0)
        D_0_value = D_0(j);
        if D_0_value == 2e-8
             n_value = 1.001;
             D0 = D_0_value;
        else

            if i == 2%第一次生长，记录下随机值；
                D0 = Z(i-1,j);
                n_max = D0/d_min;
                n_value = unifrnd(1.05,n_max);
                n_suiji(j) = n_value;
                D_y(j) = D0/n_value; %记录下一开始生长晶粒所挨的相邻晶粒。（记录所处的环境）

%                 z_value = M*r*(n_value-1)*1/D_0_value*exp(-C*epsilon*D_0_value/(T*(n_value-1)));
%                 z_value_pan(1,j) = z_value;
%             elseif i == 3%判断是否生长
%                 D0 = Z(i-1,j);
%                 b = z_value_pan(1,j);
%                 if  b <= 1E-13
%                     n_value = n_suiji(j);
%                 else
%                     n_max = D0/d_min;
%                     n_min = D0/D_0_value;
%                     n_value = unifrnd(n_min,n_max);
%                 end
            elseif i > 2
                D0 = Z(i-1,j);
                n_value_0 = D0/D_y(j);%有了这个判断，才会出现孕育期；就是未长的晶粒一直为判读是否已经转化为生长晶粒；而已经生长晶粒每次判断肯定都是长的；
                z_value = M*r*(n_value_0-1)*1/D0*exp(-C*epsilon*D0/(T*(n_value_0-1)));
                z_value_pan(i-1,j) = z_value;        
                b = z_value_pan(i-1,j);
                if  b <= 1E-13
%                     n_value = n_suiji(j);% 这里就是停滞后还用n值的随机值；
                      n_value = n_value_0;% 这里是用停滞中的晶粒还是会缓慢生长，运用变化中的n值；
                else
                    n_max = D0/d_min;
                    n_min = D0/D_0_value;

%                      if n_max < 1300
                         n_value = unifrnd(n_min,n_max);
%                      else 
%                          n_value = unifrnd(2,5);
%                     end

                end

            else 
                n_value = 1.05;
                D0 = D_0_value;
            end 
         end
      

            s_value = c2 * exp(-ae*c1/T) * r * (n_value - 1);
            c_value = C * epsilon ./ [T * (n_value - 1)];

            
            j_value = s_value;
            f_value = c_value;
            x_value = fzero(@(x) my_fun(x, f_value, j_value, y_value, D0), 1E-10);
          if i>1  
            if  isnan(x_value) || isinf(x_value) 
                x_value = Z(i-1,j);
            end
          else
              if isnan(x_value) || isinf(x_value) %一开始它就会计算有NaN，所以这里给一个判断；让它等于原始值。
                x_value = D_0_value;
              end
          end
            Z(i,j) = x_value;
        
     end
end

[X,Y] = meshgrid(D_0_1, y_0_1);%做了一个坐标轴数值展示的转换。
surf(X, Y, Z);
xlabel('D0(nm)');
ylabel('t(min)');
zlabel('D(m)');
title('Three-Dimensional Numerical Fitting Curve');

ax = gca;
set(ax,'ylim',[0,6],'ytick',[0:1:5]);
ax.YAxis.Exponent = 0;%加入这一行使得y轴坐标没有使用科学计数法来显示。
set(ax,'xlim',[20,100],'xtick',[20:10:100]);

set(ax,'Zscale','log')
zticks = [2e-8, 1e-7,1e-6,1e-5,1e-4,1e-3];
zticklabels = arrayfun(@(x) sprintf('%.0e', x), zticks, 'UniformOutput', false);
set(ax,'ZTick',zticks,'ZTickLabel',zticklabels);
set(ax,'ZLim',[min(zticks), max(zticks)]);

set(gcf, 'unit', 'centimeters', 'position', [10 5 23.5 11.5]);%设置图形绘制出来的位置，宽度和高度
% 固定图形的宽和高
set(gcf, 'Resize', 'off');


% shading interp;
axProjection3D('y');

function result = my_fun(x, f_value, j_value, y_value, D0)
    tmp = exp(f_value*x) * (f_value*x-1) - exp(f_value*D0) * (f_value*D0-1)-(f_value*f_value*j_value)*y_value;
      if isnan(tmp) || isinf(tmp)
      result = 1E-10;  % 当函数值为 NaN 或 Inf 时，返回一个较大的值
      else
      result = tmp;
      end
   
end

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
minLim=[ax.XLim(2),ax.YLim(2),ax.ZLim(1)];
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
