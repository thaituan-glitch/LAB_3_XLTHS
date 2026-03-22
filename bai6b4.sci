clf();

n = -4:7; 
x2 = zeros(1, length(n));


x2(n >= 2 & n <= 5) = 1;

plot2d3(n, x2, 4); 
xtitle("x2(n) = x(n - 2)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-4, -0.5; 7, 1.5];
a.x_location = "origin";
a.y_location = "origin";
