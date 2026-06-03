clc;
syms x
% F = x^6 - 14*x^4 + 49*x^2 -36 == 0;
% F = x^2 - 5*x + 6;
% solution = solve(F,x);
% disp(solution);
% der1 = diff(F,x); % diff () c'est pour calculer la deriver premiere
% der2 = diff(F,x,2); % diff () c'est pour calculer la deriver seconde
% disp(der1);disp(der2);
% integrale = int(F,x); % in() c'est pour calculer l'integralle
% integralebornee = int(F,x,1,2); % int() c'est pour calculer l'integralle bornée
% disp(integrale); disp(integralebornee);

% f = x^2 + sin(x) + log(x);
% der1 = diff(f,x);
% disp("Dérive première vaut: ");disp(der1);
% integrale = int(f,x);
% disp("L'integrale vaut: ");disp(integrale);
% integrale_definie = int(f,x,1,2);
% disp("L'integrale bornéee de 1 à 2 vaut: ");disp(integrale_definie);
% der3 = diff(f,x,3);
% disp("Dérive 3ème vaut: ");disp(der3);
% integrale_double = int(f,x,2);
% disp("L'intégrale double vaut: ");disp(der1);

%pour la represantation graphique
% X = 0 : 1 : 10;
% Y = 2*X + 1;
% Y1 = 2*X.^2 - 1;
% plot(X,Y);
% hold on ;
% plot(X,Y1);
% title("Courbe de la fonction Y = 2*x + 1");
% xlabel("Valeur de x");
% ylabel("Valeur de y");
% grid on;
% hold off;
% legend("Y = 2x + 1 ", "Y = 2x^2 - 1");


% courbe en 3 dimenssion
t = 0 : 0.1 : 10;
x = cos(t);
y = sin(t);
z = t;
plot3(x,y,z);
xlabel("cost");
ylabel("sint");
zlabel("t");
