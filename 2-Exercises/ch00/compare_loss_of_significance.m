%loss of significance

clear; clc; close all;

% 生成向量
x_values = 10.^(-1:-1:-14);

% 预分配结果数组
f1_results = zeros(size(x_values));
f2_results = zeros(size(x_values));
f2_alt_results = zeros(size(x_values));

fprintf('%-10s %-20s %-20s %-20s %-15s\n', 'x', 'f1(x)', 'f2(x)', '理论值', '相对误差');
fprintf('%s\n', repmat('-', 1, 90));

for i = 1:length(x_values)
    x = x_values(i);
    
    % 方法1: (1-secx)/(tanx)^2
    sec_x = 1/cos(x);
    tan_x = tan(x);
    f1_results(i) = (1 - sec_x) / (tan_x^2);
    
    % 方法2: -1/(1+secx)
    f2_results(i) = -1 / (1 + sec_x);
    
    % 理论值 (使用泰勒展开)
    % 当x很小时，理论值 ≈ -1/2 + x^2/8 - 5x^4/384 + ...
    theoretical = -1/2 + x^2/8 - 5*x^4/384;
    
    % 计算相对误差
    if i <= 8  % 只对前几个有效值计算误差
        rel_error_f1 = abs((f1_results(i) - theoretical) / theoretical);
        rel_error_f2 = abs((f2_results(i) - theoretical) / theoretical);
    else
        rel_error_f1 = NaN;
        rel_error_f2 = NaN;
    end
    
    fprintf('%-10.1e %-20.15f %-20.15f %-20.15f %-15.2e\n', ...
            x, f1_results(i), f2_results(i), theoretical, rel_error_f2);
end

% 绘制结果对比图
figure('Position', [100, 100, 1200, 800]);

subplot(2,2,1);
semilogx(x_values, f1_results, 'ro-', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
semilogx(x_values, f2_results, 'bs-', 'LineWidth', 2, 'MarkerSize', 6);
xlabel('x值');
ylabel('函数值');
title('两种表达式计算结果对比');
legend('f1(x) = (1-sec x)/(tan x)^2', 'f2(x) = -1/(1+sec x)', 'Location', 'best');
grid on;

subplot(2,2,2);
% 只绘制前几个有效值的误差
valid_idx = 1:min(8, length(x_values));
rel_errors_f1 = abs((f1_results(valid_idx) + 0.5) / 0.5);
rel_errors_f2 = abs((f2_results(valid_idx) + 0.5) / 0.5);

semilogx(x_values(valid_idx), rel_errors_f1, 'ro-', 'LineWidth', 2, 'MarkerSize', 8);
hold on;
semilogx(x_values(valid_idx), rel_errors_f2, 'bs-', 'LineWidth', 2, 'MarkerSize', 8);
xlabel('x值');
ylabel('相对误差');
title('相对误差对比 (相对于理论值 -0.5)');
legend('f1(x)误差', 'f2(x)误差', 'Location', 'best');
grid on;
set(gca, 'YScale', 'log');

subplot(2,2,3);
% 显示数值不稳定的区域
unstable_idx = 9:length(x_values);
plot(unstable_idx, f1_results(unstable_idx), 'ro-', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
plot(unstable_idx, f2_results(unstable_idx), 'bs-', 'LineWidth', 2, 'MarkerSize', 6);
xlabel('指数 (10^{-n})');
ylabel('函数值');
title('数值不稳定区域放大图');
legend('f1(x)', 'f2(x)', 'Location', 'best');
grid on;

subplot(2,2,4);
% 理论分析：显示两个表达式的数值行为
x_theory = logspace(-14, -1, 1000);
f1_theory = (1 - 1./cos(x_theory)) ./ (tan(x_theory).^2);
f2_theory = -1 ./ (1 + 1./cos(x_theory));

loglog(x_theory, abs(f1_theory + 0.5), 'r-', 'LineWidth', 2);
hold on;
loglog(x_theory, abs(f2_theory + 0.5), 'b-', 'LineWidth', 2);
xlabel('x值');
ylabel('|f(x) + 0.5|');
title('误差的渐近行为');
legend('|f1(x) + 0.5|', '|f2(x) + 0.5|', 'Location', 'best');
grid on;

% 输出总结分析
fprintf('\n=== 数值稳定性分析总结 ===\n');
fprintf('当 x 较大时 (10^-1 到 10^-7):\n');
fprintf('  - 两种表达式都给出合理结果\n');
fprintf('  - f2(x) 通常有稍好的精度\n\n');

fprintf('当 x 很小时 (10^-8 到 10^-14):\n');
fprintf('  - f1(x) 出现严重数值不稳定\n');
fprintf('  - f2(x) 保持相对稳定\n\n');

fprintf('原因分析:\n');
fprintf('f1(x) = (1-sec x)/(tan x)^2 的问题:\n');
fprintf('  1. 1-sec x 涉及相近数相减，损失有效数字\n');
fprintf('  2. tan x 在 x→0 时也很小，平方后放大误差\n');
fprintf('  3. 分子分母都接近0，造成数值不稳定\n\n');

fprintf('f2(x) = -1/(1+sec x) 的优点:\n');
fprintf('  1. 避免相近数相减\n');
fprintf('  2. 分母在 x→0 时趋近于2，数值稳定\n');
fprintf('  3. 整体表达式更良态\n');