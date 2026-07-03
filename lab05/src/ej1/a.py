import matplotlib.pyplot as plt
import numpy as np


def main():
  xa = np.arange(-1, 2.0, 0.01)
  ya = np.arange(-1, 2.0, 0.01)
  k = 1
  entradas = np.array([(-1, 0, 0), (-1, 0, 1), (-1, 1, 0), (-1, 1, 1)])

  x, y = np.meshgrid(xa, ya)
  plt.figure()

  Ex = np.zeros_like(x)
  Ey = np.zeros_like(y)
  for q, posx, posy in entradas:
    plt.scatter(posx, posy, color="red", s=100)

    Ex += k * q * (x - posx) / ((x - posx) ** 2 + (y - posy) ** 2) ** 1.5
    Ey += k * q * (y - posy) / ((x - posx) ** 2 + (y - posy) ** 2) ** 1.5

  plt.streamplot(x, y, Ex, Ey, density=2)
  plt.axis("square")
  plt.savefig("src/ej1/a.png")
  plt.show()


if __name__ == "__main__":
  main()
