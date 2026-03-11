clc
clear all
close all
A=input('Enter a sqaure matrix');
[n, m] = size(A);
if n ~= m 
    disp('It is not a square matrix');
    return;
end;
I = eye(3);
disp('The entered matrix is :');
disp(A);
aug = [A, I];
for i = 1:n
    if aug(i, i) == 0
        error('Matrix is singular');
    end;
    aug(i, :) = aug(i, :) / aug(i, i);
    for j = 1:n
        if j ~= i
            aug(j, :) = aug(j, :) - aug(i, :) * aug(j, i);
        end
    end
end
invA = aug(:, n+1:end);
disp('The inverse of the matrix is:');
disp(invA);
