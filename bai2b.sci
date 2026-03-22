clf();

nx = -2:4;
x = [1, 1, 1, 1, 1, 0.5, 0.5];
ny = 4 - nx($:-1:1);
y_vals = x($:-1:1);
subplot(2,1,1); 
plot2d3(nx, x, 2); 
xtitle("Original x(n)"); 
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-4, -1; 6, 3]; // Cố định khung nhìn
a.x_location = "origin";        // Cắt nhau tại gốc tọa độ (0,0)
a.y_location = "origin";

// Đồ thị 2: y(n) = x(4-n)
subplot(2,1,2); 
plot2d3(ny, y_vals, 5); 
xtitle("b. y(n) = x(4-n)"); 
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-4, -1; 6, 3]; // Ép chung khung nhìn với đồ thị trên
a.x_location = "origin";        // Cắt nhau tại gốc tọa độ (0,0)
a.y_location = "origin";
