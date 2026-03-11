clc
clear all
close all
n = input('Enter number of elements: ');
i = 1;
found = 0;

disp('Enter the numbers:')
while i <= n
    x = input('');
    if x == 10
        found = 1;
        break;
    end
    i = i + 1;
end

if found == 1
    disp('Number 10 is found in the series')
else
    disp('Number 10 is not found in the series')
end
