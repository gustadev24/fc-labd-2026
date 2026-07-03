import matplotlib.pyplot as plt
import numpy as np

xa = np.linspace(-0.7, 0.7, 300)
ya = np.linspace(-0.7, 0.7, 300)
x, y = np.meshgrid(xa, ya)

c = 100
x_w = np.linspace(-0.3, 0.3, c)
y_w = np.zeros(c)

Q = -np.ones(c)

Bx = np.zeros_like(x)
By = np.zeros_like(y)

for xw, yw, curr in zip(x_w, y_w, Q):
  d_i = (x - xw) ** 2 + (y - yw) ** 2
  d_i = np.where(d_i < 1e-4, 1e-4, d_i)
  Bx += -curr * (y - yw) / d_i
  By += curr * (x - xw) / d_i

plt.figure(figsize=(9, 9))

plt.streamplot(x, y, Bx, By, color="royalblue", density=2, linewidth=1)

plt.scatter(
  x_w,
  y_w,
  color="red",
  s=5,
  zorder=5,
)

plt.axis("square")
plt.title(
  "Campo Magnético de una Lámina de Corriente",
)
plt.xlabel("x", fontsize=12)
plt.ylabel("y", fontsize=12)
plt.xlim([-0.7, 0.7])
plt.ylim([-0.7, 0.7])
plt.legend(loc="upper right", framealpha=0.9)

plt.savefig("src/ej4/magnetico.png")
plt.show()
