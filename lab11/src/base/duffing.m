clear; clf; hold off;

function a = aceleracion(t, x, v)
  b = 1; d = 1; c = 0.24; f = 0.68; w = 1.7;
  a = b*x - d*x^3 - c*v + f*cos(w*t);
end

n = 400;
tfin = 150;

pt(1)=t; pv(1)=v; px(1)=x; h=2*pi/(w*n);

x = 0.1;
v = 0.1;
t = 0;
idx = 1;

while t < tfin
  for i = 1:m
    a = aceleracion(t, x, v);

    pt(idx) = t;
    px(idx) = x;
    pv(idx) = v;
    pa(idx) = a;
    i = i + 1;

    x = x + h * v;
    v = v + h * a;
    t = t + h;
  end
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
plot3(px, pv, T, 'k', 'LineWidth', 1.5); grid on;
xlabel('x'); ylabel('v'); zlabel('t'); title('x-v-t');
