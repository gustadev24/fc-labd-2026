clear, clf, hold off;
% Condiciones Iniciales
t=0; x=0; v=0.5; tfin = 1000;

n=0;
px=[]; py=[];

a=5;
% función de onda
function y = onda(x, t, v, no, lo, a)
  if (x>=no*lo & x<=no*lo+lo/2)
    y=+(x-v*t);
  elseif (x>no*lo+lo/2 & x<no*lo+lo)
    y=+a;
  else
    y=0;
  end
end

% Primera onda
for x=0:.01:2*a
  n = n + 1;
  y=onda(x, t, v, 0, 2*a, a);
  px(n)=x;
  py(n)=y;
end
% longitud de onda
lo=x;
plot(px,py); grid on; xlabel('x'); ylabel('y'); axis square; hold on
% periodo
p=lo/v;
no=0;
for t=p:p:tfin
  n=0;
  px=[]; py=[];
  no=no+1;
  for x=no*lo:0.01:(no+1)*lo
    n = n + 1;
    y=onda(x, t, v, no, lo, a);
    px(n)=x;
    py(n)=y;
  end
  plot(px,py, 'b'); grid on; xlabel('x'); ylabel('y'); axis square; hold on
  axis ([(no-2)*(lo-.1),(no+1)*(lo-0.1),0,4*a/3]);
  pause(0.05)
end

saveas(gcf, 'ej2.png');
