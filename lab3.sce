// BÀI 1: HÀM TRỄ TÍN HIỆU (DELAY) 
function [yn, yorigin]=delay(xn, xorigin, k)
    yn = xn;
    yorigin = xorigin - k;    
    nx = (1:length(xn)) - xorigin;
    ny = (1:length(yn)) - yorigin;
    
    figure();
    subplot(2,1,1);
    plot2d3(nx, xn, -1);
    a = gca();
    a.data_bounds = [min(nx)-1, min(xn)-1; max(nx)+1, max(xn)+1];
    xtitle('Signal x(n)', 'n', 'Amplitude');
    
    subplot(2,1,2);
    plot2d3(ny, yn, -1);
    a = gca();
    a.data_bounds = [min(ny)-1, min(yn)-1; max(ny)+1, max(yn)+1];
    xtitle('Delayed Signal y(n) = x(n - ' + string(k) + ')', 'n', 'Amplitude');
endfunction
// BÀI 2: HÀM SỚM TÍN HIỆU (ADVANCE) 
function [yn, yorigin]=advance(xn, xorigin, k)
    yn = xn;
    yorigin = xorigin + k; 
    
    nx = (1:length(xn)) - xorigin;
    ny = (1:length(yn)) - yorigin;
    
    figure();
    subplot(2,1,1);
    plot2d3(nx, xn, -1);
    a = gca();
    a.data_bounds = [min(nx)-1, min(xn)-1; max(nx)+1, max(xn)+1];
    xtitle('Signal x(n)', 'n', 'Amplitude');
    
    subplot(2,1,2);
    plot2d3(ny, yn, -1);
    a = gca();
    a.data_bounds = [min(ny)-1, min(yn)-1; max(ny)+1, max(yn)+1];
    xtitle('Advanced Signal y(n) = x(n + ' + string(k) + ')', 'n', 'Amplitude');
endfunction
// BÀI 3: HÀM GẤP TÍN HIỆU (FOLD) 
function [yn, yorigin]=fold(xn, xorigin)
    yn = xn($:-1:1);
    yorigin = length(xn) - xorigin + 1;
    
    nx = (1:length(xn)) - xorigin;
    ny = (1:length(yn)) - yorigin;
    
    figure();
    subplot(2,1,1);
    plot2d3(nx, xn, -1);
    a = gca();
    a.data_bounds = [min(nx)-1, min(xn)-1; max(nx)+1, max(xn)+1];
    xtitle('Signal x(n)', 'n', 'Amplitude');
    
    subplot(2,1,2);
    plot2d3(ny, yn, -1);
    a = gca();
    a.data_bounds = [min(ny)-1, min(yn)-1; max(ny)+1, max(yn)+1];
    xtitle('Folded Signal y(n) = x(-n)', 'n', 'Amplitude');
endfunction


// BÀI 4: HÀM CỘNG HAI TÍN HIỆU (ADD) 
function [yn, yorigin]=add(x1n, x1origin, x2n, x2origin)
    n1_start = 1 - x1origin;
    n1_end = length(x1n) - x1origin;
    
    n2_start = 1 - x2origin;
    n2_end = length(x2n) - x2origin;
    
    n_min = min(n1_start, n2_start);
    n_max = max(n1_end, n2_end);
    n = n_min:n_max;
    
    x1_ext = zeros(1, length(n));
    x2_ext = zeros(1, length(n));
    
    x1_ext( (n1_start - n_min + 1) : (n1_end - n_min + 1) ) = x1n;
    x2_ext( (n2_start - n_min + 1) : (n2_end - n_min + 1) ) = x2n;
    
    yn = x1_ext + x2_ext;
    yorigin = 1 - n_min;
    
    figure();
    subplot(3,1,1);
    plot2d3(n, x1_ext, -1);
    a = gca();
    a.data_bounds = [min(n)-1, min(x1_ext)-1; max(n)+1, max(x1_ext)+1];
    xtitle('Signal x1(n)', 'n', 'Amplitude');
    
    subplot(3,1,2);
    plot2d3(n, x2_ext, -1);
    a = gca();
    a.data_bounds = [min(n)-1, min(x2_ext)-1; max(n)+1, max(x2_ext)+1];
    xtitle('Signal x2(n)', 'n', 'Amplitude');
    
    subplot(3,1,3);
    plot2d3(n, yn, -1);
    a = gca();
    a.data_bounds = [min(n)-1, min(yn)-1; max(n)+1, max(yn)+1];
    xtitle('Added Signal y(n) = x1(n) + x2(n)', 'n', 'Amplitude');
endfunction

// BÀI 5: HÀM NHÂN HAI TÍN HIỆU (MULTI) 
function [yn, yorigin] = multi (x1n, x1origin, x2n, x2origin)
    n1_start = 1 - x1origin;
    n1_end = length(x1n) - x1origin;
    
    n2_start = 1 - x2origin;
    n2_end = length(x2n) - x2origin;
    
    n_min = min(n1_start, n2_start);
    n_max = max(n1_end, n2_end);
    n = n_min:n_max;
    
    x1_ext = zeros(1, length(n));
    x2_ext = zeros(1, length(n));
    
    x1_ext( (n1_start - n_min + 1) : (n1_end - n_min + 1) ) = x1n;
    x2_ext( (n2_start - n_min + 1) : (n2_end - n_min + 1) ) = x2n;
    
    yn = x1_ext .* x2_ext;
    yorigin = 1 - n_min;
    
    figure();
    subplot(3,1,1);
    plot2d3(n, x1_ext, -1);
    a = gca();
    a.data_bounds = [min(n)-1, min(x1_ext)-1; max(n)+1, max(x1_ext)+1];
    xtitle('Signal x1(n)', 'n', 'Amplitude');
    
    subplot(3,1,2);
    plot2d3(n, x2_ext, -1);
    a = gca();
    a.data_bounds = [min(n)-1, min(x2_ext)-1; max(n)+1, max(x2_ext)+1];
    xtitle('Signal x2(n)', 'n', 'Amplitude');
    
    subplot(3,1,3);
    plot2d3(n, yn, -1);
    a = gca();
    a.data_bounds = [min(n)-1, min(yn)-1; max(n)+1, max(yn)+1];
    xtitle('Multiplied Signal y(n) = x1(n) * x2(n)', 'n', 'Amplitude');
endfunction
// BÀI 6: HÀM CHẬP TÍN HIỆU (CONVOLUTION) 



function [yn, yorigin]=convolution(xn, xorigin, hn, horigin)
    yn = convol(xn, hn);
    yorigin = xorigin + horigin - 1;
    
    nx = (1:length(xn)) - xorigin;
    nh = (1:length(hn)) - horigin;
    ny = (1:length(yn)) - yorigin;
    
    figure();
    subplot(3,1,1);
    plot2d3(nx, xn, -1);
    a = gca();
    a.data_bounds = [min(nx)-1, min(xn)-1; max(nx)+1, max(xn)+1];
    xtitle('Input Signal x(n)', 'n', 'Amplitude');
    
    subplot(3,1,2);
    plot2d3(nh, hn, -1);
    a = gca();
    a.data_bounds = [min(nh)-1, min(hn)-1; max(nh)+1, max(hn)+1];
    xtitle('System Impulse Response h(n)', 'n', 'Amplitude');
    
    subplot(3,1,3);
    plot2d3(ny, yn, -1);
    a = gca();
    a.data_bounds = [min(ny)-1, min(yn)-1; max(ny)+1, max(yn)+1];
    xtitle('Convolution Output y(n) = x(n) * h(n)', 'n', 'Amplitude');
endfunction







































































































































































