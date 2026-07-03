import matplotlib.pyplot as plt
import numpy as np

# Clear/Reset equivalent in Python is just starting a fresh script/figure
fig = plt.figure(figsize=(10, 8))
ax = fig.add_subplot(111, projection="3d")

# 1. Define 3D Grid for Mapping
# Note: np.arange's stop value is exclusive, so we add a tiny step to include the end value
range_x = np.arange(-3, 3.01, 0.3)
range_y = np.arange(-3, 3.01, 0.3)
range_z = np.arange(-4, 4.01, 0.3)

# MATLAB's meshgrid defaults to 'xy' indexing for 2D, but for 3D it matches 'ij'
# swap behavior. To perfectly mirror MATLAB's array layouts, we use indexing='ij'.
X, Y, Z = np.meshgrid(range_x, range_y, range_z, indexing="ij")

# Initialize 3D field components
Bx = np.zeros_like(X)
By = np.zeros_like(Y)
Bz = np.zeros_like(Z)

# 2. Solenoid Configuration
k_biot = 1.0  # Scaling constant
I = 1.0  # Current
R = 1.2  # Radius of the solenoid loops
solenoid_L = 4.0  # Total length along the Z-axis
num_loops = 12  # Number of circular turns
segments_per_loop = 40  # Discretization of each ring

# Center positions of each loop along the Z-axis
loop_z_centers = np.linspace(-solenoid_L / 2, solenoid_L / 2, num_loops)

for i in range(num_loops):
  z_center = loop_z_centers[i]

  # Generate points for the current ring
  theta = np.linspace(0, 2 * np.pi, segments_per_loop + 1)
  ring_x = R * np.cos(theta)
  ring_y = R * np.sin(theta)
  ring_z = z_center * np.ones_like(theta)

  # Plot the physical solenoid loops in 3D
  ax.plot(ring_x, ring_y, ring_z, "r-", linewidth=1.5)

  for j in range(segments_per_loop):
    # Segment starting point (A) and ending point (B)
    xa_seg, ya_seg, za_seg = ring_x[j], ring_y[j], ring_z[j]
    xb_seg, yb_seg, zb_seg = ring_x[j + 1], ring_y[j + 1], ring_z[j + 1]

    # Midpoint of the current segment (Source of the field)
    xs = (xa_seg + xb_seg) / 2
    ys = (ya_seg + yb_seg) / 2
    zs = (za_seg + zb_seg) / 2

    # Vector dl (length and direction of current segment)
    dlx = xb_seg - xa_seg
    dly = yb_seg - ya_seg
    dlz = zb_seg - za_seg

    # Displacement vectors from segment midpoint to all grid points
    rx = X - xs
    ry = Y - ys
    rz = Z - zs

    r_mag = np.sqrt(rx**2 + ry**2 + rz**2)

    # To avoid division by zero right on the wire segments:
    r_mag[r_mag == 0] = 1e-9
    r_cubed = r_mag**3

    # Cross product components: dl x r
    cross_x = dly * rz - dlz * ry
    cross_y = dlz * rx - dlx * rz
    cross_z = dlx * ry - dly * rx

    # Biot-Savart integration summation
    Bx += k_biot * I * cross_x / r_cubed
    By += k_biot * I * cross_y / r_cubed
    Bz += k_biot * I * cross_z / r_cubed

# 4. 3D Visualization
print("Rendering 3D Streamlines... ")

# Define a grid of starting points (seeds) inside the solenoid core
seed_x = np.linspace(-0.6, 0.6, 4)
seed_y = np.linspace(-0.6, 0.6, 4)
seed_z = np.array([-2.0, 0.0, 2.0])
sx, sy, sz = np.meshgrid(seed_x, seed_y, seed_z, indexing="ij")

start_points = np.vstack([sx.ravel(), sy.ravel(), sz.ravel()]).T

ax.quiver(X, Y, Z, Bx, By, Bz, normalize=True, color="RoyalBlue", alpha=0.5)
ax.grid(True)
ax.set_box_aspect([6, 6, 10])
ax.set_xlim([-3, 3])
ax.set_ylim([-3, 3])
ax.set_zlim([-5, 5])

ax.set_title("3D Magnetic Field of a Solenoid")
ax.set_xlabel("X Axis")
ax.set_ylabel("Y Axis")
ax.set_zlabel("Z Axis (Solenoid Axis)")

plt.show()
