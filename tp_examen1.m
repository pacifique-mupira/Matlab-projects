% Question 1 deuxieme version

clear; clc;

courant = 120;
longeur = 2.00;
diametre = 0.001;
res_argent = 1.59*10^-8;
res_cuivre = 1.68*10^-8;
res_or = 2.44*10^-8;
res_aluminium = 2.82*10^-8; ddc =  7.85*10^-7;
res_fer = 1.0*10^-7;
surface = (pi*diametre^2)/4;
disp(upper('calcul de la puissance'));    

%dans ce script nous allons utiliser des données predefinies dans notre
%programme càd le courant, la longeur du fil, diametre, ....

disp('voici lrs matériaux que nous utilisons: ');
disp("1.ARGENT     avec resistivivé de  1.59*10^-8 ");
disp("2.CUIVRE     avec resistivivé de  1.68*10^-8 ");
disp("3.OR         avec resistivivé de  2.44*10^-8 ");
disp("4.ALUMINIUM  avec resistivivé de  2.82*10^-8 ");
disp("5.FER        avec resistivivé de  1.0*10^-7  ");
disp("  ");

%nous avons avisager que au lieu que toutes les puissanses de tous
%matériaux s'affiche au meme moment que sa soit l'utilisateur qui indique
%la nature du materiau qu'il veut calculer la puissance


nature = input(" Quelle est la nature de votre fil !! Choisissez seulement un nombre : \n");

 %calcullons la puissance selon le choix de l'utilisateur
 
if nature == 1;
    P1 = courant^2*res_argent*(longeur/surface);
    disp(['La puissance vaut : ', num2str(P1),' W']);
elseif nature == 2;
    P2 = courant^2*res_cuivre*(longeur/surface); 
    disp(['La puissance vaut : ', num2str(P2),' W']);
elseif nature == 3;
    P3 = courant^2*res_or*(longeur/surface);  
    disp(['La puissance vaut : ', num2str(P3),' W']);
elseif nature == 4;
    P4 = courant^2*res_aluminium*(longeur/surface); 
    disp(['La puissance vaut : ', num2str(P4),' W']);
elseif nature == 5;
    P = courant^2*res_fer*(longeur/surface); 
    disp(['La puissance vaut : ', num2str(P),' W']);
else
     disp('Erreur de saisie');
end

 
                
     
          
   
    
    
