import matplotlib.pyplot as plt
import numpy as np

# 1. Constants and Parameters
mu_0 = 4 * np.pi * 1e-7
q = 1e-6
v_z = 3e6  # Charge moving along Z-axis

fig = plt.figure(figsize=(10, 8))
ax = fig.add_subplot(111, projection="3d")

# 2. Generate Continuous Field Lines (Concentric Circles)
# We will draw loops at different radii and different heights along the Z axis
radii = [1.5, 3.0, 4.5]
z_positions = [-3, 0, 3]
theta = np.linspace(0, 2 * np.pi, 100)

for z_pos in z_positions:
  for r_val in radii:
    # Calculate the circular coordinates in space
    x_line = r_val * np.cos(theta)
    y_line = r_val * np.sin(theta)
    z_line = np.full_like(theta, z_pos)

    # Draw the continuous field line path
    ax.plot(x_line, y_line, z_line, color="teal", alpha=0.6, linewidth=2)

    # Add a few directional arrows along the path using your formulas
    # We sample 4 points along the circle to place directional arrows
    for sample_theta in [0, np.pi / 2, np.pi, 3 * np.pi / 2]:
      x_p = r_val * np.cos(sample_theta)
      y_p = r_val * np.sin(sample_theta)

      # Distance from origin
      dist = np.sqrt(x_p**2 + y_p**2 + z_pos**2)

      # Your exact components mapped to the Z-velocity trajectory
      bx = -(mu_0 * q * v_z * y_p) / (4 * np.pi * dist**3)
      by = (mu_0 * q * v_z * x_p) / (4 * np.pi * dist**3)

      # Normalize arrow size for clear visualization
      b_mag = np.sqrt(bx**2 + by**2)
      if b_mag > 0:
        ax.quiver(
          x_p,
          y_p,
          z_pos,
          bx / b_mag,
          by / b_mag,
          0,
          length=0.5,
          color="darkcyan",
          arrow_length_ratio=0.5,
        )

# 3. Plot the Velocity Vector and the Charge
# Velocity vector along Z-axis
ax.quiver(
  0,
  0,
  -5,
  0,
  0,
  10,
  color="darkorange",
  linewidth=3,
  arrow_length_ratio=0.1,
  label="Velocity Vector ($v_z$)",
)

# Moving charge at the origin
ax.scatter([0], [0], 0, color="red", s=150, label="Charge ($q$)", zorder=5)

# 4. Polish and Display
ax.set_title(
  "Continuous 3D Magnetic Field Lines of a Moving Charge", fontsize=13, pad=20
)
ax.set_xlabel("X Axis")
ax.set_ylabel("Y Axis")
ax.set_zlabel("Z Axis")
ax.legend(loc="upper left")

# Set limits so it scales properly
ax.set_xlim([-5, 5])
ax.set_ylim([-5, 5])
ax.set_zlim([-5, 5])

# View angle looking down the "cylinder" of field lines
ax.view_init(elev=30, azim=45)

plt.show()
