clc
clear all
close all
a=input("Enter your input")
if rem(a,2)==0
    disp('The number is even.');
if rem(a,7)==0
    disp('and is divisible by 7.');
else
    disp('but not divisible by 7')
end
else 
    disp('Odd number')
end
