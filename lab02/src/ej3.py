# Ejercicio 3: Grafique en un misma ventana, dos parábolas, dos elipses y dos hipérbolas

import matplotlib.pyplot as plt
import numpy as np


def circle(radius, step):
  theta = np.arange(0, 2 * np.pi, step)
  x = radius * np.cos(theta)
  y = radius * np.sin(theta)
  return x, y


def ax(x, y):
  r_2 = x**2 + y**2
  if r_2 <= 9:  # Si el radio es menor o igual a 3, no hay aceleración
    return 0
  return -x / r_2 ** (3 / 2)


def ay(x, y):
  r_2 = x**2 + y**2
  if r_2 <= 9:  # Si el radio es menor o igual a 3, no hay aceleración
    return 0
  return -y / r_2 ** (3 / 2)


def main():
  fig, o_ax = plt.subplots(figsize=(6, 6))  # Tamaño de figura cuadrado

  # Dibujar círculo
  r = 3
  cx, cy = circle(r, 0.01)

  o_ax.plot(cx, cy)

  # Variables de simulación
  n, h, k, tfin = 0, 0.01, 0.15, 80

  for vx in [0.01, 0.02, 0.5, 0.55, 0.8, 0.9]:
    vy, y, x, n = 0, 4.0, 0.0, 0.0
    px = [x]
    py = [y]
    for _ in np.arange(0, tfin, h):
      n += 1
      vx += ax(x, y) * h
      vy += ay(x, y) * h
      x += vx * h
      y += vy * h
      px.append(x)
      py.append(y)

    o_ax.plot(px, py)

    # Configuración del gráfico
    o_ax.set_xlim(-10, 10)
    o_ax.set_ylim(-10, 10)
    o_ax.set_aspect("equal", adjustable="box")
    o_ax.set_title("Circunferencia de r = 3 en la simulación")
    o_ax.grid(True)

  # Guardar y mostrar
  plt.savefig("src/ej3.png")
  plt.show()


if __name__ == "__main__":
  main()
