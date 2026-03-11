clc
clear all
close all
syms x;
y=input('Enter the non linear equation ');
a=input('Enter the first interval ');
b=input('Enter the second interval ');
e=input('Enter the tolerance ');
fa=eval(subs(y,x,a));
fb=eval(subs(y,x,b));
if fa * fb > 0
    disp('Enter different intervals')
else
    c=(a*fb-b*fa)/(fb-fa);
    fc=eval(subs(y,x,c));
    fprintf('a\tb\tc\tf(c)\n');
    while abs(fc) > e
        fprintf('%f\t%f\t%f\t%f\n', a, b, c, fc);
        if fa * fc < 0
            b = c;
          else
            a = c;
        end
        c = (a*fb - b*fa) / (fb - fa);
        fc = eval(subs(y, x, c));
    end
    fprintf('Root found: %f\n', c);
end