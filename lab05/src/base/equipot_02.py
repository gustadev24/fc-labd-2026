import matplotlib.pyplot as plt
import numpy as np


def main():
  xa = np.arange(-3, 3.01, 0.051)
  ya = np.arange(-3, 3.01, 0.051)
  k = 1.0
  q1 = 1
  q2 = -1
  x1 = 1
  x2 = -1
  y1 = 1
  y2 = -1

  x, y = np.meshgrid(xa, ya)

  z = k * q1 / np.sqrt((x - x1) ** 2 + (y - y1) ** 2) + k * q2 / np.sqrt(
    (x - x2) ** 2 + (y - y2) ** 2
  )

  zmax = np.max(z)
  zmin = np.min(z)
  dz = (zmax - zmin) / 50
  nivel = np.arange(zmin, zmax + dz, dz)

  plt.figure()
  plt.contour(x, y, z, levels=nivel)
  plt.show()


if __name__ == "__main__":
  main()
