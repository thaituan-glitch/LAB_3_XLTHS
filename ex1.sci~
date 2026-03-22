clc; clear; clf;

// ==========================================================
// HÀM DELAY: y(n) = x(n - k)
// ==========================================================
function [yn, yorigin] = delay(xn, xorigin, k)
    if k <= 0 then
        disp("Lỗi: Giá trị k phải lớn hơn 0.");
        return;
    end
    yn = xn;
    yorigin = xorigin - k;
    n_x = (1:size(xn,"*")) - xorigin;
    n_y = (1:size(yn,"*")) - yorigin;
    
    subplot(2,1,1);
    plot2d3(n_x, xn, 2); 
    e = gce(); e.children.thickness = 3;
    xtitle("Tín hiệu gốc x(n)", "n", "x(n)");
    xgrid();
    a = gca();
    a.x_location = "origin";
    a.y_location = "origin";
    // Ép khung nhìn để n=0 thẳng hàng
  a.data_bounds = [min([n_x,n_y])-1, min([xn,yn])-1; max([n_x,n_y])+1, max([xn,yn])+1];
    // Vẽ tín hiệu trễ y(n)
    subplot(2,1,2);
    plot2d3(n_y, yn, 5);
    e = gce(); e.children.thickness = 3;
    xtitle(msprintf("Tín hiệu trễ y(n) = x(n - %d)", k), "n", "y(n)");
    xgrid();
    a = gca();
    a.x_location = "origin";
    a.y_location = "origin";
    // Ép khung nhìn giống subplot trên
    a.data_bounds = [min([n_x,n_y])-1, min([xn,yn])-1; max([n_x,n_y])+1, max([xn,yn])+1];
endfunction
[yn, yorigin] = delay([1, -2, 3, 6], 3, 1);

// Hiển thị kết quả ra Console
printf("\n======================================");
printf("\nMang yn:         [ %s ]", strcat(string(yn), "  "));
printf("\nVi tri yorigin:  %d", yorigin);
printf("\n======================================\n");
