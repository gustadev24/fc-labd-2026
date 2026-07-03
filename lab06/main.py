import matplotlib.pyplot as plt
import numpy as np


def circle(radius, step):
  theta = np.arange(0, 2 * np.pi, step)
  x = radius * np.cos(theta)
  y = radius * np.sin(theta)
  return x, y


def main():
  # Tamaño de paso
  k = 0.01

  # Dibujar círculo
  r = 3
  x, y = circle(r, k)

  plt.plot(x, y)
  plt.title("Círculo de radio 3")
  plt.xlabel("x")
  plt.ylabel("y")
  plt.axis("equal")
  plt.grid()
  plt.show()


if __name__ == "__main__":
  main()
