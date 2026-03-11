n = input('Enter number of subjects: ');
sum = 0;
i = 1;
while i <= n
    marks = input(['Enter marks for subject ', num2str(i), ': ']);
    sum = sum + marks;
    i = i + 1;
end
average = sum / n;
fprintf('Average marks = %.2f\n', average);
if (average>=90 && average<=100)
    disp('O')
elseif (average>=80 && average<=89)
    disp('E')
elseif (average>=70 && average<=79)
    disp('A')
elseif (average>=60 && average<=69)
    disp('B')
else
    disp('C')
end

