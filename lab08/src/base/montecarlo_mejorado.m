clear; clf; hold off;

m = 10000;
veces = 100;
x_lim = [-2 2]
y_lim = [0 3]
% ax = -2; bx = 2;
% ay = 0; by = 3;

sa = 0;
saa = 0;
area_t = (by - ay) * (bx - ax);

function y = f_eval(x)
  y = 3 * sqrt(1 - (x.^2 / 4));
end

for k = 1:veces
  n = 0;

  x_gen = ax + (bx - ax) * rand(1, m);
  y_gen = ay + (by - ay) * rand(1 ,m);

  puntos_validos = y_gen < f_eval(x_gen);

  n = sum(puntos_validos);
  area = n * area_t / m;
  sa = sa + area;
  saa = saa + area^2;

  % scatter(x_valido, y_valido, ".");
end

prom = sa / veces;
desv = sqrt(veces * saa - sa^2) / veces;

x_valido = x_gen(puntos_validos);
y_valido = y_gen(puntos_validos);

plot(x_valido, y_valido, ".");
title("Áreas por el método MonteCarlo");
xlabel("x"); ylabel("y");
axis([ax, bx, ay, by]);
axis equal;
text(0.5, 3.5, num2str(prom));
text(1.5, 3.5, "+-");
text(2.0, 3.5, num2str(desv));
