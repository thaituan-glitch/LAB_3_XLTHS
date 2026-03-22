clf();

n = -2:8;
delta = zeros(1, length(n));
delta(n == 0) = 1;

u_sum = cumsum(delta);

subplot(2,1,1);
plot2d3(n, delta, 2);
xtitle("delta(n)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-2, -0.5; 8, 1.5];
a.x_location = "origin";
a.y_location = "origin";

subplot(2,1,2);
plot2d3(n, u_sum, 5);
xtitle("u(n) = sum of delta(k)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-2, -0.5; 8, 1.5];
a.x_location = "origin";
a.y_location = "origin";
