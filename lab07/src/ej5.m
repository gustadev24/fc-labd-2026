clear, clf, hold off;
% Condiciones Iniciales
t=0; x=0; v=0.5; tfin = 1000; xi=0;
% Inicio de la Simulacion onda inicial
n=0; xf=10; m=1;
px=[]; py=[]; pz=[];
Eyo = 1; Ezo = 1.5; desf=pi/4; k=1;
for x=0:.1:xf
  n = n + 1;
  Ey = Eyo*cos(k*x); Ez = Ezo*cos(k*x+desf);
  px(n)=x;
  py(n)=Ey;
  pz(n)=Ez;
  plot3(px,py,pz); xlabel('x'); ylabel('y'); zlabel('z'); hold on;
end

saveas(gcf, 'ej5.png');
