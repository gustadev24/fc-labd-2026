clear; clf; hold off;

% Constantes
n = 0; m = 20;
b = 1; d = 1; c = 0.24; f = 0.68; w = 1.7;

% Condiciones iniciales
t = 0; x = 1; v = 1; tfin = 100000;

% Simulación
h = 2*pi / (w*m);
pt(1) = 0; px(1) = x; pv(1) = v; pa(1) = 0;

function a = aceleracion(t,x,v,c,b,d,f,w)
a = b*x - d*x^3 - c*v + f*cos(w*t);
end

while t < tfin
  n = n+1;
  for i = 1:m
    a = aceleracion(t, x, v, c, b, d, f, w);
    k1 = h*a;
    a = aceleracion(t + 0.5*h, x + 0.5*h*v, v + 0.5*k1, c, b, d, f, w);
    k2 = h*a;
    a = aceleracion(t + 0.5*h, x + 0.5*h*(v+0.5*k1), v + 0.5*k2, c, b, d, f, w);
    k3 = h*a;
    a = aceleracion(t + h, x + h*v + h*k2*0.5, v + k3, c, b, d, f, w);
    k4 = h*a;
    x = x + h*v + h*(k1 + k2 + k3)/6;
    v = v + (k1 + 2*k2 + 2*k3 + k4)/6;
    t=t+h;
  end
  pt(n+1) = t;
  px(n+1) = x;
  pv(n+1) = v;
  pa(n+1) = a;
end

plot(px, pv, '.'); grid on;
xlabel('x'); ylabel('v'); title('x-v');


saveas(gcf, 'ej3.png');
