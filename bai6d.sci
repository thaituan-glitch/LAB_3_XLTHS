clf();
n = -2:8;


x = zeros(1, length(n));
x(n >= 0 & n <= 3) = 1;


y = zeros(1, length(n));
for i = 1:length(n)
    y(i) = n(i) * x(i);
end


y_prime_2 = [zeros(1, 2), y(1:$-2)];


x2 = [zeros(1, 2), x(1:$-2)];


y2 = zeros(1, length(n));
for i = 1:length(n)
    y2(i) = n(i) * x2(i);
end


subplot(5,1,1); plot2d3(n, x, 2); 
xtitle("1. Tin hieu test goc x(n)"); xgrid();
a=gca(); a.x_location="origin"; a.y_location="origin"; a.data_bounds=[-2,-0.5; 8,1.5]; a.children.children.thickness=2;

// Đồ thị 2: y(n)
subplot(5,1,2); plot2d3(n, y, 5); 
xtitle("2. Ngo ra y(n) = n*x(n)"); xgrid();
a=gca(); a.x_location="origin"; a.y_location="origin"; a.data_bounds=[-2,-0.5; 8,6]; a.children.children.thickness=2;

// Đồ thị 3: y'(n) = y(n-2)
subplot(5,1,3); plot2d3(n, y_prime_2, 3); 
xtitle("3. Tre ngo ra y''(n) = y(n-2)"); xgrid();
a=gca(); a.x_location="origin"; a.y_location="origin"; a.data_bounds=[-2,-0.5; 8,6]; a.children.children.thickness=2;

// Đồ thị 4: x2(n) = x(n-2)
subplot(5,1,4); plot2d3(n, x2, 4); 
xtitle("4. Ngo vao tre x2(n) = x(n-2)"); xgrid();
a=gca(); a.x_location="origin"; a.y_location="origin"; a.data_bounds=[-2,-0.5; 8,1.5]; a.children.children.thickness=2;

// Đồ thị 5: y2(n) = T[x2(n)] = n*x2(n)
subplot(5,1,5); plot2d3(n, y2, 6); 
xtitle("5. Dap ung voi ngo vao tre y2(n)"); xgrid();
a=gca(); a.x_location="origin"; a.y_location="origin"; a.data_bounds=[-2,-0.5; 8,6]; a.children.children.thickness=2;

// --- KẾT LUẬN ---
printf("\n--- KIEM TRA LOGIC CAU (D) ---\n");
if isequal(y_prime_2, y2) then
    printf("Ket qua: y2(n) == y(n-2)\n");
    printf("KET LUAN: HE THONG BAT BIEN THEO THOI GIAN\n");
else
    printf("Ket qua: y2(n) != y(n-2)\n");
    printf("KET LUAN: HE THONG BIEN DOI THEO THOI GIAN (Time-Variant)\n");
end
