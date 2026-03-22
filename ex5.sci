clc; clear; clf();

// ==========================================================
// HÀM NHÂN HAI TÍN HIỆU: y(n) = x1(n) * x2(n)
// ==========================================================
function [yn, yorigin] = multi(x1n, x1origin, x2n, x2origin)
    n1 = (1:length(x1n)) - x1origin;
    n2 = (1:length(x2n)) - x2origin;

    n_min = min([n1, n2]);
    n_max = max([n1, n2]);
    n = n_min : n_max;
   
    y1 = zeros(1, length(n));
    y2 = zeros(1, length(n));
    y1(find((n >= min(n1)) & (n <= max(n1)))) = x1n;
    y2(find((n >= min(n2)) & (n <= max(n2)))) = x2n;
    
    yn = y1 .* y2;
    

    yorigin = find(n == 0);
    n_view = [min(n)-1, max(n)+1];
    v_view = [min([x1n, x2n, yn])-1, max([x1n, x2n, yn])+1];
    rect_bounds = [n_view(1), v_view(1); n_view(2), v_view(2)];

    //  x1(n)
    subplot(3,1,1);
    plot2d3(n1, x1n, 2); h = gce(); h.children.thickness = 3;
    xtitle("Tin hieu x1(n)"); xgrid();
    a = gca(); a.data_bounds = rect_bounds; a.x_location = "origin"; a.y_location = "origin";

    // x2(n)
    subplot(3,1,2);
    plot2d3(n2, x2n, 3); h = gce(); h.children.thickness = 3;
    xtitle("Tin hieu x2(n)"); xgrid();
    a = gca(); a.data_bounds = rect_bounds; a.x_location = "origin"; a.y_location = "origin";

    //  y(n) = x1(n) * x2(n)
    subplot(3,1,3);
    plot2d3(n, yn, 5); h = gce(); h.children.thickness = 3;
    xtitle("Tin hieu tich y(n) = x1(n) * x2(n)"); xgrid();
    a = gca(); a.data_bounds = rect_bounds; a.x_location = "origin"; a.y_location = "origin";
endfunction

// --- CHẠY THỬ VÍ DỤ ---
// Sử dụng dữ liệu ví dụ bài 4: 
// x1 = [0, 1, 3, -2], gốc tại x1(0)=0 (vị trí 1)
// x2 = [1, 1, 2, 3], gốc tại x2(0)=1 (vị trí 2)
[yn_res, yorg_res] = multi([0, 1, 3, -2], 1, [1, 1, 2, 3], 2);

// In kết quả ra màn hình để kiểm chứng
printf("\n--- KET QUA PHEP NHAN ---");
printf("\nMang yn:         [ %s ]", strcat(string(yn_res), "  "));
printf("\nVi tri yorigin:  %d", yorg_res);
printf("\n------------------------\n");
