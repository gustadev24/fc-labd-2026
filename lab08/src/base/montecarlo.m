clear; clf; hold off;

m = 10000;
veces = 50;
ax = -2; bx = 2;
ay = -3; by = 3;

sa = 0;
saa = 0;
area_t = (by - ay) * (bx - ax);

for k = 1:veces
  n = 0;
  px = [];
  py = [];

  for i = 1:m
    x = ax + (bx - ax) * rand();
    y = ay + (by - ay) * rand();

    if (x^2 / 4 + y^2 / 9) < 1
      n = n + 1;
      px(n) = x;
      py(n) = y;
    end
  end

  area = n * area_t / m;
  sa = sa + area;
  saa = saa + area^2;
end

prom = sa / veces;
desv = sqrt(veces * saa - sa^2) / veces;

plot(px, py, ".");
title("Areas por el metodo MonteCarlo");
xlabel("x"); ylabel("y");
axis([-3, 3, -4, 4]);

text(0.5, 3.5, num2str(prom));
text(1.5, 3.5, "+-");
text(2.0, 3.5, num2str(desv));
