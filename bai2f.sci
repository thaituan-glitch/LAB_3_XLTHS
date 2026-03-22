clf();

nx = -2:4;
x = [1, 1, 1, 1, 1, 0.5, 0.5];

ny = -2:4;
y_vals = zeros(1, length(ny));

for i = 1:length(ny)
    n_sq = ny(i)^2;
    idx = find(nx == n_sq);
    if ~isempty(idx) then
        y_vals(i) = x(idx);
    end
end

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
xtitle("f. y(n) = x(n^2)"); 
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-4, -1; 6, 3]; 
a.x_location = "origin";        
a.y_location = "origin";
