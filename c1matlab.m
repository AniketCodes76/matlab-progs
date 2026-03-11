clc;clear;close all;
a=8;
x=a+5;
y=a-3;
z=a*7;
m=a/6;
n=0:pi/100:2*pi
c=cos(n)
%plot(c,n)
%xlabel('n')
%ylabel('Cosine Function')
d=exp(-5*a)*sin(a)
t=(1/(2+3^2))+(4/5)*(6/7);
p=[1 2 3];
q=[1;2;3];
r=[1 2 3;4 5 6;7 8 9];
s=[1 2 3 4 5;6 7 8 9 10;11 12 13 14 15]
f=s'
s(2,:);%all elements of second row
s(3,:);%3rd row all column 
s(:,3);
s(2,1);
h=(r.^2); %'.' stands for elementwise multiplication
j=[4 5 6;7 8 9];
k=r*j