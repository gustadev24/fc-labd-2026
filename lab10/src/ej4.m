clear, clf, hold on;
% Ecuaciones de Lorenz
n=0; h1=0.0005; h2=0.1; tfin=40;
% Constantes del sistema
o=10; r=28; b=8/3;
% Condiciones Iniciales
x=5; y=1; z=1;
t=0;
x1=x; y1=y; z1=z;
x2=x; y2=y; z2=z;

% Vector de tiempo y vectores de estado
pt1(1)=t; px1(1)=x1; py1(1)=y1; pz1(1)=z1;
pt2(1)=t; px2(1)=x2; py2(1)=y2; pz2(1)=z2;

function x=fx(x,y,z)
o=10;
x = o*(y-x);
end

function y=fy(x,y,z)
r=28;
y = x*(r-z)-y;
end

function z=fz(x,y,z)
b=8/3;
z = x*y-b*z;
end

for t=0:h1:tfin
  n=n+1;
  x1 = x1 + h1*fx(x1,y1,z1);
  y1 = y1 + h1*fy(x1,y1,z1);
  z1 = z1 + h1*fz(x1,y1,z1);

  pt1(n+1)=t;
  px1(n+1)=x1;
  py1(n+1)=y1;
  pz1(n+1)=z1;
end
n=0;
for t=0:h2:tfin
  n=n+1;
  k1x = fx(x2,y2,z2);
  k1y = fy(x2,y2,z2);
  k1z = fz(x2,y2,z2);

  k2x = fx(x2 + h2/2*k1x, y2 + h2/2*k1y, z2 + h2/2*k1z);
  k2y = fy(x2 + h2/2*k1x, y2 + h2/2*k1y, z2 + h2/2*k1z);
  k2z = fz(x2 + h2/2*k1x, y2 + h2/2*k1y, z2 + h2/2*k1z);

  k3x = fx(x2 + h2/2*k2x, y2 + h2/2*k2y, z2 + h2/2*k2z);
  k3y = fy(x2 + h2/2*k2x, y2 + h2/2*k2y, z2 + h2/2*k2z);
  k3z = fz(x2 + h2/2*k2x, y2 + h2/2*k2y, z2 + h2/2*k2z);

  k4x = fx(x2 + h2*k3x, y2 + h2*k3y, z2 + h2*k3z);
  k4y = fy(x2 + h2*k3x, y2 + h2*k3y, z2 + h2*k3z);
  k4z = fz(x2 + h2*k3x, y2 + h2*k3y, z2 + h2*k3z);

  x2 = x2 + h2/6*(k1x + 2*k2x + 2*k3x + k4x);
  y2 = y2 + h2/6*(k1y + 2*k2y + 2*k3y + k4y);
  z2 = z2 + h2/6*(k1z + 2*k2z + 2*k3z + k4z);

  pt2(n+1)=t;
  px2(n+1)=x2;
  py2(n+1)=y2;
  pz2(n+1)=z2;
end

subplot(3,1,1); hold on; plot(pt1,px1, "Color", "b"); plot(pt2,px2, "Color", "r"); grid on;
xlabel('tiempo');
ylabel('vel. fluido');

subplot(3,1,2);hold on;plot(pt1,py1, "Color", "b"); plot(pt2,py2, "Color", "r"); grid on;
xlabel('tiempo');
ylabel('var. temperatura');

subplot(3,1,3);hold on;plot(pt1,pz1, "Color", "b"); plot(pt2,pz2, "Color", "r"); grid on;
xlabel('tiempo');
ylabel('grad. var. temperatura');

saveas(gcf, 'ej4_40.png');
