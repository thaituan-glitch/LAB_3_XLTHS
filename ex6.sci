clc; clear; clf();

// ==========================================================
// HÀM TÍCH CHẬP: y(n) = x(n) * h(n)
// ==========================================================
function [yn, yorigin] = convolution(xn, xorigin, hn, horigin)
    yn = convol(xn, hn);
    yorigin = xorigin + horigin - 1;
    
    nx = (1:length(xn)) - xorigin;
    nh = (1:length(hn)) - horigin;
    ny = (1:length(yn)) - yorigin;
    
    n_min = min([nx, nh, ny]) - 1;
    n_max = max([nx, nh, ny]) + 1;
    v_min = min([xn, hn, yn]) - 1;
    v_max = max([xn, hn, yn]) + 1;
    rect_bounds = [n_min, v_min; n_max, v_max];

    subplot(3,1,1);
    plot2d3(nx, xn, 2); h = gce(); h.children.thickness = 3;
    xtitle("Tin hieu vao x(n) = [1, 1, 2]"); xgrid();
    a = gca(); a.data_bounds = rect_bounds; a.x_location = "origin"; a.y_location = "origin";

 
    subplot(3,1,2);
    plot2d3(nh, hn, 3); h = gce(); h.children.thickness = 3;
    xtitle("Dap ung xung h(n) = [1, 2, 1]"); xgrid();
    a = gca(); a.data_bounds = rect_bounds; a.x_location = "origin"; a.y_location = "origin";

    subplot(3,1,3);
    plot2d3(ny, yn, 5); h = gce(); h.children.thickness = 3;
    xtitle("Ket qua tich chap y(n) = x(n) * h(n)"); xgrid();
    a = gca(); a.data_bounds = rect_bounds; a.x_location = "origin"; a.y_location = "origin";
endfunction

// --- CHẠY THỬ VÍ DỤ ---
// x = [1, 1, 2], gốc tại vị trí 1 (n=0)
// h = [1, 2, 1], gốc tại vị trí 1 (n=0)
x_input = [1, 1, 2]; x_org = 1;
h_input = [1, 2, 1]; h_org = 1;

[yn_res, yorg_res] = convolution(x_input, x_org, h_input, h_org);

// Hiển thị kết quả ra Console
printf("\n--- KET QUA PHEP TICH CHAP ---");
printf("\nMang yn:         [ %s ]", strcat(string(yn_res), "  "));
printf("\nVi tri yorigin:  %d", yorg_res);
printf("\n----------------------------\n");
