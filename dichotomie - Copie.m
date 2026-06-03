% =========================================================================
% RACINE CARRÉE D'UN NOMBRE : DÉMONSTRATION AVEC TROIS MÉTHODES
% =========================================================================
% Ce programme calcule la racine carrée d'un nombre A > 0 saisi par
% l'utilisateur en utilisant trois méthodes distinctes.
% Chaque méthode est implémentée dans sa propre fonction.
% =========================================================================

clear; clc;

% --- Saisie utilisateur ---
A = input('Entrez le nombre dont vous voulez la racine carrée (A > 0) : ');
if A <= 0
    error('Le nombre doit être strictement positif.');
end

tol = input('Entrez la tolérance souhaitée (par défaut 1e-10) : ');
if isempty(tol), tol = 1e-10; end

max_iter = input('Entrez le nombre maximal d''itérations (par défaut 100) : ');
if isempty(max_iter), max_iter = 100; end

fprintf('\nValeur exacte de √%.6f = %.15f\n\n', A, sqrt(A));

% =========================================================================
% 1. MÉTHODE DE DICHOTOMIE
% =========================================================================
fprintf('=== MÉTHODE DE DICHOTOMIE ===\n');
[racine_dich, iter_dich] = racine_dichotomie(A, tol, max_iter);
fprintf('Résultat : √%.6f ≈ %.15f (après %d itérations)\n\n', A, racine_dich, iter_dich);

% =========================================================================
% 2. MÉTHODE DU POINT FIXE
% =========================================================================
fprintf('=== MÉTHODE DU POINT FIXE ===\n');
[racine_fixe, iter_fixe] = racine_point_fixe(A, tol, max_iter);
fprintf('Résultat : √%.6f ≈ %.15f (après %d itérations)\n\n', A, racine_fixe, iter_fixe);

% =========================================================================
% 3. MÉTHODE DE NEWTON‑RAPHSON
% =========================================================================
fprintf('=== MÉTHODE DE NEWTON‑RAPHSON ===\n');
[racine_newton, iter_newton] = racine_newton(A, tol, max_iter);
fprintf('Résultat : √%.6f ≈ %.15f (après %d itérations)\n\n', A, racine_newton, iter_newton);

% =========================================================================
% FONCTIONS (placées en fin de fichier)
% =========================================================================

% -------------------------------------------------------------------------
% Fonction : racine_dichotomie
% -------------------------------------------------------------------------
% But : calcule sqrt(A) par la méthode de dichotomie.
% Entrées :
%   A        : nombre dont on veut la racine
%   tol      : tolérance (précision souhaitée)
%   max_iter : nombre maximal d'itérations
% Sorties :
%   x        : approximation de sqrt(A)
%   n_iter   : nombre d'itérations effectuées
% -------------------------------------------------------------------------
function [x, n_iter] = racine_dichotomie(A, tol, max_iter)
    % Définition de la fonction f(x) = x^2 - A
    % (on utilise une fonction interne simple)
    f = @(x) x^2 - A;
    
    % Choix de l'intervalle initial [a, b] avec f(a) < 0 et f(b) > 0
    a = 0;
    b = max(1, A);  % garantit f(b) >= 0
    
    % Vérification rapide (théoriquement toujours vraie)
    if f(a) * f(b) >= 0
        error('Intervalle initial invalide');
    end
    
    % Boucle de dichotomie
    for n_iter = 1:max_iter
        m = (a + b) / 2;   % point milieu
        fm = f(m);         % valeur de f au milieu
        err = (b - a) / 2; % demi-largeur = erreur absolue
        
        % Affichage de l'itération (optionnel)
        fprintf('Itération %3d : a = %.6f, b = %.6f, m = %.6f, f(m) = %+.6e\n', ...
                n_iter, a, b, m, fm);
        
        % Condition d'arrêt
        if abs(fm) < tol || err < tol
            x = m;
            return;
        end
        
        % Réduction de l'intervalle
        if f(a) * fm < 0
            b = m;   % la racine est dans [a, m]
        else
            a = m;   % la racine est dans [m, b]
        end
    end
    
    % Si on sort sans avoir convergé, on renvoie la dernière valeur
    x = m;
    warning('Dichotomie : nombre maximal d''itérations atteint');
end

% -------------------------------------------------------------------------
% Fonction : racine_point_fixe
% -------------------------------------------------------------------------
% But : calcule sqrt(A) par la méthode du point fixe avec g(x) = (x+A)/(x+1).
% Entrées :
%   A        : nombre dont on veut la racine
%   tol      : tolérance (précision souhaitée)
%   max_iter : nombre maximal d'itérations
% Sorties :
%   x        : approximation de sqrt(A)
%   n_iter   : nombre d'itérations effectuées
% -------------------------------------------------------------------------
function [x, n_iter] = racine_point_fixe(A, tol, max_iter)
    % Fonction g (point fixe) : x = (x + A) / (x + 1)
    g = @(x) (x + A) / (x + 1);
    
    % Valeur initiale : milieu de l'intervalle [0, max(1,A)]
    x_old = max(1, A) / 2;
    fprintf('Valeur initiale x0 = %.6f\n', x_old);
    
    % Itérations
    for n_iter = 1:max_iter
        x_new = g(x_old);                % calcul de la nouvelle itérée
        err = abs(x_new - x_old);        % erreur estimée
        
        fprintf('Itération %3d : x_n = %.6f, g(x_n) = %.6f, erreur = %.6e\n', ...
                n_iter, x_old, x_new, err);
        
        if err < tol
            x = x_new;
            return;
        end
        
        x_old = x_new;   % préparation de l'itération suivante
    end
    
    % Si on sort sans converger
    x = x_new;
    warning('Point fixe : nombre maximal d''itérations atteint');
end

% -------------------------------------------------------------------------
% Fonction : racine_newton
% -------------------------------------------------------------------------
% But : calcule sqrt(A) par la méthode de Newton-Raphson (formule de Héron).
% Entrées :
%   A        : nombre dont on veut la racine
%   tol      : tolérance (précision souhaitée)
%   max_iter : nombre maximal d'itérations
% Sorties :
%   x        : approximation de sqrt(A)
%   n_iter   : nombre d'itérations effectuées
% -------------------------------------------------------------------------
function [x, n_iter] = racine_newton(A, tol, max_iter)
    % Valeur initiale (même que pour le point fixe)
    x_old = max(1, A) / 2;
    fprintf('Valeur initiale x0 = %.6f\n', x_old);
    
    % Itérations
    for n_iter = 1:max_iter
        % Formule de Newton : x_new = x_old - (x_old^2 - A) / (2*x_old)
        % qui s'écrit aussi (x_old + A/x_old) / 2
        x_new = (x_old + A / x_old) / 2;
        err = abs(x_new - x_old);
        
        fprintf('Itération %3d : x_n = %.6f, x_{n+1} = %.6f, erreur = %.6e\n', ...
                n_iter, x_old, x_new, err);
        
        if err < tol
            x = x_new;
            return;
        end
        
        x_old = x_new;
    end
    
    x = x_new;
    warning('Newton : nombre maximal d''itérations atteint');
end


