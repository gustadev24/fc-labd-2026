clear; clf; hold off;

% Constantes
n = 0; m = 2000;
b = 1; d = 1; c = 0; f = 0; w = 1.27;

% Condiciones iniciales
t = 0; x = 1; v = 1; tfin = 1000;

% Simulación
h = 8.0729 / m;
pt(1) = 0; px(1) = x; pv(1) = v; pa(1) = 0;

function a = aceleracion(t,x,v,c,b,d,f,w)
a = b*x - d*x^3 - c*v + f*cos(w*t);
end

t_ant = -1;
t_mid = -1;
t_pos = -1;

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
    v_anterior = v;
    v = v + (k1 + 2*k2 + 2*k3 + k4)/6;
    t=t+h;
    if v_anterior * v < 0
      t_cruce = t - h * v / (v - v_anterior);
      if t_ant < 0
        t_ant = t_cruce;
      elseif t_mid < 0
        t_mid = t_cruce;
      elseif t_pos < 0
        t_pos = t_cruce;
      end
    end
  end
  pt(n+1) = t;
  px(n+1) = x;
  pv(n+1) = v;
  pa(n+1) = a;

end

plot(px, pv, '.'); grid on;
xlabel('x'); ylabel('v'); title('x-v');
xlim([0 2]); ylim([0 2]);
text(x + 0.02, v, num2str(x));
text(x + 0.02, v - 0.1, ['Periodo: ' num2str(t_pos - t_ant)]);

saveas(gcf, 'ej5.png');
