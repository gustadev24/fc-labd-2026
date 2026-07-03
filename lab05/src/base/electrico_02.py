import matplotlib.pyplot as plt
import numpy as np


def main():
  xa = np.arange(-3, 3.01, 0.5)
  ya = np.arange(-3, 3.01, 0.5)
  k = 1
  q1 = -1
  q2 = -1
  x1 = 1
  x2 = -1
  y1 = 1
  y2 = -1

  x, y = np.meshgrid(xa, ya)

  Ex = (
    k * q1 * (x - x1) / ((x - x1) ** 2 + (y - y1) ** 2) ** 1.5
    + k * q2 * (x - x2) / ((x - x2) ** 2 + (y - y2) ** 2) ** 1.5
  )
  Ey = (
    k * q1 * (y - y1) / ((x - x1) ** 2 + (y - y1) ** 2) ** 1.5
    + k * q2 * (y - y2) / ((x - x2) ** 2 + (y - y2) ** 2) ** 1.5
  )

  plt.figure()
  plt.quiver(x, y, Ex, Ey, scale=30)
  plt.axis("square")
  plt.show()


if __name__ == "__main__":
  main()
