// BAI 2.1
clc; clear;

n = -5:5;
x = zeros(1, length(n));

for i = 1:length(n)
    if n(i) >= -3 & n(i) <= -1 then
        x(i) = 4/3;
    elseif n(i) >= 0 & n(i) <= 3 then
        x(i) = 1;
    else
        x(i) = 0;
    end
end

scf(1); clf();
plot2d3(n, x, style=2);
xtitle('Tin hieu x(n) - Bai 2.1(a)', 'Truc thoi gian n', 'Bien do x(n)');
// BAI 2.2
clc; clear;

n = -2:3;
x = [0, 1, 2, 4, 3, 1];

m = -1:6;
x_new = zeros(1, length(m));

for i = 1:length(m)
    n_val = 4 - m(i);
    idx = find(n == n_val);
    if ~isempty(idx) then
        x_new(i) = x(idx);
    else
        x_new(i) = 0;
    end
end

scf(2); clf();
subplot(2,1,1);
plot2d3(n, x, style=2);
xtitle('Tin hieu goc x(n)', 'n', 'x(n)');

subplot(2,1,2);
plot2d3(m, x_new, style=5);
xtitle('Tin hieu bien doi x(4-n)', 'm', 'x(4-n)');
// BAI 2.6
clc; clear;

n = -5:5;
x = zeros(1, length(n));
for i = 1:length(n)
    if n(i) >= 0 & n(i) <= 3 then
        x(i) = 1;
    else
        x(i) = 0;
    end
end

y = zeros(1, length(n));
for i = 1:length(n)
    val = n(i)^2;
    idx = find(n == val);
    if ~isempty(idx) then
        y(i) = x(idx);
    else
        y(i) = 0;
    end
end

x2 = zeros(1, length(n));
for i = 1:length(n)
    if (n(i) - 2) >= 0 & (n(i) - 2) <= 3 then
        x2(i) = 1;
    else
        x2(i) = 0;
    end
end

y2 = zeros(1, length(n));
for i = 1:length(n)
    val = n(i)^2;
    idx = find(n == val);
    if ~isempty(idx) then
        y2(i) = x2(idx);
    else
        y2(i) = 0;
    end
end

scf(3); clf();
subplot(2,1,1);
plot2d3(n, y, style=2);
xtitle('Dau ra y(n) = x(n^2)', 'n', 'y(n)');

subplot(2,1,2);
plot2d3(n, y2, style=5);
xtitle('Dau ra khi dau vao dich tre T[x(n-2)]', 'n', 'y2(n)');
