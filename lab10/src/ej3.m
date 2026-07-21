clear, clf, hold on;
% Ecuaciones de Lorenz
n=0; h=0.01; tfin=100;
% Constantes del sistema
o=10; r=28; b=8/3;
% Condiciones Iniciales
t=0; x1=2; y1=1; z1=1;
x2=x1+0.0001; % Pequeña perturbación en la condición inicial
y2=y1; z2=z1;

% Vector de tiempo y vectores de estado
pt(1)=t; px1(1)=x1; py1(1)=y1; pz1(1)=z1;
px2(1)=x2; py2(1)=y2; pz2(1)=z2;

for t=0:h:tfin
  n=n+1;
  x1 = x1 + h*o*(y1-x1);
  x2 = x2 + h*o*(y2-x2);
  y1 = y1 + h*(x1*(r-z1)-y1);
  y2 = y2 + h*(x2*(r-z2)-y2);
  z1 = z1 + h*(x1*y1-b*z1);
  z2 = z2 + h*(x2*y2-b*z2);
  pt(n+1)=t;
  px1(n+1)=x1;
  py1(n+1)=y1;
  pz1(n+1)=z1;
  px2(n+1)=x2;
  py2(n+1)=y2;
  pz2(n+1)=z2;
end
subplot(3,1,1); hold on; plot(pt,px1, "Color", "b"); plot(pt,px2, "Color", "r"); grid on;
xlabel('tiempo');
ylabel('vel. fluido');

subplot(3,1,2);hold on;plot(pt,py1, "Color", "b"); plot(pt,py2, "Color", "r"); grid on;
xlabel('tiempo');
ylabel('var. temperatura');

subplot(3,1,3);hold on;plot(pt,pz1, "Color", "b"); plot(pt,pz2, "Color", "r"); grid on;
xlabel('tiempo');
ylabel('grad. var. temperatura');

saveas(gcf, 'ej3.png');
