import matplotlib.pyplot as plt
import numpy as np

# Espacio
xa = np.linspace(-0.7, 0.7, 300)
ya = np.linspace(-0.7, 0.7, 300)
x, y = np.meshgrid(xa, ya)

# Hexágono
R = 0.4
theta = np.linspace(0, 2 * np.pi, 7)[:-1]

x_w = R * np.cos(theta)
y_w = R * np.sin(theta)

Q = np.array([1, -1, 1, -1, 1, -1])
Bx = np.zeros_like(x)
By = np.zeros_like(y)

for xw, yw, curr in zip(x_w, y_w, Q):
  d_i = (x - xw) ** 2 + (y - yw) ** 2
  d_i = np.where(d_i < 1e-4, 1e-4, d_i)
  Bx += -curr * (y - yw) / d_i
  By += curr * (x - xw) / d_i

plt.figure(figsize=(9, 9))

plt.streamplot(x, y, Bx, By, color="royalblue", density=2, linewidth=1)

plt.axis("square")
plt.title(
  "Hexágono de Alambres Conductores",
)
plt.xlabel("x", fontsize=12)
plt.ylabel("y", fontsize=12)
plt.xlim([-0.7, 0.7])
plt.ylim([-0.7, 0.7])
plt.legend(loc="upper right", framealpha=0.9)

plt.savefig("src/ej3/magnetico.png")
plt.show()
