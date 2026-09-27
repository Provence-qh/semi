% 读取数据
data1 = readmatrix('energy0.1.txt');
data2 = readmatrix('energy0.01.txt');
data3 = readmatrix('energy0.01(2).txt');
data4 = readmatrix('energy0.01(4).txt');
data5 = readmatrix('energy0.01(8).txt');
data6 = readmatrix('energy0.01(16).txt');

% 提取 x 和 y 数据
x1 = data1(:, 1); y1 = data1(:, 2); m1 = data1(:, 3);
m11 = data1(:,4); m12 = data1(:,5); m13 = data1(:,6);

x2 = data2(:, 1); y2 = data2(:, 2); m2 = data2(:,3);
m21 = data2(:,4); m22 = data2(:,5); m23 = data2(:,6);

x3 = data3(:, 1); y3 = data3(:, 2); m3 = data3(:, 3);
m31 = data3(:,4); m32 = data3(:,5); m33 = data3(:,6);

x4 = data4(:, 1); y4 = data4(:, 2); m4 = data4(:, 3);
m41 = data4(:,4); m42 = data4(:,5); m43 = data4(:,6);

x5 = data5(:, 1); y5 = data5(:, 2); m5 = data5(:, 3);
m51 = data5(:,4); m52 = data5(:,5); m53 = data5(:,6);

x6 = data6(:, 1); y6 = data6(:, 2); m6 = data6(:, 3);
m61 = data6(:,4); m62 = data6(:,5); m63 = data6(:,6);

% 定义美观的颜色 (RGB)
color1 = [0.85, 0.33, 0.10];  % 橙红色
color2 = [0.30, 0.60, 0.30];  % 橄榄绿
color3 = [0.00, 0.45, 0.74];  % 深蓝色
color4 = [0.93, 0.69, 0.13];  % 金黄色
color5 = [0.49, 0.18, 0.56];  % 紫色
color6 = [0.00, 0.50, 0.50];  % 青色 (备用)

% ========== 图1：能量 vs Time ==========
figure;
plot(x1, y1, '-',  'Color', color1, 'LineWidth', 1.2, 'DisplayName', '\Deltat=0.1'); hold on;
plot(x2, y2, '--', 'Color', color2, 'LineWidth', 1.2, 'DisplayName', '\Deltat=0.01');
plot(x3, y3, ':',  'Color', color3, 'LineWidth', 1.2, 'DisplayName', '\Deltat=0.01/2');
plot(x4, y4, '-.', 'Color', color4, 'LineWidth', 1.2, 'DisplayName', '\Deltat=0.01/2^2');
plot(x5, y5, '-',  'Color', color5, 'LineWidth', 1.2, 'DisplayName', '\Deltat=0.01/2^3');
% plot(x6, y6, '--', 'Color', color6, 'LineWidth', 1.2, 'DisplayName', '\Deltat=0.01/2^4'); % 可选
legend show; xlabel('Time'); ylabel('Energy');

% 添加局部放大子图（inset）
axes('Position', [0.32, 0.42, 0.35, 0.35]);  % [左下角x, 左下角y, 宽度, 高度]（归一化单位）
% 重新绘制相同的数据，但只显示 [0.2, 0.7] 范围
plot(x1, y1, '-',  'Color', color1, 'LineWidth', 1.5); hold on;
plot(x2, y2, '--', 'Color', color2, 'LineWidth', 1.5);
plot(x3, y3, ':',  'Color', color3, 'LineWidth', 1.5);
plot(x4, y4, '-.', 'Color', color4, 'LineWidth', 1.5);
plot(x5, y5, '-',  'Color', color5, 'LineWidth', 1.5);
xlim([0.59, 0.61]);           % 设置局部图的横轴范围
ylim([0.000365, 0.00052]); 
%title('Zoom: t=[0.2,0.7]'); % 可选标题
%grid on;                    % 可选网格

% 在主图上添加一个箭头，从 (0.5, 某y值) 指向子图区域
% 子图位置： [0.32, 0.35, 0.35, 0.35] (左下角x, y; 宽, 高)
% 箭头从主图的 (0.5, 1.0) 指向子图左上角 (0.32+0.35, 0.35+0.35) = (0.67, 0.70)
annotation('arrow', [0.24, 0.33], [0.25, 0.375], ...
           'Color', 'black', 'LineWidth', 1.5, 'HeadWidth', 8, 'HeadLength', 8);



% ========== 图2：总质量（c1+c2+c3） ==========
figure;
plot(x6, m6, '-', 'Color', color5, 'LineWidth', 1.2, 'DisplayName', 'c_1+c_2+c_3');
legend show; xlabel('Time'); ylabel('numerical solution');

% ========== 图3：三个质量分量（\Deltat=0.01） ==========
figure;
plot(x2, m21, ':',  'Color', color1, 'LineWidth', 1.2, 'DisplayName', 'c_1'); hold on;
plot(x2, m22, '--', 'Color', color2, 'LineWidth', 1.2, 'DisplayName', 'c_2');
plot(x2, m23, '-',  'Color', color3, 'LineWidth', 1.2, 'DisplayName', 'c_3');
legend show; xlabel('Time'); ylabel('Mass');

