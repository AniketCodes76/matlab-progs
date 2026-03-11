clc
clear all
close all
v=[1];n=1;i=0;
while n<10000
    v=[v ; n];
    i= i + 1;
    n=2 ^ i;
end
v
