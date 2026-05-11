import matplotlib.pyplot as plt
import numpy as np

# Variables de simulación
n, h, m, tfin = 0, 0.01, 0.2, 100
# Constantes
K, C, F0, W = 0.01, 0.06, 0, 0


def axi(x, vx, t):
  return (-K * x - C * vx + F0 * np.cos(W * t)) / m


def main():
  fig = plt.figure(figsize=(10, 7))
  ax3d = fig.add_subplot(111, projection="3d")

  x, vx, n = 0.0, -2.0, 0
  px, pvx = [], []
  t_array = np.arange(0, tfin, h)
  x_anterior = x
  for t in t_array:
    n += 1
    ax = axi(x, vx, t)
    vx += ax * h
    x += vx * h

    if x * x_anterior < 0:
      ax3d.scatter(vx, x, t, color="red", marker="o")

    x_anterior = x
    px.append(x)
    pvx.append(vx)

  ax3d.plot(pvx, px, t_array)
  ax3d.set_xlabel("Velocidad (vx)")
  ax3d.set_ylabel("Posición (x)")
  ax3d.set_zlabel("Tiempo (t)")
  ax3d.set_title("Posición y velocidad en función del tiempo")
  ax3d.grid(True)

  # Guardar y mostrar
  plt.savefig("src/ej2/b.png")
  plt.show()


if __name__ == "__main__":
  main()
