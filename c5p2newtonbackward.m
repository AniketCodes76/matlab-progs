clc
clear all
close all

x = [50, 100, 150, 200, 250];
y = [618, 724, 805, 906, 1032];

x_interp = 300;

if length(x) ~= length(y)
    error('Lengths of x and y must be the same');
end

n = length(x);

b_diff = zeros(n, n);
b_diff(:,1) = y';

for j = 2:n
    for i = n:-1:j
        b_diff(i,j) = b_diff(i,j-1) - b_diff(i-1,j-1)
    end
end

h = x(2) - x(1);          
p = (x_interp - x(n)) / h; 

y_interp = b_diff(n,1);
term = 1;

for j = 2:n
    term = term * (p + (j-2));
    y_interp = y_interp + (term * b_diff(n,j)) / factorial(j-1);
end

fprintf("The interpolated value is %f", y_interp);