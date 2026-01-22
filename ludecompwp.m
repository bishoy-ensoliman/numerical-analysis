function [x , a ,l,d ] = ludecompwp( a,b )
%UNTITLED3 Summary of this function goes here
%   Detailed explanation goes here
n = size(a,1);
t = size(a,2);
x = zeros(n,1); 
temp = a;
l = eye(n);
d = zeros(n,1); 
o = zeros(n,1);

%forward elimination
for i = 1:n-1
    max=i;
    for row = i+1:n
        if abs(a(row,i)) > abs(a(max,i))
            max=row;     
        end
    end
    if(max~=i)
        tempw = a(i,:);
        a(i,:) = a(max,:);
        a(max,:) = tempw;   
    end
    m = a(i+1:n,i)/a(i,i);
    a(i+1:n,:) = a(i+1:n,:) - m*a(i,:);
end;
for i = 1:t-1
   % l(i+1:u,i)= i;
    l(i+1:t,i)= temp(i+1:t,i)/temp (i,i);
end;

 d(1) = b(1)/l(1,1);
 for i = 2:1:n,
     d(i) = (b(i)-l(i,1:i-1)*d(1:i-1))/l(i,i);
 end
 
o = [a,d];

x(n) = o(n,n+1)/o(n,n);

for i = n-1:-1:1
    x(i) = (o(i,n+1) - o(i,i+1:n)*x(i+1:n))/o(i,i);
end
end

 