clc
clear all
close all
a=input("Enter an integer")
b=input("Enter another integer")
if a>b
    fprintf('%d is greater than %d\n', a, b);
elseif a<b
    fprintf('%d is greater than %d\n', b, a);
else 
    fprintf("Both are same")
end
%Done.