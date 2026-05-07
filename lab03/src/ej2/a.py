import matplotlib.pyplot as plt
import numpy as np

# Variables de simulación
n, h, m, tfin = 0, 0.01, 0.2, 100
# Constantes
K, C, F0, W = 0.01, 0.06, 0, 0


def axi(x, vx, t):
  return (-K * x - C * vx + F0 * np.cos(W * t)) / m


def main():
  fig, o_ax = plt.subplots(2, 2, figsize=(10, 8))
  x, vx, n = 0.0, -2.0, 0
  pax, pvx, px = [], [], []
  t_array = np.arange(0, tfin, h)
  x_anterior = x
  for t in t_array:
    n += 1
    ax = axi(x, vx, t)
    vx += ax * h
    x += vx * h
    if x * x_anterior < 0:
      o_ax[0, 0].plot(t, x, "ro")
    x_anterior = x
    pax.append(ax)
    pvx.append(vx)
    px.append(x)

  o_ax[0, 0].plot(t_array, px)
  o_ax[0, 0].set_xlabel("Tiempo (s)")
  o_ax[0, 0].set_ylabel("Posición (m)")
  o_ax[0, 0].set_title("Posición vs Tiempo")
  o_ax[0, 0].grid(True)

  o_ax[0, 1].plot(t_array, pvx)
  o_ax[0, 1].set_xlabel("Tiempo (s)")
  o_ax[0, 1].set_ylabel("Velocidad (m/s)")
  o_ax[0, 1].set_title("Velocidad vs Tiempo")
  o_ax[0, 1].grid(True)

  o_ax[1, 0].plot(t_array, pax)
  o_ax[1, 0].set_xlabel("Tiempo (s)")
  o_ax[1, 0].set_ylabel("Aceleración (m/s²)")
  o_ax[1, 0].set_title("Aceleración vs Tiempo")
  o_ax[1, 0].grid(True)

  o_ax[1, 1].plot(px, pvx)
  o_ax[1, 1].set_xlabel("Posición (m)")
  o_ax[1, 1].set_ylabel("Velocidad (m/s)")
  o_ax[1, 1].set_title("Velocidad vs Posición")
  o_ax[1, 1].grid(True)

  # Guardar y mostrar
  plt.savefig("src/ej1/a.png")
  plt.show()


if __name__ == "__main__":
  main()
