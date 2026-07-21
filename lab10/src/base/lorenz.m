clear, clf, hold off;
% Ecuaciones de Lorenz
n=0; h=0.01; tfin=70;
% Constantes del sistema
o=10; r=28; b=8/3;
% Condiciones Iniciales
t=0; x=20; y=10; z=5;

% Vector de tiempo y vectores de estado
pt(1)=t; px(1)=x; py(1)=y; pz(1)=z;

for t=0:h:tfin
  n=n+1;
  x = x + h*o*(y-x);
  y = y + h*(x*(r-z)-y);
  z = z + h*(x*y-b*z);
  pt(n+1)=t;
  px(n+1)=x;
  py(n+1)=y;
  pz(n+1)=z;
end
subplot(2,2,1), plot(px,py, "Color", "r"); grid on; axis equal;
xlabel('Velocidad del fluido (X)')
ylabel('Variación de Temperatura Vertical (Y)');
subplot(2,2,2), plot(px,pz, "Color", "c"); grid on; axis equal;
xlabel('Velocidad del fluido (X)')
ylabel('Gradiente de Variación de Temperatura Vertical (Z)');
subplot(2,2,3), plot(py,pz, "Color", "g"); grid on; axis equal;
xlabel('Variación de Temperatura Vertical (Y)')
ylabel('Gradiente de Variación de Temperatura Vertical (Z)');
subplot(2,2,4), plot(pt,px); grid on; axis equal;
xlabel('Tiempo');
ylabel('Velocidad del fluido (X)')
