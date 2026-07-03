import matplotlib.pyplot as plt
import numpy as np


def main():
  xa = np.arange(-1, 2.0, 0.051)
  ya = np.arange(-1, 2.0, 0.051)

  k = 1
  entradas = np.array([(-1, 0, 0), (-1, 0, 1), (-1, 1, 0), (-1, 1, 1)])

  x, y = np.meshgrid(xa, ya)
  plt.figure()

  z = np.zeros_like(x)
  for q, posx, posy in entradas:
    z += k * q / np.sqrt((x - posx) ** 2 + (y - posy) ** 2)

  zmax = np.max(z)
  zmin = np.min(z)
  dz = (zmax - zmin) / 80
  nivel = np.arange(zmin, zmax + dz, dz)
  plt.contour(x, y, z, levels=nivel)
  plt.savefig("src/ej2/b.png")
  plt.show()


if __name__ == "__main__":
  main()
