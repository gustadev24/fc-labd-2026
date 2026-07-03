import matplotlib.pyplot as plt
import numpy as np

q = -1
v = np.array([2, -5, 3])
B = np.array([0, 0, 10])
F = q * np.cross(v, B)

ax3d = plt.figure(figsize=(8, 8)).add_subplot(projection="3d")
ax3d.quiver(0, 0, 0, v[0], v[1], v[2], label="v")
ax3d.quiver(0, 0, 0, B[0], B[1], B[2], color="red", label="B")
ax3d.quiver(0, 0, 0, F[0], F[1], F[2], color="green", label="F")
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
