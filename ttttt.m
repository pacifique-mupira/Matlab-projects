
% ---------------------------
% Question 2 : Tracer des fonctions
% ---------------------------

% Axe x
x = 0:0.1:10; % valeurs de 0 à 10 avec un pas de 0.1

% Fonctions
y1 = exp(x);
y2 = sin(x);
y3 = sqrt(x);

% Tracé
plot(x, y1, 'r');   % courbe rouge pour exp(x)
hold on;            % garder le graphique pour ajouter les autres
plot(x, y2, 'g');   % courbe verte pour sin(x)
plot(x, y3, 'b');   % courbe bleue pour sqrt(x)
hold off;

% Légendes
xlabel('x');
ylabel('y');
title('Fonctions simples');
legend('exp(x)', 'sin(x)', 'sqrt(x)');
grid on;
