clf();

n = -5:5;

x2_val = zeros(1, 31); 
n_full = -15:15;
x2_val(n_full >= 2 & n_full <= 5) = 1;

y2 = zeros(1, length(n));
for i = 1:length(n)
    n_sq = n(i)^2;
    idx = find(n_full == n_sq);
    if ~isempty(idx) then
        y2(i) = x2_val(idx);
    end
end

plot2d3(n, y2, 6); 
xtitle("y2(n) = T[x2(n)] = x2(n^2)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-5, -0.5; 5, 1.5];
a.x_location = "origin";
a.y_location = "origin";
