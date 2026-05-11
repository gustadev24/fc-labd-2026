import matplotlib.pyplot as plt
import numpy as np

# Variables de simulación
n, h, m, tfin = 0, 0.01, 0.2, 40
# Constantes
K, C, F0, W = 0.1, 0.05, 0.01, 0.8


def axi(x, vx, t):
  return (-K * x - C * vx + F0 * np.cos(W * t)) / m


def main():
  fig = plt.figure(figsize=(10, 7))
  ax3d = fig.add_subplot(111, projection="3d")

  x, vx, n = 0.0, -2.0, 0
  px, pvx = [], []
  t_array = np.arange(0, tfin, h)
  for t in t_array:
    n += 1
    ax = axi(x, vx, t)
    vx += ax * h
    x += vx * h

    px.append(x)
    pvx.append(vx)

  ax3d.plot(pvx, px, t_array)
  ax3d.set_xlabel("Velocidad (vx)")
  ax3d.set_ylabel("Posición (x)")
  ax3d.set_zlabel("Tiempo (t)")
  ax3d.set_title("Posición y velocidad en función del tiempo")
  ax3d.grid(True)

  # Guardar y mostrar
  plt.savefig("src/ej3/c.png")
  plt.show()


if __name__ == "__main__":
  main()
