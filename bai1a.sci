clear; clf;
n = -10:10;        
x = zeros(1, length(n));
for i = 1 : length (n)
    n_i = n(i)
    if (n_i >= -3 && n_i <= -1  ) then
     x(i) = 1+ n_i/3;
    
 elseif (n_i <= 3 && n_i >= 0 ) then
    x(i) = 1; 
    
else x(i) = 0;
    end
end
plot2d3(n, x, 2);
plot ( n,x , "b.")
xtitle("the signal x(n)");
xgrid();
a = gca(); a.children.children.thickness = 3;
