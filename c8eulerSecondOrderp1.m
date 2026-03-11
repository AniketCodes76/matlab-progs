clc
clear all
close all
f=@(t,x)(1-2*x^2-t);
f1=@(t,x)(-4*x*((1-2*x^2-t)-1));
h=0.01;
t=0;
x=1;
X(1)=x;
T(1)=t;
disp('      t            x');
fprintf('%10.4f     %10.6f\n',t,x);
for i=1:100
x=x+h*f(t,x)+(h^2)/2*(f1(t,x));
t=t+h;
X(i+1)=x;
T(i+1)=t;
fprintf('%10.4f     %10.6f\n',t,x);
end
plot(T,X);
xlabel('t');
ylabel('x');
grid on;