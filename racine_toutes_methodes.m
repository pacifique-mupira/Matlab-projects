clc;
clear;

% ====== Entrée utilisateur ======
N = input('Entrer le nombre N (N > 0) : ');
n = input('Nombre de décimales souhaitées : ');

% ====== Menu ======
disp('Choisir la méthode :');
disp('1 - Dichotomie');
disp('2 - Point fixe');
disp('3 - Newton-Raphson');

choix = input('Votre choix : ');

% ====== TRAITEMENT ======

switch choix
    
    % =========================
    % 1) DICHOTOMIE
    % =========================
    case 1
        a = 0;
        b = max(1, N);
        f = @(x) x^2 - N;

        if f(a)*f(b) > 0
            disp('Erreur : mauvais intervalle');
        else
            i = 1;
            x(i) = (a + b)/2;
            x(i) = round(x(i), n);

            while abs(b - a) > 10^(-n)
                i = i + 1;

                if f(x(i-1)) * f(a) < 0
                    b = x(i-1);
                else
                    a = x(i-1);
                end

                x(i) = (a + b)/2;
                x(i) = round(x(i), n);
            end

            disp(['Racine (Dichotomie) = ', num2str(x(i))]);
        end

    % =========================
    % 2) POINT FIXE
    % =========================
    case 2
        g = @(x) 0.5*(x + N/x);

        x(1) = N;
        i = 1;

        while true
            i = i + 1;

            x(i) = g(x(i-1));
            x(i) = round(x(i), n);

            if abs(x(i) - x(i-1)) < 10^(-n)
                break;
            end
        end

        disp(['Racine (Point fixe) = ', num2str(x(i))]);

    % =========================
    % 3) NEWTON-RAPHSON
    % =========================
    case 3
        f = @(x) x^2 - N;
        df = @(x) 2*x;

        x(1) = N;
        i = 1;

        while true
            i = i + 1;

            x(i) = x(i-1) - f(x(i-1))/df(x(i-1));
            x(i) = round(x(i), n);

            if abs(x(i) - x(i-1)) < 10^(-n)
                break;
            end
        end

        disp(['Racine (Newton) = ', num2str(x(i))]);

    otherwise
        disp('Choix invalide');
end
disp("Les valeurs successives : ");
disp(x');