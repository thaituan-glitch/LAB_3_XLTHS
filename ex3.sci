clc; clear; clf;

// ==========================================================
// HÀM FOLD: y(n) = x(-n)
// ==========================================================
function [yn, yorigin] = fold(xn, xorigin)
    yn = xn($:-1:1);
    yorigin = length(xn) - xorigin + 1;
    n_x = (1:length(xn)) - xorigin;
    n_y = (1:length(yn)) - yorigin;
    
    // Tính khung nhìn chung (data_bounds) để n=0 thẳng hàng
    n_min = min([n_x, n_y]) - 1;
    n_max = max([n_x, n_y]) + 1;
    val_min = min([xn, yn]) - 1;
    val_max = max([xn, yn]) + 1;
    bounds = [n_min, val_min; n_max, val_max];

    // --- Đồ thị 1: Tín hiệu gốc x(n) ---
    subplot(2,1,1);
    plot2d3(n_x, xn, 2); 
    e = gce(); e.children.thickness = 3;
    xtitle("Tin hieu goc x(n)", "n", "x(n)");
    xgrid();
    a = gca();
    a.x_location = "origin";
    a.y_location = "origin";
    a.data_bounds = bounds;

    // --- Đồ thị 2: Tín hiệu gấp y(n) = x(-n) ---
    subplot(2,1,2);
    plot2d3(n_y, yn, 5);
    e = gce(); e.children.thickness = 3;
    xtitle("Tin hieu gap y(n) = x(-n)", "n", "y(n)");
    xgrid();
    a = gca();
    a.x_location = "origin";
    a.y_location = "origin";
    a.data_bounds = bounds;
endfunction

// --- THỰC THI VÀ IN KẾT QUẢ ---
[yn, yorigin] = fold([1, -2, 3, 6], 3);

printf("\n======================================");
printf("\nKET QUA PHEP GAP TIN HIEU (FOLDING)");
printf("\n======================================");
printf("\nMang yn:         [ %s ]", strcat(string(yn), "  "));
printf("\nVi tri yorigin:  %d", yorigin);
printf("\n======================================\n");
