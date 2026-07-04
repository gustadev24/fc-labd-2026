clear; clf; hold off;

m = 10000;
veces = 100;
ax = -1; bx = 1;
ay = -1; by = 1;
az = 0; bz = 4;

sa = 0;
saa = 0;
area_t = (by - ay) * (bx - ax) * (bz - az);

function z = func_1(x,y)
z = (x-1).^2 + y.^2;
end

function z = func_2(x,~)
z = 2 - 2*x;
end

for k = 1:veces
  x_gen = ax + (bx - ax) * rand(1, m);
  y_gen = ay + (by - ay) * rand(1 ,m);
  z_gen = az + (bz - az) * rand(1 ,m);

  puntos_validos = z_gen > func_1(x_gen, y_gen) & z_gen < func_2(x_gen, y_gen);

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
z_valido = z_gen(puntos_validos);

hold on;
plot3(x_valido, y_valido, z_valido, ".");

x_lims = [ax - 2, bx + 2];
x_space = x_lims(1):0.01:x_lims(2);
y_lims = [ay - 2, by + 2];
y_space = y_lims(1):0.01:y_lims(2);
z_lims = [az - 2, bz + 2];
z_func1 = func_1(x_space, y_space);
z_func2 = func_2(x_space, y_space);

[x1, y1] = meshgrid(linspace(x_lims(1), x_lims(2), 50), linspace(y_lims(1), y_lims(2), 50));
z1 = func_1(x1, y1);
surf(x1, y1, z1, 'FaceAlpha', 0.3, 'FaceColor', 'r', 'EdgeColor', 'none');

[x2, y2] = meshgrid(linspace(x_lims(1), x_lims(2), 50), linspace(y_lims(1), y_lims(2), 50));
z2 = func_2(x2, y2);
surf(x2, y2, z2, 'FaceAlpha', 0.3, 'FaceColor', 'b', 'EdgeColor', 'none');

title("Áreas por el método MonteCarlo");
xlabel("x"); ylabel("y"); zlabel("z");
axis([ax - 2, bx + 2, ay - 2, by + 2, az - 2, bz + 2]);
view(-30, 25);
axis equal;
text(0.5, 3.5, num2str(prom));
text(1.5, 3.5, "+-");
text(2.0, 3.5, num2str(desv));
disp(["Área promedio: " num2str(prom)]);
disp(["Desviación estándar: " num2str(desv)]);

saveas(gcf, 'ej5.png');
