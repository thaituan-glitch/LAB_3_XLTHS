clear; clf;  // tin hieu goc
n = -10:10;        
x = zeros(1, length(n));
for i = 1 : length (n)
    n_i = n(i)
    if (n_i >= -3 & n_i <= -1  ) then
     x(i) = 1+ n_i/3;
    
 elseif (n_i <= 3 & n_i >= 0 ) then
    x(i) = 1; 
    
else x(i) = 0;
    end
end

//tinh hieu da chuyen doi 
x_fold = x($:-1:1);
x_delay = [zeros(1, 4), x_fold(1 : length(x_fold) - 4)];


plot2d3(n, x_delay, 3); // Cột màu xanh lá
plot(n, x_delay, "g.");
xtitle(" Signal x(n+4)");
xgrid();
a = gca(); a.children(2).children.thickness = 2;
a.x_location = "origin"; 
a.y_location = "origin";
