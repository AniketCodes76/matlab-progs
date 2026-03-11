clc
clear all
close all
f=@(x,y)x+y;
x0=0;
y0=1;
h=0.2;
xg=1;
n=(xg-x0)/h;
x=zeros(1,n+1);
y=zeros(1,n+1);
x(1)=x0;
y(1)=y0;
disp("    x    y");
for i=1:n
    yg=y0+h*f(x0,y0);
    x0=x0+h;
    y0=yg;
    x(i+1)=x0;
    y(i+1)=y0;
    fprintf("\n%4.3f %4.3f",x0,y0);
end
answer=y0;
fprintf("\nThe value of y at x=%0.2f is y=%2.3f",xg,answer);
%figure
plot(x,y,'-o')
grid on
xlabel('x')
ylabel('y')