% QUESTION NUMERO 3

Tc_depart = input('Température de départ (°C) : ');
pas = input('Incrément (càd pas) (°C) : ');
n = input('Nombre de lignes : ');

disp('Celsius     Fahrenheit');
for i = 0:n-1
    Tc = Tc_depart + i*pas;
    Tf = (9/5)*Tc + 32;
    fprintf('%.2f       %.2f\n', Tc, Tf);
end
