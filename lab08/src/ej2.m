clear; clf; hold off;

m = 10000;
veces = 100;
ax = -1; bx = 1;
ay = 0; by = 2;
az = -3; bz = 0;

sa = 0;
saa = 0;
volumen_caja = (bx - ax) * (by - ay) * (bz - az);

function r = elipsoide(x,y,z)
r = x.^2 + y.^2/4 + z.^2/9;
end

for k = 1:veces

  x_gen = ax + (bx - ax) * rand(1, m);
  y_gen = ay + (by - ay) * rand(1 ,m);
  z_gen = az + (bz - az) * rand(1 ,m);

  puntos_validos = elipsoide(x_gen, y_gen, z_gen) < 1;

  n = sum(puntos_validos);
  volumen = n * volumen_caja / m;
  sa = sa + volumen;
  saa = saa + volumen^2;
end

prom = sa / veces;
desv = sqrt(veces * saa - sa^2) / veces;

x_valido = x_gen(puntos_validos);
y_valido = y_gen(puntos_validos);
z_valido = z_gen(puntos_validos);

hold on;
plot3(x_valido, y_valido, z_valido, ".", 'MarkerSize', 2);

theta = linspace(-pi, pi, 100);
phi = linspace(-pi/2, 0, 100);

[T, P] = meshgrid(theta, phi);

x_surf = 1 * cos(P) .* cos(T);
y_surf = 2 * cos(P) .* sin(T);
z_surf = 3 * sin(P);

invalid_mask = (y_surf < 0);
x_surf(invalid_mask) = NaN;
y_surf(invalid_mask) = NaN;
z_surf(invalid_mask) = NaN;

surf(x_surf, y_surf, z_surf, 'FaceAlpha', 0.4, 'FaceColor', 'r', 'EdgeColor', 'none');

title("Volumen del elipsoide (z < 0, y > 0) por método MonteCarlo");
xlabel("x"); ylabel("y"); zlabel("z");
axis([-1.2, 1.2, -0.3, 2.3, -3.2, 0.2]);
axis equal;
view(-30, 25);
text(-0.8, 0.2, -0.5, ["Volumen: " num2str(prom)], "FontSize", 10);
text(-0.8, 0.2, -1.0, ["Desv. Est.: " num2str(desv)], "FontSize", 10);
disp(["Volumen promedio: " num2str(prom)]);
disp(["Desviación estándar: " num2str(desv)]);
disp(["Volumen teórico (1/4 elipsoide): " num2str((4/3)*pi*1*2*3 / 4)]);

saveas(gcf, 'ej2.png');
