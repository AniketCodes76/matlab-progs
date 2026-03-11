clc
clear all
close all
a = input('Enter first number: ');
b = input('Enter second number: ');
if a > b
    disp('First number is the largest')
elseif b > a
    disp('Second number is the largest')
else
    disp('Both numbers are equal')
end
