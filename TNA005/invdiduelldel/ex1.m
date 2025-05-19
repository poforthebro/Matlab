clear 
tspan = [0,1];
n = 20;
ybv = 1;

[t,y] = odeEuler(@funkEx1,ybv,tspan,n)
plot(t,y,'x-b') 
yex = exp(t);
hold on
grid on
plot(t,yex,'o-r')
hold off