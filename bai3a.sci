clf();

n = -5:5;
un = zeros(1, length(n));
un(n >= 0) = 1;

un_delayed = zeros(1, length(n));
un_delayed(n >= 1) = 1;

delta_n = un - un_delayed;

subplot(3,1,1);
plot2d3(n, un, 2);
xtitle("u(n)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-5, -0.5; 5, 1.5];
a.x_location = "origin";
a.y_location = "origin";

subplot(3,1,2);
plot2d3(n, un_delayed, 3);
xtitle("u(n-1)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-5, -0.5; 5, 1.5];
a.x_location = "origin";
a.y_location = "origin";

subplot(3,1,3);
plot2d3(n, delta_n, 5);
xtitle("delta(n) = u(n) - u(n-1)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-5, -0.5; 5, 1.5];
a.x_location = "origin";
a.y_location = "origin";
