import matplotlib.pyplot as plt
import numpy as np

mu0 = 4 * np.pi * 1e-7
I = 1.0
R = 0.05
N = 20
L = 0.2


def B_ring(x, R, I):
    return mu0 * I * R**2 / (2 * (x**2 + R**2) ** (1.5))


x = np.linspace(-0.3, 0.3, 500)
B_single = B_ring(x, R, I)

fig, axes = plt.subplots(1, 2, figsize=(14, 5))

axes[0].plot(x, B_single, "b-", linewidth=2)
axes[0].set_title("Campo Magnético - Anillo Circular")
axes[0].set_xlabel("x (m)")
axes[0].set_ylabel("B (T)")
axes[0].grid(True, alpha=0.3)
axes[0].axvline(x=0, color="gray", linestyle="--", alpha=0.5)

spacing = L / (N - 1)
x_solenoid = np.linspace(-0.3, 0.3, 500)
B_solenoid = np.zeros_like(x_solenoid)
centers = np.linspace(-L / 2, L / 2, N)

for xc in centers:
    B_solenoid += B_ring(x_solenoid - xc, R, I)

axes[1].plot(x_solenoid, B_solenoid, "r-", linewidth=2)
axes[1].set_title(f"Campo Magnético - Solenoide ({N} anillos)")
axes[1].set_xlabel("x (m)")
axes[1].set_ylabel("B (T)")
axes[1].grid(True, alpha=0.3)
axes[1].axvline(x=-L / 2, color="gray", linestyle="--", alpha=0.5, label="Extremos del solenoide")
axes[1].axvline(x=L / 2, color="gray", linestyle="--", alpha=0.5)
axes[1].legend()

plt.tight_layout()
plt.savefig("src/ej5/magnetico.png", dpi=150)
plt.show()
