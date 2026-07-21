clear, clf, hold off;
% Ecuaciones de Lorenz
n=0; h=0.01; tfin=100;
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

subplot(3,1,1); plot(pt,px, "Color", "b"); grid on;
xlabel('tiempo');
ylabel('vel. fluido')

subplot(3,1,2); plot(pt,py, "Color", "r"); grid on;
xlabel('tiempo');
ylabel('var. temperatura');

subplot(3,1,3); plot(pt,pz, "Color", "g"); grid on;
xlabel('tiempo');
ylabel('grad. var. temperatura');

saveas(gcf, 'ej2.png');
