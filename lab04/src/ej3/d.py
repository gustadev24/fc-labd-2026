import matplotlib.pyplot as plt
import numpy as np

# Variables de simulación
n, h, m, tfin = 0, 0.01, 0.2, 40
# Constantes
K, C, F0, W = 0.1, 0.05, 0.01, 0.8


def axi(x, vx, t):
  return (-K * x - C * vx + F0 * np.cos(W * t)) / m


def main():
  fig, o_ax = plt.subplots(figsize=(10, 8))
  x, vx, n = 0.0, -2.0, 0
  px = []
  t_array = np.arange(0, tfin, h)
  for t in t_array:
    n += 1
    ax = axi(x, vx, t)
    vx += ax * h
    x += vx * h
    px.append(x)

  o_ax.plot(t_array, px, label="Con F0")
  global F0
  F0 = 0
  x, vx, n = 0.0, -2.0, 0
  px2 = []
  t_array = np.arange(0, tfin, h)
  point_marked = False
  for t in t_array:
    ax = axi(x, vx, t)
    vx += ax * h
    x += vx * h

    px2.append(x)

    if not point_marked and abs(px[n] - px2[n]) > 0.01:
      o_ax.plot(t, px[n], "ro", label=f"Divergencia en t={t:.2f}s, x={px[n]:.2f}")
      point_marked = True

    n += 1

  o_ax.plot(t_array, px2, label="Sin F0")

  o_ax.set_xlabel("Tiempo (s)")
  o_ax.set_title("Posición, Velocidad y Aceleración")
  o_ax.set_xlim(0, tfin)
  o_ax.legend()
  o_ax.grid()

  # Guardar y mostrar
  plt.savefig("src/ej3/d.png")
  plt.show()


if __name__ == "__main__":
  main()
