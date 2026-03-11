%To print whether the number is odd or even.
clc
clear all
close all
a=input("Enter an integer:")
if rem(a,2)==0 %condition for even checking.
    fprintf('Even integer')
else
    fprintf('Odd integer')
end

%no message will be printed for odd numbers.