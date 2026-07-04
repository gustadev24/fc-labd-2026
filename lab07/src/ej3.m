clear, clf, hold off;
% Condiciones Iniciales
t=0; x=0; v=0.5; tfin = 1000;

n=0;
px=[]; py=[];

a=4;
% función de onda
function y = onda(x, t, v, no, lo, a)
  if (x<no*lo+lo-a)
    y=+(x-v*t);
  else
    y=-a;
  end
end

% Primera onda
for x=-a:.01:a
  n = n + 1;
  y=onda(x, t, v, 0, 2*a, a);
  px(n)=x;
  py(n)=y;
end
% longitud de onda
lo=2*a;
plot(px,py); grid on; axis square; xlabel('x'); ylabel('y'); hold on
% periodo
p=lo/v;
no=0;
for t=p:p:tfin
  n=0;
  px=[]; py=[];
  no=no+1;
  for x=no*lo-a:0.01:(no+1)*lo-a
    n = n + 1;
    y=onda(x, t, v, no, lo, a);
    px(n)=x;
    py(n)=y;
  end
  plot(px,py, 'b'); grid on; axis equal; xlabel('x'); ylabel('y'); hold on
  axis([(no-2)*(lo-.1),(no+1)*(lo-0.1),-4*a/3,4*a/3]);
  pause(0.05)
end

saveas(gcf, 'ej3.png');
