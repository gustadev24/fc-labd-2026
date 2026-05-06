# Ejercicio 2: Cuando la trayectoria llegue a r = sqrt(x^2 + y^2) <= 3 que no grafique pero debe continuar la simulación

import matplotlib.pyplot as plt
import numpy as np


def circle(radius, step):
  theta = np.arange(0, 2 * np.pi, step)
  x = radius * np.cos(theta)
  y = radius * np.sin(theta)
  return x, y


def ax(x, y):
  return -x / (x**2 + y**2) ** (3 / 2)


def ay(x, y):
  return -y / (x**2 + y**2) ** (3 / 2)


def main():
  fig, o_ax = plt.subplots(figsize=(6, 6))  # Tamaño de figura cuadrado

  # Dibujar círculo
  r = 3
  cx, cy = circle(r, 0.01)

  o_ax.plot(cx, cy)

  # Variables de simulación
  n, h, k, tfin = 0, 0.01, 0.05, 30

  for vx in np.arange(0.01, 3, k):
    vy, y, x, n = 0.0, 4.0, 0.0, 0.0
    px = [x]
    py = [y]
    for _ in np.arange(0, tfin, h):
      n += 1
      vx += ax(x, y) * h
      vy += ay(x, y) * h
      x += vx * h
      y += vy * h
      if np.sqrt(x**2 + y**2) <= 3:
        px.append(np.nan)
        py.append(np.nan)
      else:
        px.append(x)
        py.append(y)

    o_ax.plot(px, py)

    # Configuración del gráfico
    o_ax.set_xlim(-6, 6)
    o_ax.set_ylim(-6, 6)
    o_ax.set_aspect("equal", adjustable="box")
    o_ax.set_title("Circunferencia de r = 3 en la simulación")
    o_ax.grid(True)

  # Guardar y mostrar
  plt.savefig("src/ej2.png")
  plt.show()


if __name__ == "__main__":
  main()
