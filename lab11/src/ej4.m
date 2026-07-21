clear; clf; hold off;

% Constantes
n = 0; m = 400;
k = 0.1; c = 0.5; w = sqrt(k/c);

% Condiciones iniciales
t = 0; x = 0.2; v = 0; tfin = 10000;

% Simulación
h = 2*pi / (w*m);
pt(1) = 0; px(1) = x; pv(1) = v; pa(1) = 0;

function a = aceleracion(k, x, c)
a = -k*x/c;
end

while t < tfin
  n = n+1;
  for i = 1:m
    a = aceleracion(k, x, c);
    k1 = h*a;
    a = aceleracion(k, x + 0.5*h*v, c);
    k2 = h*a;
    a = aceleracion(k, x + 0.5*h*v + 0.25*h*k1, c);
    k3 = h*a;
    a = aceleracion(k, x + h*v + 0.5*h*k2, c);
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
xlim([-1 1]); ylim([-1 1]);
text(x + 0.02, v, num2str(x));


saveas(gcf, 'ej4.png');
