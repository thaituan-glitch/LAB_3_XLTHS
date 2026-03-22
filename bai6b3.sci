clf();

n = -5:5;
y = zeros(1, length(n));
y(n >= -1 & n <= 1) = 1;
y2_prime = zeros(1, length(n));
k = 2; 
for i = 1:length(n)
    n_prev = n(i) - k;
    idx = find(n == n_prev);
    if ~isempty(idx) then
        y2_prime(i) = y(idx);
    end
end

plot2d3(n, y2_prime, 3); 
xtitle("y''_2(n) = y(n - 2)");
xgrid();
a = gca();
a.children.children.thickness = 3;
a.data_bounds = [-5, -0.5; 5, 1.5];
a.x_location = "origin";
a.y_location = "origin";
