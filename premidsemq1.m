%group 7 q3. & q5.
clc 
clear all
close all
syms x;
er=[];
ir=[];
i=1;
y=input('Enter the non linear eq ');
a=input('Enter the first interval' );
b=input('Enter the second interval ');
e=input('Enter the tolerance ');
fa=eval(subs(y,x,a));
fb=eval(subs(y,x,b));
if fa * fb > 0
    disp('The intervals are wrong')
else
    c = (a+b)/2;
    fc=eval(subs(y,x,c));
    fprintf('a\tb\tc\tf(c)\n');
    while abs(fc) > e
        fprintf('%f\t%f\t%f\t%f\n',a,b,c,fc);
        if fa * fc < 0
            b=c;
        else
            a=c;
        end
        er(i)=abs(c-(a+b)/2);
        ir(i)=i;
        i=i+1;
        c = (a+b)/2;
        fc=eval(subs(y,x,c));
        fprintf('%f\t%f\t%f\t%f\n', a, b, c, fc);
    end
    fprintf("The Root is %.2f\n",c);
end
plot(ir,er);
