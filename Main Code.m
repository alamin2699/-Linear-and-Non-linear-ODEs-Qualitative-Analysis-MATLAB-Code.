%% fimplicit and fplot commands are VVI

fimplicit(@(x,y) x.^2 - y.^2-1);
f = @(x,y) x.^2 + y.^2 - 3;
fimplicit(f, [-5,5,-5,5])

%%
% Concentric two circles
f1 = @(x,y) x.^2 + y.^2 - 2;
fimplicit(f1,':r');
hold on

f2 = @(x,y) x.^2 + y.^2 - 1;
fimplicit(f2,'-g','LineWidth',2);

hold off

%%
% Function handle and line style, line color and line width style
fp = fimplicit(@(x,y) y.*sin(x) + x.*cos(y) - 1);
fp.Color = 'r';
fp.LineStyle = '--';
fp.LineWidth = 2;

%%
% 
syms y(x)
eq1=(diff(y,x,1)==x);
ysol(x)=dsolve(eq1);

x=-7:0.01:7;
for c=-5:5;
    y=(x.^2)/2+c;
    plot(x,y, 'LineWidth', 2);
    hold on
    grid on
end

%%
%Checking the output solutions
clc; clear; close;
syms y(x)
eq2=(diff(y,x,1)==((-x)/(2*y))+((3*y)/(2*x)));
y2sol=dsolve(eq2);

%%
% Solution of boundary value problem
syms y(x) a
eq1=(diff(y,x,1)==a*y);
con=(y(0)==5); % single initial value problem
ysol(x)=dsolve(eq1,con);

%%
% Solution of 2nd order boundary value problem
syms y(x) a b
eq1=(diff(y,x,2)==a*y);
Dy=diff(y,x)% two initial conditions
con=[y(0)==b, Dy(0)==1];
ysol(x)=dsolve(eq1,con);

%%
% System of differential equation
% Output solution in structure form
syms y(t) z(t)
eqns = [diff(y,t) == z, diff(z,t) == -y];
sol = dsolve(eqns);
soly(t) = sol.y;
solz(t) = sol.z;

%%
% System of differential equation
% Output solution in vector form
syms y(t) z(t)
eqns = [diff(y,t)==z, diff(z,t)==-y];
[ysol(t) zsol(t)] = dsolve(eqns);

%%
% When no solution is found ; Warning: Unable to find explicit solution. 
syms y(x) % Warning: Unable to find explicit solution. 
eqn = diff(y,x, 2) == (1 - y^2)*diff(y,x,1) - y;
dsolve(eqn);
% this ODE can also be written in the short form as 
eqn = diff(y,2) == (1 - y^2)*diff(y) - y;
dsolve(eqn);

%%
clc; clear; close;
syms y(x)  % solution didn't arise in closed form 
eq3=diff(y,x,1)==exp(x.^2);
ysol(x)=dsolve(eq3);

%% solution didn't find and imaginary solutions arises
deq3=((diff(y,x,1).^2==-1));
sol=dsolve(deq3);

%%
%NUMERICAL SOLUTION
tspan = [0 5];
y0 = 0;
f=@(t,y)(2*t);
[t,y] = ode45(@(t,y) 2*t, tspan, y0);
plot(t,y, 'r')
%%
tspan = [0 5];
y0 = 0;
f=@(t,y)(2*t);
[t,y] = ode45(f, tspan, y0);
plot(t,y, 'r')

%% EXAMPLE OF PHASE PLANE 
plotpp(@(t,x)[x(2);-x(1)-1*x(2)]);
plotpp(@(t, x) [x(2); -x(1) + 0.8*(1 - x(1)^2)*x(2)]);
plotpp(@(t, x) [x(2); 0.5 - sin(x(1)) - 0.2*x(2)]);


plotpp(@(t, x) [2*x(1)-7*x(2); 3*x(1)-8*x(2)]); % node

plotpp(@(t, x) [8*x(1)-(x(2)).^2; -6*x(2)+6*(x(1)).^2]);% 

plotpp(@(t, x) [-x(1)+2*x(2); -2*x(1)-x(2)]);% Spiral

plotpp(@(t, x) [x(1)+x(2); -9*x(1)+x(2)]);% Spiral

plotpp(@(t, x) [5*x(1)+3*x(2); -x(1)+x(2)]);% Node unstable

plotpp(@(t, x) [-5*x(1)-2*x(2); 4*x(1)+x(2)]);% Node stable

plotpp(@(t, x) [7*x(1)+3*x(2); 3*x(1)-x(2)]);% saddle point

plotpp(@(t, x) [3*x(1)-4*x(2); x(1)-x(2)]);% saddle point

plotpp(@(t, x) [2*x(1); 2*x(2)]);% 

plotpp(@(t, x) [x(2); -9*x(1)]);% center


%%
odefun = @(t, x) [x(2); 0.5 - sin(x(1)) - 0.2*x(2)];
     plotpp(odefun, 'plotNonSaddleTrajectory', false,...
                                 'plotQuiver', false, 'axisMarginRatio', 0.5,...
                                'arrowDensity', 0.1,...
                                 'xlim', [-2*pi, 2*pi], 'ylim', [-3, 3]);
