clf();

n = -5:5;

x_val = zeros(1, 21); 
n_full = -10:10;
x_val(n_full >= 0 & n_full <= 3) = 1;

y = zeros(1, length(n));
for i = 1:length(n)
    n_sq = n(i)^2;
    
    idx = find(n_full == n_sq);
    if ~isempty(idx) then
        y(i) = x_val(idx);
    end
end

plot2d3(n, y, 5); 
xtitle("y(n) = x(n^2)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-5, -0.5; 5, 1.5];
a.x_location = "origin";
a.y_location = "origin";
