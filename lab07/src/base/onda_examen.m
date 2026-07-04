clear, clf, hold off;
% Condiciones Iniciales
t=0; x=0; v=0.5; tfin = 1000; xi=0;
% Inicio de la Simulacion onda inicial
n=0; xf=5; m=1;
px=[]; py=[];
for x=0:.01:xf
  n = n + 1;
  if x - v*t <= 1
    y=(x-v*t) + 1;
  else
    y=-0.5*(x-v*t)+2.5;
  end
  px(n)=x;
  py(n)=y;
end
% longitud de onda
lo=x;
plot(px,py); grid on; xlabel('x'); ylabel('y'); hold on
% periodo
p=lo/v;
no=0;
for t=p:p:tfin
  n=0;
  px=[]; py=[];
  no=no+1;
  for x=no*lo:0.01:(no+1)*lo
    n = n + 1;
    if x - v*t <= 1
      y=+(x-v*t) + 1;
    else
      y=-0.5*(x-v*t)+2.5;
    end
    px(n)=x;
    py(n)=y;
  end
  plot(px,py, 'b'); grid on; xlabel('x'); ylabel('y'); hold on
  axis ([(no-2)*(lo-.1),(no+1)*(lo-0.1),-1,3]);
  pause(0.05)
end