%     set(gcf, 'unit', 'centimeters', 'position', [0,0,14,8])
%     set(gca, 'ticklabelinterpreter', 'latex',...
%              'xtick', -2*pi:pi:2*pi,...
%              'xticklabels', {'$$-2\pi$$','$$-\pi$$',...
%                              '$$0$$','$$\pi$$','$$\delta\mathrm{(rad)}$$'});
%     ylabel('$$\omega\mathrm{(p.u.)}$$', 'interpreter', 'latex');
%     legend({'Trajectory'}, 'Interpreter',"latex", 'location', 'northwest')

%%
% slope field or direction field by quiver command and gradient command
clc; clear; close;
f=@(t,y) (t-y);
h=-2:0.2:2; v=-2:0.2:2;
[T,Y]=meshgrid(h,v);
f=vectorize(f); f=eval(f);
dY=feval(f,T,Y); dT=ones(size(dY)); L=sqrt(1+dY.^2);
quiver(T,Y,dT./L, dY./L, 0.4,'.k');
axis tight;
hold on;

for y0=-2:0.5:2
[ts,ys]=ode45(f,[-2,2],y0);
plot(ts,ys,'LineWidth', 2.5 )
end


%%
[x,y] = meshgrid(0:0.2:2,0:0.2:2);
u = cos(x).*y;
v = sin(x).*y;
quiver(x,y,u,v);

%% 
% quiver and contour plot in the same figure
spacing = 0.2;
[X,Y] = meshgrid(-2:spacing:2);
Z = X.*exp(-X.^2 - Y.^2);
[DX,DY] = gradient(Z,spacing);
quiver(X,Y,DX,DY);
hold on
contour(X,Y,Z)
axis equal
hold off

%%
[X,Y] = meshgrid(-2:.2:2);
Z = X.*exp(-X.^2 - Y.^2);
[DX,DY] = gradient(Z,.2,.2);

figure
contour(X,Y,Z)
hold on
quiver(X,Y,DX,DY)
hold off

%% THIS CODE IS VVI FOR FINDING SOME POINT 
y = sin(-1:0.25:0.5);
yp = gradient(y,0.25);

x = -3:0.2:3;
y = x';
f = x.^2 .* y.^3;
[fx,fy] = gradient(f,0.2)
x0 = 1;
y0 = -2;
t = (x == x0) & (y == y0);
indt = find(t);
f_grad = [fx(indt) fy(indt)]

%%
syms x y
f = -(sin(x) + sin(y))^2;
g = gradient(f, [x, y])
[X, Y] = meshgrid(-1:.1:1,-1:.1:1);
G1 = subs(g(1), [x y], {X,Y});
G2 = subs(g(2), [x y], {X,Y});
quiver(X, Y, G1, G2)
quiver(X, Y, G1, G2, 0.8)

%%
syms x
rsums(x^2,0,5);

%%
%  portrait.m 
[x,y] = meshgrid(-3:0.2:3,-3:0.2:3);
n = size(x);
u = ones(n);
v = 1 - x.*y.^2; 

for i = 1:numel(x)
    rac = 2*sqrt(u(i)^2 + v(i)^2);
    u(i) = u(i)/rac;
    v(i) = v(i)/rac;
end

xspan = [-2,3];
x0 = -2; 
[xx,yy] = ode45(@(x,y) 1-x*y^2, xspan, x0);
figure
hold on 
quiver(x,y,u,v)
plot(xx,yy,'-')

%%
syms y(t)
eq1=(diff(y,t,1)==t-y);
sol1=dsolve(eq1)

%%
[X,Y] = meshgrid(-pi:pi/8:pi,-pi:pi/8:pi);
U = sin(Y);
V = cos(X);
q1 = quiver(X,Y,U,V, 'r');
L=sqrt(U.^2+V.^2);
q = quiver(X,Y,U./L,V./L, 'r');
q.ShowArrowHead = 'off'; % showoff the arrow head of each vector
q.Marker = '.'; % add . of each vector
q.Marker = '*'; % add * of each vector

%%
[X,Y] = meshgrid(-5:0.5:5,-5:0.5:5);
U = X;
V = Y;
q1 = quiver(X,Y,U,V, 'r');

%%
[X,Y] = meshgrid(-5:0.5:5,-5:0.5:5);
U = -Y;
V = X;
q1 = quiver(X,Y,U,V, 'r');
%%
[X,Y] = meshgrid(-5:0.5:5,-5:0.5:5);
U = Y;
V = zeros(21,21);
q1 = quiver(X,Y,U,V,'r');
%%
[X,Y] = meshgrid(-5:0.5:5,-5:0.5:5);
U = X./abs(X);
V = zeros(21,21);
q1 = quiver(X,Y,U,V,'r');
%%

[X,Y] = meshgrid(-5:0.5:5,-5:0.5:5);
U = X./sqrt(X.^2+Y.^2);
V =- Y./sqrt(X.^2+Y.^2);
q1 = quiver(X,Y,U,V, 'r');
%L=sqrt(U.^2+V.^2);
q = quiver(X,Y,U./L,V./L, 'r');

%%
xt = @(t) 3*exp(-2*t);
yt = @(t) 2*exp(-2*t);
fplot(xt,yt)

xt = @(t) -3*exp(-2*t);
yt = @(t) -2*exp(-2*t);
fplot(xt,yt)




































