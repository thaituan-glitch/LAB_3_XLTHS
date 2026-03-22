clf();

nx = -4:4;
x = [0, 0, 1, 1, 1, 1, 1, 0.5, 0.5];

x_fold = x($:-1:1);
y_vals = 0.5 * (x - x_fold);
ny = nx;

subplot(2,1,1); 
plot2d3(nx, x, 2); 
xtitle("Original x(n)"); 
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-5, -1.5; 5, 1.5]; 
a.x_location = "origin";        
a.y_location = "origin";

subplot(2,1,2); 
plot2d3(ny, y_vals, 5); 
xtitle("h. y(n) = 0.5*[x(n) - x(-n)]"); 
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-5, -1.5; 5, 1.5]; 
a.x_location = "origin";        
a.y_location = "origin";
