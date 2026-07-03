import matplotlib.pyplot as plt
import numpy as np


def main():
  xa = np.arange(-1, 2.0, 0.051)
  ya = np.arange(-1, 2.0, 0.051)
  k = 1
  espacios = np.linspace(0, 1, 16)
  lados = [(0, 0), (1, 1)]
  entradas = []
  for lado in lados:
    for t in espacios:
      entradas.append((-1, lado[0], t))
      entradas.append((-1, t, lado[1]))
    for t in espacios:
      entradas.append((-1, lado[1], t))
      entradas.append((-1, t, lado[0]))

  x, y = np.meshgrid(xa, ya)
  fig, ax = plt.subplots(1, 2)

  Ex = np.zeros_like(x)
  Ey = np.zeros_like(y)
  z = np.zeros_like(x)

  for q, posx, posy in entradas:
    plt.scatter(posx, posy, color="red", s=100)

    Ex += k * q * (x - posx) / ((x - posx) ** 2 + (y - posy) ** 2) ** 1.5
    Ey += k * q * (y - posy) / ((x - posx) ** 2 + (y - posy) ** 2) ** 1.5
    z += k * q / np.sqrt((x - posx) ** 2 + (y - posy) ** 2)

  zmax = np.max(z)
  zmin = np.min(z)
  dz = (zmax - zmin) / 200
  nivel = np.arange(zmin, zmax + dz, dz)
  ax[0].contour(x, y, z, levels=nivel)
  ax[1].streamplot(x, y, Ex, Ey, density=2)
  plt.axis("square")
  plt.savefig("src/ej3/d.png")
  plt.show()


if __name__ == "__main__":
  main()
