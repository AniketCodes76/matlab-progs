%findthe root of f(x)=x^3-x-1 by using false position method in the
%interval [1,2]  initial guess 1 and tolerance limit of 0.001.
clc;
clear all;
close all;

syms x;
er=[];
ir=[];
i=1;
% Input equation and parameters
y = input('Enter the non-linear equation: ');
a = input('Enter first interval: ');
b = input('Enter second interval: ');
e = input('Tolerance error: ');

fa = eval(subs(y, x, a));
fb = eval(subs(y, x, b));

if fa * fb > 0
    disp('The function must have different intervals a and b.');
else
    c = (a*fb-b*fa)/(fb-fa);
    fc = eval(subs(y, x, c));
    fprintf('a\tb\tc\tf(c)\n');
    while abs(fc) > e
        fprintf('%f\t%f\t%f\t%f\n', a, b, c, fc);

        if fa * fc < 0
            b = c;
          else
            a = c;
         end
        er(i)=abs(c-(a*fb-b*fa)/(fb-fa));
        ir(i)=i;
        i=i+1;
        c = (a*fb-b*fa)/(fb-fa);
        fc = eval(subs(y, x, c));
    end

    fprintf('The root is %f\n', c);
end
plot(ir,er);