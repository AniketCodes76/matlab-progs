clc
clear all
close all

x = [0, 1, 2, 3, 4];
y = [1, 2, 4, 8, 16];

x_interp = 2.5;

if length(x) ~= length(y)
    error('Lengths of x and y must be the same');
end

n = length(x);

f_diff = zeros(n, n);
f_diff(:, 1) = y';

for j = 2:n
    for i = 1:n-j+1
        f_diff(i, j) = f_diff(i+1, j-1) - f_diff(i, j-1)
    end
end

y_interp = 0;

term = 1;

for j = 1:n
    if j == 1
        y_interp = f_diff(1,1);
    else
        term = term * (x_interp - x(j-1)) / (x(2) - x(1));
        y_interp = y_interp + term * f_diff(1, j) / factorial(j-1);
    end
end

fprintf("The interpolated value is %f",y_interp);