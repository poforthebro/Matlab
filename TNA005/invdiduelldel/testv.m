clear
%%
clear
funkdugga(5,[1.5;0;-2.5])
%%
bgv = [1;0;-3];
tspan = [1,2];
n = 38;
[t,y] = RK2(@funkdugga,bgv,tspan,n);
plot(t,y(2,:))
y(2,t == 2.0)

%%
zbv = [0;10;0;10];
tspan = [0,5];
n = 200;
[~,z1] = RK4(@funk1,zbv,tspan,n)
plot(z1(1,:),z1(3,:),'o-')
grid on
axis equal
t(39)
y(1,39)