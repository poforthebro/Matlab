% a) 
Kx = [-1 -1 1 1 -1];
Ky = [-1 1 1 -1 -1];

plot(Kx,Ky,'k')
axis equal 
grid on
hold on
xlim([-1.5 1.5])
ylim([-1.5 1.5])

% b)
t = linspace(0,2*pi,200);
Cx = cos(t);
Cy = sin(t);
plot(Cx,Cy,'r--');

% d)
n1 = 500;
n2 = 2000;
n3 = 5000;
[p1,x,y] = approximeraPi(n1);
[p2,~,~] = approximeraPi(n2);
[p3,~,~] = approximeraPi(n3);
p = [p1;p2;p3]

appFel1 = abs(pi-p1);
appFel2 = abs(pi-p2);
appFel3 = abs(pi-p3);
appFel = [appFel1;appFel2;appFel3]

% e)
plot(x,y,'bo');

% c)
function [p,x,y] = approximeraPi(n)

x = 2*rand(n,1)-1;
y = 2*rand(n,1)-1;
r = sqrt(x.*x + y.*y);

nc = 0;
for i = 1:length(r)
    if r(i) < 1
        nc = nc + 1;
    end
end

p = 4*nc/n;

end