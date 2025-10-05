%compare different computations of polynomial

clear; clc; close all;

%% 添加路径（确保MATLAB能找到你的函数）
addpath('D:\Numerial_Analysis_Journey\Numerical_Analysis_Journey\1-Code');

%% 准备测试数据
x=1.00001;
n = 100; % 向量长度
index = 1:n; % 创建索引向量
vec = 2 * (index <= n/2) - 1; % 根据索引生成交替的-1和1
fprintf('=== 开始测试 ===\n');

%% 调用你的函数并输出结果

    % 示例调用1
    result1 = nest(50,ones(1,51),x);
    fprintf('using nest: %.12f\n', result1);
    
    % 示例调用2
    result2 = (x^51-1)/(x-1);
    fprintf('using other expression: %.12f\n', result2);
    
    % 示例调用3
    result3 =nest(99,vec,x);
    fprintf('another polynomial: %.12f\n', result3);

    % 示例调用4
    result4 = (1-x^100)/(1+x);
    fprintf('using other expression: %.12f\n', result4);

