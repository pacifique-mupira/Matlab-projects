syms t
R = t^2 - 6 * t + 8;
sol = solve(R,t);
disp(sol);
r_num = matlabFunction(R);
fplot(r_num,[0 6]);
title("resistance mecanique");
xlabel("axe des x");
ylabel("axe de R");
grid on;