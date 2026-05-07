import matplotlib.pyplot as plt
import numpy as np

# Variables de simulación
n, h, m, tfin = 0, 0.001, 0.2, 20
# Constantes
K, C, F0, W = 0.1, 0, 0, 0


def axi(x, vx, t):
  return (-K * x - C * vx + F0 * np.cos(W * t)) / m


def EK(vx):
  return 0.5 * m * vx**2


def EU(x):
  return 0.5 * K * x**2


def ET(ek, eu):
  return ek + eu


def main():
  fig, o_ax = plt.subplots(figsize=(10, 8))
  x, vx, n = 0.0, -2.0, 0
  pek, peu, pet, px = [], [], [], []
  t_array = np.arange(0, tfin, h)
  for t in t_array:
    n += 1
    ax = axi(x, vx, t)
    vx += ax * h
    x += vx * h

    ek = EK(vx)
    eu = EU(x)
    px.append(x)
    pek.append(ek)
    peu.append(eu)
    pet.append(ET(ek, eu))

  o_ax.plot(px, pek)
  o_ax.plot(px, peu)
  o_ax.plot(px, pet)
  o_ax.set_title("Energía Cinética, Energía Potencial y Energía Total vs Posición")
  o_ax.grid(True)

  # Guardar y mostrar
  plt.savefig("src/ej1/b.png")
  plt.show()


if __name__ == "__main__":
  main()
