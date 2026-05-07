import matplotlib.pyplot as plt
import numpy as np

# Variables de simulación
n, h, m, tfin = 0, 0.01, 0.2, 20
# Constantes
K, C, F0, W = 0.1, 0, 0, 0


def axi(x, vx, t):
  return (-K * x - C * vx + F0 * np.cos(W * t)) / m


def main():
  fig, o_ax = plt.subplots(figsize=(10, 8))
  x, vx, n = 0.0, -2.0, 0
  pax, pvx, px = [], [], []
  t_array = np.arange(0, tfin, h)
  for t in t_array:
    n += 1
    ax = axi(x, vx, t)
    vx += ax * h
    x += vx * h
    pax.append(ax)
    pvx.append(vx)
    px.append(x)

  o_ax.plot(t_array, px, label="Posición")
  o_ax.plot(t_array, pvx, label="Velocidad")
  o_ax.plot(t_array, pax, label="Aceleración")
  o_ax.set_xlabel("Tiempo (s)")
  o_ax.set_title("Posición, Velocidad y Aceleración")
  o_ax.set_xlim(0, tfin)
  o_ax.legend()
  o_ax.grid()

  # Guardar y mostrar
  plt.savefig("src/ej1/d.png")
  plt.show()


if __name__ == "__main__":
  main()
