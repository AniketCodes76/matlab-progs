clc
clear all
close all
A = input('Enter a square matrix: ');
[n, m] = size(A);
if n ~= m 
    disp('It is not a square matrix');
    return;
end
I = eye(n);   % Use n instead of fixed 3
disp('The entered matrix is :');
disp(A);
aug = [A, I];
i = 1;
while i <= n    
    aug(i,:) = aug(i,:) / aug(i,i);
    j = 1;
    while j <= n
        if j ~= i
            aug(j,:) = aug(j,:) - aug(j,i)*aug(i,:);
        end
        j = j + 1;
    end    
    i = i + 1;
end
A_inv = aug(:, n+1:end);
disp('Inverse of the matrix is:');
disp(A_inv);