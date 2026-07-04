import matplotlib.pyplot as plt
import numpy as np

boolMap = {
  ((1, 0, 0), (1, 0, 0)): (0, 0, 0),
  ((1, 0, 0), (0, 1, 0)): (0, 0, 1),
  ((1, 0, 0), (0, 0, 1)): (0, -1, 0),
  ((0, 1, 0), (1, 0, 0)): (0, 0, -1),
  ((0, 1, 0), (0, 1, 0)): (0, 0, 0),
  ((0, 1, 0), (0, 0, 1)): (1, 0, 0),
  ((0, 0, 1), (1, 0, 0)): (0, 1, 0),
  ((0, 0, 1), (0, 1, 0)): (-1, 0, 0),
  ((0, 0, 1), (0, 0, 1)): (0, 0, 0),
}


def crossPropio(a, b):
  fuerza = [0, 0, 0]
  for h in a:
    for j in b:
      if h != 0 and j != 0:
        aMap = tuple([1 if x == h else 0 for x in a])
        aValue = h
        bMap = tuple([1 if x == j else 0 for x in b])
        bValue = j
        resp = boolMap.get((aMap, bMap), (0, 0, 0))
        for i in range(3):
          fuerza[i] += resp[i] * aValue * bValue
  return np.array(fuerza)


q = -1
v = np.array([2, -5, 3])
B = np.array([0, 0, 10])
F = q * crossPropio(v, B)

ax3d = plt.figure(figsize=(8, 8)).add_subplot(projection="3d")
ax3d.quiver(0, 0, 0, v[0], v[1], v[2], label="v", color="blue")
ax3d.quiver(0, 0, 0, B[0], B[1], B[2], label="B", color="red")
ax3d.quiver(0, 0, 0, F[0], F[1], F[2], label="F", color="green")
ax3d.set_xlim([-15, 50])
ax3d.set_ylim([-15, 20])
ax3d.set_zlim([-15, 15])
ax3d.set_xlabel("X")
ax3d.set_ylabel("Y")
ax3d.set_zlabel("Z")
ax3d.legend()

plt.title("Fuerza Magnética: q=-1, v=2i-5j+3k, B=10k")
plt.tight_layout()
plt.savefig("src/ej2/main.png", dpi=150)
plt.show()
