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
%%
clear 
tspan = [0,3];
ybv = 1;
n = 50;
[t,y1] = odeEuler(@funkEx2,ybv,tspan,n);
[t,y2] = RK2(@funkEx2,ybv,tspan,n);
[t,y3] = RK4(@funkEx2,ybv,tspan,n);
yex = sin(t)/2 - cos(t)/2 + (3/2)*exp(-t)
semilogy(t,abs(yex-y1))
hold on
semilogy(t,abs(yex-y2),'-o')
semilogy(t,abs(yex-y3),'-x')
grid on
%%
clear 
tspan = [0,2];
ybv = [1;-1];
n = 50;
[t,y1] = odeEuler(@funkEx143,ybv,tspan,n);
plot(t,y1,'x-b');
grid on;