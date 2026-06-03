syms x
%1) definition du polynôme
P = [1 0 -5 0 4];
%P = x^4 - 5*x^2 + 4;

%2) affichage de coefficients du polynôme
disp(P);

%3) calcul et affichage  de P(3)
sol = polyval(P,3);
disp(sol);

% 4) calcul et affichage des coeggicients de la denivée du polynôme
derive = polyder(P);
disp(derive);

% 5) calcul et affichage de la primitive
integral = polyint(P);
disp(integral);

% 6) Trace de la courbe sur l'interval [-3,3]
x = linspace(-3,3,length(P));
plot(x,P);

%7) titre, axes, grilles
title("Fonction polynôme");
xlabel("Axe des x");
ylabel("Axe des y");
grid on;



