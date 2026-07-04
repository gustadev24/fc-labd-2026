clear; clf; hold off;

m = 10000;
veces = 100;
ax = 0.5; bx = 1;
ay = 0.5*log(0.5); by = 0;

sa = 0;
saa = 0;
area_t = (by - ay) * (bx - ax);

function y = f1_eval(x)
y = log(x)./(x*4);
end

function y = f2_eval(x)
y = x.*log(x);
end

for k = 1:veces
  x_gen = ax + (bx - ax) * rand(1, m);
  y_gen = ay + (by - ay) * rand(1 ,m);

  puntos_validos = y_gen > f2_eval(x_gen) & y_gen < f1_eval(x_gen);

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

x_lims = [0.01, bx + 1];
x_func = x_lims(1):0.01:x_lims(2);
y_lims = [ay - 1, by + 1];
y_func1 = f1_eval(x_func);
y_func2 = f2_eval(x_func);
hold on;
plot(x_func, y_func1, "r");
plot(x_func, y_func2, "g");

plot(x_valido, y_valido, ".");
title("Áreas por el método MonteCarlo");
xlabel("x"); ylabel("y");
axis([x_lims y_lims]);
axis equal;
text(0.5, 3.5, num2str(prom));
text(1.5, 3.5, "+-");
text(2.0, 3.5, num2str(desv));
disp(["Área promedio: " num2str(prom)]);
disp(["Desviación estándar: " num2str(desv)]);

saveas(gcf, 'ej3.png');
