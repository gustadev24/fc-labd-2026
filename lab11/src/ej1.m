clear; clf; hold off;

% Constantes
n = 0;
b = 1; d = 1;

% Condiciones iniciales
x = 1; v = 1; tfin = 100;

% Simulación
% h = 2*pi / (w*n);
h = 0.0001;
pt(1) = 0; px(1) = x; pv(1) = v; pa(1) = 0;

function a = aceleracion(x, v)
  b = 1; d = 1;
  a = b*x - d*x^3;
end

for t = 0:h:tfin
  n = n+1;
  a = aceleracion(x, v);
  x = x + h * v;
  v = v + h * a;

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
plot(px, pv, 'k', 'LineWidth', 1.5); grid on;
xlabel('x'); ylabel('v'); title('x-v');

saveas(gcf, 'ej1.png');
