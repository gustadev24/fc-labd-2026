clear; clf; hold off;

m = 10000;
veces = 100;

ax = -1; bx = 0;
ay = 0;  by = 1;

sa = 0;
saa = 0;
area_t = (by - ay) * (bx - ax);

function y = f1_eval(x)
y = sqrt(1 - x.^2);
end

function y = f2_eval(x)
y = x.^3;
end

for k = 1:veces
  x_gen = ax + (bx - ax) * rand(1, m);
  y_gen = ay + (by - ay) * rand(1, m);


  limite_inferior = max(0, f2_eval(x_gen));

  puntos_validos = (y_gen < f1_eval(x_gen)) & (y_gen > limite_inferior);

  n = sum(puntos_validos);
  area = n * area_t / m;
  sa = sa + area;
  saa = saa + area^2;
end

prom = sa / veces;
desv = sqrt(veces * saa - sa^2) / veces;

x_valido = x_gen(puntos_validos);
y_valido = y_gen(puntos_validos);

x_lims = [-1.5, 0.5];
x_func = linspace(x_lims(1), x_lims(2), 200);
y_lims = [-0.5, 1.5];
y_func1 = f1_eval(x_func);
y_func2 = f2_eval(x_func);

hold on;
plot(x_func, y_func1, "r");
plot(x_func, y_func2, "g");
plot([x_lims(1), 0], [0, 0], "k--");

plot(x_valido, y_valido, ".");
title("Áreas por el método MonteCarlo");
xlabel("x"); ylabel("y");
axis([x_lims y_lims]);
axis equal;

text(-1.4, 1.3, num2str(prom));
text(-0.4, 1.3, "+-");
text(-0.3, 1.3, num2str(desv));

disp(["Área promedio: " num2str(prom)]);
disp(["Desviación estándar: " num2str(desv)]);


saveas(gcf, 'ej4.png');
