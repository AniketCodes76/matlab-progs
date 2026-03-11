clc
clear all
close all
syms x;
er = [];
ir = [];
i = 1;
y = input('Enter non linear equation : ');
dy=diff(y,x);
a = input('Enter initial guess: ');
e = input('Enter tolerance : ');
fy = eval(subs(y,x,a));
dfy = eval(subs(dy,x,a));
fprintf('i\tx\t\tf(x)\n');
while abs(fy) > e    
    fprintf('%d\t%f\t%f\n', i, a, fy);    
    if dfy == 0
        disp('Derivative becomes zero. Method fails.');
        break;
    end    
    x1 = a - fy/dfy;         
    er(i) = abs(x1 - a); 
    ir(i) = i;               
    a = x1;    
    fy  = eval(subs(y, x, a));
    dfy = eval(subs(dy, x, a));
    i = i + 1;
end
fprintf('The root is %f\n', a);
plot(ir, er);