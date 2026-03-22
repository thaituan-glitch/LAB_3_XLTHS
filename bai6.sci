clf();

n = -4:6; // Mở rộng trục n để nhìn rõ phần tín hiệu bằng 0
x = zeros(1, length(n));
x(n >= 0 & n <= 3) = 1;

plot2d3(n, x, 2); 
xtitle("x(n)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-4, -0.5; 6, 1.5]; // Cố định khung nhìn
a.x_location = "origin";
a.y_location = "origin";
