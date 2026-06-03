
% Question 1 : Puissance dissipée dans un fil

% Données
diametre = 0.001; % m
longueur = 2;     % m
I = 120;          % ampères

% Rayon et section
rayon = diametre / 2;
A = pi * rayon^2;

% Matériaux et résistivités
materiaux = {'Argent','Cuivre','Or','Aluminium','Fer'};
rho = [1.59e-8, 1.68e-8, 2.44e-8, 2.82e-8, 1.00e-7];

% Affichage
%R = resistance
disp('Matériau      R (Ohm)      P (W)');
for i = 1:5
    R = rho(i) * longueur / A; % calcul résistance
    P = I^2 * R;               % calcul puissance
    fprintf('%-10s   %.5f   %.2f\n', materiaux{i}, R, P);
end
