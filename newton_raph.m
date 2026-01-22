function [ x , ea , final] = newton_raph( func,x,es,maxit )
%NEWTON_RAPH Summary of this function goes here
%   Detailed explanation goes here
start = tic;
x(1) = x;
% f_diff  = diff(func);
for i = 1:maxit
     iter = i;    
     x (i+1) = x (i) - ( feval (func,x(i)) / differen (x(i),func));
     ea(i+1) = abs(( x (i+1) - x (i) ) / x (i+1));
    if ea(i+1) < es
        break;
    end
end
if (iter >= maxit)
    disp('zero not found to desired tolerance');
end
final = toc (start);
%disp (x(i+1));
end

