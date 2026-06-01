%定义D 和 n的范围，利用公式算出台阶能值  
%n范围都是一样的，从1.1到1000；
%画等高线；   这里只绘制多条直线；是否可以看出反常现象易出现的区域；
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

C1 = 1E-13; %这里是让面上所有点都是临界点；

% 定义方程
equation = M*r*(n-1)/D*exp(-C*y*D/(n-1)) == C1;

% 初始化数组
D_values = [2e-8:2e-8:1e-7, 1.5e-7:1.2e-7:7e-7,7e-7:1e-7:1e-6,1e-6:1e-7:2e-6,2.5e-6:1e-6:1e-5];

% n_range =[1.008:0.045:1.2,linspace(1.2,225,50)];%,linspace(11,100,20)  linspace(1.1,225,50)   插图：linspace(1.1,12,30)

% n_range = [1.23238440773827	1.46476881547655	1.69715322321482	1.92953763095309	2.16192203869137	2.74288305803705	4.13718950446669	5.53149595089633	6.92580239732597	8.32010884375561	9.13345427083956	10.2953763095309	11.4572983482223	12.6192203869137	12.6192203869137	13.7811424256050	14.9430644642964	16.1049865029878	17.2669085416791	18.4288305803705	19.5907526190619	20.7526746577532	21.9145966964446	23.0765187351360	24.2384407738273	30.0480509672842	41.6672713541978	53.2864917411115	64.9057121280251	76.5249325149388	88.1441529018525	99.7633732887661	111.382593675680];
%画等高线  固定一个台阶能
n_range = [1.017545741	1.035091482	1.052637223	1.070182964	1.087728705	1.263186115	1.438643525	1.614100935	1.789558345	3.631861151	5.386435252	7.141009353	8.895583454	9.772870504	14.15930576	18.54574101	22.93217626	27.31861151	31.70504677	36.09148202	1.028531244	1.057062488	1.085593733	1.114124977	1.142656221	1.427968663	1.713281105	1.998593546	2.283905988	5.279686628	8.132811046	10.98593546	13.83905988	15.26562209	22.39843314	29.53124418	36.66405523	43.79686628	50.92967732	58.06248837	1.142585547	1.285171094	1.427756641	1.570342188	1.712927735	3.138783206	4.564638677	5.990494148	7.416349619	22.38783206	36.64638677	50.90494148	65.16349619	72.29277354	107.9391603	143.5855471	179.2319339	214.8783206	250.5247074	286.1710942	1.398245911	1.796491821	2.194737732	2.592983643	2.991229554	6.973688661	10.95614777	14.93860688	18.92106598	60.73688661	100.5614777	140.3860688	180.2106598	200.1229554	299.6844331	399.2459107	498.8073884	598.3688661	697.9303438	797.4918215	1.427168137	1.854336274	2.281504411	2.708672548	3.135840685	7.407522055	11.67920342	15.95088479	20.22256616	65.07522055	107.7920342	150.5088479	193.2256616	214.5840685	321.3761027	428.168137	534.9601712	641.7522055	748.5442397	855.336274
];
y_values = 2.25e-15;%1e-18,1e-17,5e-17,1e-16,5e-16,   只有一条等高线；
% 解方程并填充结果数组
for i = 1:length(y_values)
     for j = 1:length(D_values)
        n_solution = vpasolve(subs(equation, [D, y], [D_values(j), y_values(i)]), n,3000);%通过在vpasolve 函数中设置 '3000' 参数，提供一个包含初始值的结构体，其中包含变量的初始猜测。这可能有助于算法更容易找到解。 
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
     % 绘制3D图
%     figure;
    y_values_1 = repmat(y_values(i),length(D_values),1)';%重复D_values长度数值个元素，是为了使得其标量的长度与D_values相一致； 右上角有小点 是转置的意思；
    plot3(D_values, n_values(i,:),y_values_1);%plot3是三维点或线图；
    hold on;
end

C2 = [1E-13];

y_values = [];
% 解方程并填充结果数组
for k = 1:length(C2)
    C2_value = C2(k);
   % 定义方程
    equation_1 = M*r*(n-1)/D*exp(-C*y*D/(n-1)) == C2_value;
    for i = 1:length(n_range)
        n_value = n_range(i);
        for j = 1:length(D_values)
            d_value = D_values(j);
            y_solution = vpasolve(subs(equation_1, [D, n], [d_value, n_value]), y);%通过在vpasolve 函数中设置 '3000' 参数，提供一个包含初始值的结构体，其中包含变量的初始猜测。这可能有助于算法更容易找到解。 
            %如果没有设置'3000'这个猜想值，只要n值超过2000就会出现空集（没有解）
    %subs(equation,[D,y],[D_values(j),y_values(i)])：这部分将值D_values(j)和y_values(i)代入符号方程方程。 它用循环当前迭代时的特定值替换符号变量D和y。  
    %vpasolve（。..，n）：vpasolve函数用于求解变量n的符号方程，第一个参数是代入特定值后获得的方程，第二个参数是寻求解的变量（在本例中为n）。
            % 检查解集是否为空
            if isempty(y_solution)
                y_values(i, j) = NaN; % 或者其他你认为合适的值   如果 vpasolve 返回空解集，表示方程在特定的参数组合下可能没有实数解。
            else
                y_values(i, j) = double(y_solution);
            end
        end
    end
    surf(D_values, n_range, y_values);
    xlabel('D');
    ylabel('n');
    zlabel('y');
    title('3D Relationship between D, y, and n');
    hold on;%加入这一句，三个图形才能保存下来；
end
% 绘制3D图
% figure;%如果保留这个程序，就会画出两个图形出来；
% [X,Y] = meshgrid(D_values,n_range_all);
% 将D_values变成一个5x20的矩阵
% D_values_reshaped = repmat(D_values',1,20);%这是一个重复矩阵函数repmat 右上角有'是表示转置的意思，加上这个才可以变成5*20的矩阵，否者就是20*5的矩阵；


ax = gca;
 set(ax,'xlim',[0,230],'xtick',[0:25:230]);

set(ax,'Xscale','log') 
xticks = [2e-8,1e-7,1e-6,9e-6];% 1e-6,1e-5,1e-4,1e-3,1e-2  ,9e-6,1e-5  插图：2e-8,1e-7,7e-7 
xticklabels = arrayfun(@(x) sprintf('%.0e', x), xticks, 'UniformOutput', false); %将1e-13替换成0 % xticklabels(strcmp(xticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'XTick',xticks,'XTickLabel',xticklabels); 
set(ax,'XLim',[min(xticks), max(xticks)]); 
set(gca,'XDir','reverse');%对X方向反转

set(ax,'Zscale','log')
zticks = [1e-19,1e-18,1e-17,1e-16,1e-15,1e-14,1e-13];% 1e-6,1e-5,1e-4,1e-3,1e-2
zticklabels = arrayfun(@(x) sprintf('%.0e', x), zticks, 'UniformOutput', false);
%将1e-13替换成0
% zticklabels(strcmp(zticklabels,'1e-13')) = {'0'};%要将1e-13显示为0，您可以在zticklabels中添加一个条件来检查值是否为1e-13，并将其替换为0。
set(ax,'ZTick',zticks,'ZTickLabel',zticklabels);
set(ax,'ZLim',[min(zticks), max(zticks)]);

grid on;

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