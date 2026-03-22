clf();

nx = -2:2;
x = [2, 3, 4, 5, 6];

x_fold = x($:-1:1);
xe = 0.5 * (x + x_fold);
xo = 0.5 * (x - x_fold);

subplot(3,1,1);
plot2d3(nx, x, 2);
xtitle("Original signal x(n)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-3, -3; 3, 7];
a.x_location = "origin";
a.y_location = "origin";

subplot(3,1,2);
plot2d3(nx, xe, 5);
xtitle("Even component xe(n)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-3, -3; 3, 7];
a.x_location = "origin";
a.y_location = "origin";

subplot(3,1,3);
plot2d3(nx, xo, 3);
xtitle("Odd component xo(n)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-3, -3; 3, 7];
a.x_location = "origin";
a.y_location = "origin";
