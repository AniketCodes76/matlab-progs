clc
clear all
close all
a=[5 12  3; 4 10 13; 7 14 2];
i=eye(3);
disp(a);
disp(i);
aug=[a i];
disp(aug);
aug(1, :) = 0.2 * aug(1, :);
aug(2, :) = aug(2, :) - 4 * aug(1, :);
aug(3, :) = aug(3, :) - 7 * aug(1, :);
aug(2, :) = aug(2, :) / 0.4;
aug(1, :) = aug(1, :) - 2.4 * aug(2, :);
aug(3, :) = aug(3, :) + 2.8 * aug(2, :);
aug(3, :) = aug(3, :) / 72;
aug(2, :) = aug(2, :) - 26.5 * aug(3, :);
aug(1, :) = aug(1, :) + 63 * aug(3, :);
disp(aug);
invA = aug(:,4:6);
disp(invA);