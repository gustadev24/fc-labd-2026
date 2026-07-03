import matplotlib.pyplot as plt
import numpy as np


def main():
  xa = np.arange(-1, 6.0, 0.003)
  ya = np.arange(-1, 1.0, 0.003)
  k = 1
  espacios = np.linspace(0, 5, 100)
  entradas = []
  for punto in espacios:
    entradas.append((-1, punto, 0))

  x, y = np.meshgrid(xa, ya)
  fig, ax = plt.subplots(1, 2)

  Ex = np.zeros_like(x)
  Ey = np.zeros_like(y)
  z = np.zeros_like(x)

  for q, posx, posy in entradas:
    plt.scatter(posx, posy, color="red", s=50)

    Ex += k * q * (x - posx) / ((x - posx) ** 2 + (y - posy) ** 2) ** 1.5
    Ey += k * q * (y - posy) / ((x - posx) ** 2 + (y - posy) ** 2) ** 1.5
    z += k * q / np.sqrt((x - posx) ** 2 + (y - posy) ** 2)

  zmax = np.max(z)
  zmin = np.min(z)
  dz = (zmax - zmin) / 200
  nivel = np.arange(zmin, zmax + dz, dz)
  ax[0].contour(x, y, z, levels=nivel)
  ax[1].streamplot(x, y, Ex, Ey, density=2)
  plt.savefig("src/ej4/a.png")
  plt.show()


if __name__ == "__main__":
  main()
