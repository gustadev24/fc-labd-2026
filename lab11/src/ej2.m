clear; clf; hold off;

% Constantes
n = 0;
b = 1; d = 1; c = 0.24; f = 0.68; w = 1.7;

% Condiciones iniciales
x = 1; v = 1; tfin = 200;

% Simulación
% h = 2*pi / (w*n);
h = 0.01;
pt(1) = 0; px(1) = x; pv(1) = v; pa(1) = 0;

function a = aceleracion(t,x,v,c,b,d,f,w)
a = b*x - d*x^3 - c*v + f*cos(w*t);
end

for t = 0:h:tfin
  n = n+1;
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
  pt(n+1) = t;
  px(n+1) = x;
  pv(n+1) = v;
  pa(n+1) = a;
end

subplot(2, 2, 1);
plot(pt, px, 'b', 'LineWidth', 1.5); grid on;
xlabel('t'); ylabel('x'); title('x-t');

subplot(2, 2, 2);
plot(pt, pv, 'r', 'LineWidth', 1.5); grid on;
xlabel('t'); ylabel('v'); title('v-t');

subplot(2, 2, 3);
plot(pt, pa, 'g', 'LineWidth', 1.5); grid on;
xlabel('t'); ylabel('a'); title('a-t');

subplot(2, 2, 4);
plot3(px, pv, pt, 'b', 'LineWidth', 1.5); grid on;
xlabel('x'); ylabel('v'); zlabel('t'); title('x-v-t');

saveas(gcf, 'ej2.png');
