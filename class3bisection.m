clc
clear all
close all
syms x;
y=input('Enter the non linear equation');
a=input('Enter first interval');
b=input('Enter second interval');
e=input('Tolerance error: ');
fa=eval(subs(y,x,a));
fb=eval(subs(y,x,b));
if fa * fb > 0
    disp('The function must have different intervals a and b.');
else
    c=(a+b)/2;
    fc=eval(subs(y,x,c));
    while abs(fc) > e
        fprintf('%f\t%f\t%f\t%f\n',a,b,c,fc);
    if fa * fc < 0
        b=c;
    else
        a=c;
    end
    c = (a + b) / 2;
        fc = eval(subs(y, x, c));
        fprintf('%f\t%f\t%f\t%f\n', a, b, c, fc);
    end
    fprintf('the root is %f\n',c);
end
