clc
clear all
close all
x=[0,2,3,5,6]
n=length(x)
for i=1:1:n
    y(i)=x(i)^2
    fprintf('The square of %d is %d',x(i),y(i))
end