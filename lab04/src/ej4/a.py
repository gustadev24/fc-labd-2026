import matplotlib.pyplot as plt
import numpy as np

# Variables de simulación
i, h, tfin = 0, 0.01, 10

# Constantes del sistema
m = np.array([1, 1])
l = [1, 1, 2, 3, 3, 4, 5]
n = [2, 3, 3, 4, 5, 5, 6]


def ai(k, pos):
  return -k * pos / m


def main():
  (fig, axes) = plt.subplots(2, 4, figsize=(15, 8))
  axes = axes.flatten()
  i = 0
  for l_i, n_i in zip(l, n):
    k = np.array([l_i**2 * m[0], n_i**2 * m[1]])
    pos = np.array([1.0, 1.0])
    vel = np.array([2.36, 0.0])
    t_array = np.arange(0, tfin, h)

    px, py = [], []
    for t in t_array:
      px.append(pos[0])
      py.append(pos[1])
      a = ai(k, pos)
      vel += a * h
      pos += vel * h

    a2d = axes[i]
    i += 1
    a2d.plot(px, py, label=f"l={l_i}, n={n_i}")

    a2d.set_title(f"l={l_i}, n={n_i}")
    a2d.grid(True)
    a2d.set_aspect("equal")
    a2d.set_ylim(-1.5, 1.5)
    a2d.set_xlim(-3, 3)

  for j in range(i, len(axes)):
    axes[j].axis("off")

  plt.tight_layout()
  # Guardar y mostrar
  plt.savefig("src/ej4/a.png")
  plt.show()


if __name__ == "__main__":
  main()
