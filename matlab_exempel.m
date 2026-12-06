%% Föreläsning 1, MATLAB
%% Interaktiva beräkningar i Command Window

a = 1
b = 5, c = 2e-1
log(2*a^3)
%% Tilldelning av variabler (skalärer, vektorer, matriser)

clear
a = 17
% Tilldelning av radvektor 
v1 = [1 5 exp(1) 2]
% Tilldelning av kolumnvektor 
v2 = [1 5 exp(1) 2]'
% Tilldelning av matris
A = [ 1 3 3; 9 1 pi]
% Visa information om befintliga variabler
whos 
% Notera att alla variabler uppfattas som matriser, 
% t.ex. skalären a är 1x1 matris

disp('Notera att alla variabler uppfattas som matriser, t.ex. skalären a är 1x1 matris')
%% Räkneoperationer

% Addition och subtraktion
b = a + 10
B = A - 1
% Multiplikation och division 
b = a*3
b = a/3
B = A*3
% Skapa (kolumn)vektorer x och y
x = [1 1 1]';
y = [2 3 4]';
%% 
% Skalärprodukten mellan dessa ges av
% 
% $$x^Ty$$

res = x'*y
% Matris-vektor-produkt
A = [1 1 1; 2 2 2]
%% 
% I linjär algebra skriver vi 
% 
% $$b = Ax$$

% I MATLAB: 
b = A*x
%% Funktionsgrafer

clear
% Skapa en vektor x, dessa blir punkter på x-axeln
x = linspace(-3,3);

% Beräkna y1 = x^2 för dessa punkter
y1 = x.*x;      % Operationen .* utför elementvis multiplikation

% Beräkna y2 = 3sin(5x) 
y2 = 3*sin(5*x);    

% Plotta funktionerna 
plot(x,y1)
% Hold on för att behålla föregående graf, utan hold on suddas y1
hold on
plot(x,y2,'r')
hold off
% Ge förklarande text på x- och y-axeln
xlabel('x')
ylabel('y(x)')

% Ge förklaring på de olika plottarna
legend('y = x^2', 'y = 3sin(5x)')
%% Mer om matriser

clear
% Skapa en matris 
x = [1 5]
size(x)
% Tilldela ny element utanför 
x(3) = 4
size(x)
%% Kolonoperatorn :
% Stega fram från 1 till 10 med steglängder 1

1:10
% Steg från 1 till 10 med steglängder 2
1:2:10
% Det går att stega baklänges också
% nu är start 9, steglängd -3 fram till -5
9:-2:-2
%% Delmatriser

A = [1 2 3; 4 5 6; 7 8 9]
%% Indexeringen för en matris: radindex, och kolumnindex
% T.ex. Plocka upp elementet i rad 3, och kolumn 1

A(3,1)
% Fösta kolumnen av A, : ger alla index
A(:,1)
%% Andra raden ur A, : ger alla index

A(2,:)
% Plocka ut delmatriser, 
% T.ex. rad 1 och 2 och kolumn 2 och 3
A(1:2,2:3)
%% Eller rad 1 och 3 och kolumn 1 och 3

A([1,3],[1,3])
%% Linjär algebra
% Skapa en ny matris

B = [1 2 1; 1 -1 2; -1 0 0]
%% Beräkna inversen av B

invB = inv(B)
%% Kontroll: 
% $$B B^{-1} = I, \qquad B^{-1}B = I$$

B*invB
invB*B
%% Beräkna determinanten av B

det(B)
%% Beräkna determinanten av A

det(A)
%% Determinanten av A blir 0
% Vad betyder det? Någon (eller flera) kolumn är lijär kombination av de andra

% Man kan visa att 2*A(:,2)-1*A(:,1) = A(:,3)
2*A(:,2)-1*A(:,1)
%% Då har A ett icketrivial nollrum, hur ser den ut?

v = null(A)
% Vektorn v utgör en bas för nollrummet till A.
%% Då ska ju A*v vara noll

A*v
%% Har B ett icketrivialt nollrum?

null(B)
% Nej, B har endast noll-vektorn i sitt nollrum. 
% Vi säger att B har endast ett trivialt nollrum.
%% Beräkna egenvärden och egenvektorer

eig(A)
[V,L] = eig(A)
%% v är den första egenvektorn

v = V(:,1);

% Kontroll av egenvektor och egenvärde
%% 
% $$A v = \lambda v$$

A*v
v*L(1,1)
%% Generera matriser automatiskt

% Generera matris med nollor
A0 = zeros(3,2)
% Generera matris med 1 överallt 
A1 = ones(2)
% Generera enhetsmatrisen, 1 i diagonalen och 0 annars.
E = eye(2)
% Generera matris med (normalfördelade) slumptal
R = randn(3,3)
% Vi kan sätta samman matriser, förutsatt att relevanta dimensioner stämmer
% överens. 
A = [A0; A1; E]
A = [R A0]
%% Använd "help" för info om en funktion

help max
% Skapa en vektor med 5 slumptal
r = randn(5,1)
% Största elementet ur r
m = max(r) 
% Största elementet och dess index (plats)
[m,ind] = max(r)
r(ind)