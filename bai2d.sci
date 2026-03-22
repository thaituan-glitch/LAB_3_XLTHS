clf();

nx = -2:4;
x = [1, 1, 1, 1, 1, 0.5, 0.5];

u = zeros(1, length(nx));
u(nx <= 2) = 1;
y_vals = x .* u;
ny = nx;

subplot(2,1,1); 
plot2d3(nx, x, 2); 
xtitle("Original x(n)"); 
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-4, -1; 6, 3]; 
a.x_location = "origin";        
a.y_location = "origin";

subplot(2,1,2); 
plot2d3(ny, y_vals, 5); 
xtitle("d. y(n) = x(n)u(2-n)"); 
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-4, -1; 6, 3]; 
a.x_location = "origin";        
a.y_location = "origin";
