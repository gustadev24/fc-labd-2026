#import "@preview/cetz:0.5.1"

#set text(font: "New Computer Modern")
#set page(margin: 1in)
#show heading: set text(weight: "regular")

#align(center)[
  = Física Computacional
  #v(0.5cm)
  Primer examen - Grupo A - 2
  #v(0.5cm)
  *CUI:* 20230464 *Apellidos y nombres:* Sequeiros Condori Luis Gustavo
  #v(0.7cm)
]
+ Laboratorio 2: A partir de
  $
    arrow(a) = - arrow(r)/r^3
  $
  encuentre $a_y$ y sabiendo que la masa $M$ no está en el origen.

  *Resolución:* \
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      // Axes
      line((0, -0.5), (0, 4), mark: (end: ">"), name: "y_axis")
      content((0, 4.2), [$y$])
      line((-0.5, 0), (5, 0), mark: (end: ">"), name: "x_axis")
      content((5.2, 0), [$x$])

      // Projections for M(b,c) = (1.5, 1)
      line((1.5, 1), (1.5, 0), stroke: (dash: "dotted"))
      content((1.5, -0.3), [$b$])
      line((1.5, 1), (0, 1), stroke: (dash: "dotted"))
      content((-0.3, 1), [$c$])

      // Projections for P(x,y) = (4.5, 3)
      line((4.5, 3), (4.5, 0), stroke: (dash: "dotted"))
      content((4.5, -0.3), [$x$])
      line((4.5, 3), (0, 3), stroke: (dash: "dotted"))
      content((-0.3, 3), [$y$])

      // Mass M at (b,c) = (1.5, 1)
      circle((1.5, 1), radius: 0.05, fill: black, name: "M")
      content((1.1, 1.2), [$M$])

      // Point P at (x,y) = (4.5, 3)
      circle((4.5, 3), radius: 0.05, fill: black, name: "P")
      content((4.8, 3.2), [$(x,y)$])

      // Vector r
      line("M", "P", mark: (end: ">"), name: "r")
      content((2.8, 2.3), [$arrow(r)$])

      // Triangle
      line("M", (4.5, 1), stroke: (dash: "dashed"), name: "dx")

      // Angle theta
      arc((2, 1), start: 0deg, stop: 23deg, radius: 0.8)
      content((2.4, 1.3), [$theta$])
    })
  ]
  $
    arrow(r) = r(cos theta hat(dotless.i) + sin theta hat(dotless.j)) \
    arrow(a) = - (cos theta hat(dotless.i) + sin theta hat(dotless.j))/r^2 \
    a_y = - (sin theta)/r^2 \
    sin theta = (y-c)/r \
    a_y = - (y-c)/r^3 \
    r = sqrt((x-b)^2 + (y-c)^2) \
    a_y = - (y-c)/((x-b)^2 + (y-c)^2)^(3/2)
  $

+ Laboratorio 3: Elabore la función $a_y (x,y)$, donde las masas están ubicadas en las coordenadas para $m_1$ en $(-4 , 0)$ y $m_2$ en $(0 , 8)$
  $
    a_y = - 1/r_1^2 sin theta_1 - 1/r_2^2 sin theta_2
  $

  *Resolución:* \
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      // Axes
      line((0, -1), (0, 13), mark: (end: ">"), name: "y_axis")
      content((0, 13.5), [$y$])
      line((-5, 0), (6, 0), mark: (end: ">"), name: "x_axis")
      content((6.5, 0), [$x$])

      // Mass m1 at (-4, 0)
      circle((-4, 0), radius: 0.1, fill: black, name: "m1")
      content((-4, -0.8), [$m_1(-4, 0)$])

      // Mass m2 at (0, 8)
      circle((0, 8), radius: 0.1, fill: black, name: "m2")
      content((-1.5, 8), [$m_2(0, 8)$])

      // Point P at (x,y) = (3, 11)
      circle((3, 11), radius: 0.1, fill: black, name: "P")
      content((3.8, 11.5), [$P(x,y)$])

      // Vector r1
      line("m1", "P", mark: (end: ">"), name: "r1")
      content((-1.5, 6), [$arrow(r_1)$])

      // Vector r2
      line("m2", "P", mark: (end: ">"), name: "r2")
      content((1.2, 10.2), [$arrow(r_2)$])

      // Projections for P
      line((3, 11), (3, 0), stroke: (dash: "dotted"))
      content((3, -0.6), [$x$])
      line((3, 11), (0, 11), stroke: (dash: "dotted"))
      content((-0.6, 11), [$y$])

      // Triangles for angles
      line((3, 0), "P", stroke: (dash: "dashed"))

      line((0, 8), (3, 8), stroke: (dash: "dashed"))
      line((3, 8), "P", stroke: (dash: "dashed"))

      // Angles
      arc((-3.5, 0), start: 0deg, stop: 24deg, radius: 1.5)
      content((-3.0, 0.5), [$theta_1$])

      arc((0.4, 8), start: 0deg, stop: 15deg, radius: 1.5)
      content((0.8, 8.3), [$theta_2$])
    })
  ]
  $
    sin theta_1 = y/r_1 \
    sin theta_2 = (y-8)/r_2 \
    r_1 = sqrt((x+4)^2 + y^2) \
    r_2 = sqrt(x^2 + (y-8)^2) \
    a_y = - y/((x+4)^2 + y^2)^(3/2) - (y-8)/(x^2 + (y-8)^2)^(3/2)
  $

+ Laboratorio 1: Analice la simulación de una partícula en el diagrama espacio tiempo $x - t$. Condiciones iniciales, aceleración, velocidades, posiciones.
  #align(center)[#image("img/exam_img_1.png", width: 50%)]

  *Resolución:*\
  Inicialmente, se tiene que $x(0) = 10$ y $v(0) > 0$ ya que la pendiente de la curva es positiva. A medida que trasncurre el tiempo, la partícula llega a la posición 30 y luego su velocidad disminuye $v < 0$. Esto indica que la aceleración es negativa $a < 0$.

+ Laboratorio 1: Analice la simulación de una partícula en el diagrama $y - x$. Condiciones iniciales, aceleración, velocidades, posiciones.
  #align(center)[#image("img/exam_img_2.png", width: 50%)]
  *Resolución:*\
  Inicialmente, se tiene que $y(0) = 5$ y $x(0) = 0$. Asimismo, se puede afirmar que la $v_y < 0$ ya que la partícula desciende. Igualmente, la gráfica parece ser parte de una parábola, lo que indicaría que la $v_x$ es constante. Por lo tanto, la aceleración es $a_y < 0$ y $a_x = 0$.

+ Laboratorio 1: Grafique el espacio de fases $v - x$.
  #align(center)[#image("img/exam_img_3.png", width: 50%)]

  *Resolución:* \
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *

      // Plot Area Dimensions
      let x-min = -2.5
      let x-max = 3.0
      let y-min = -1.5
      let y-max = 2.0

      // Draw grid and ticks for X
      for x in (-2, -1, 0, 1, 2, 3) {
        line((x, y-min), (x, y-max), stroke: (paint: gray.lighten(50%), dash: "dashed"))
        line((x, y-min), (x, y-min - 0.1), stroke: black)
        content((x, y-min - 0.3), str(x * 10))
      }

      // Draw grid and ticks for Y
      for y in (-1.0, 0.0, 1.0, 1.5, 2.0) {
        line((x-min, y), (x-max, y), stroke: (paint: gray.lighten(50%), dash: "dashed"))
        line((x-min, y), (x-min - 0.1, y), stroke: black)
        content((x-min - 0.4, y), str(int(y * 10)))
      }

      // Bounding box (Matplotlib style axes)
      rect((x-min, y-min), (x-max, y-max), stroke: black)

      // Axis labels
      content(((x-min + x-max) / 2, y-min - 0.8), [$x$])
      content((x-min - 1.0, (y-min + y-max) / 2), [$v$])

      // Points (scaled by 1/10)
      let p1 = (-1, -1)
      let p2 = (-2, -1)
      let p3 = (-2, 1.5)
      let p4 = (3.0, 1.5)

      // Connecting lines
      line(p1, p2, p3, stroke: (paint: blue, thickness: 1.5pt))
      line(p3, p4, stroke: (paint: blue, thickness: 1.5pt), mark: (end: ">", fill: blue))

      // Plot points
      circle(p1, radius: 0.05, fill: blue)
      circle(p2, radius: 0.05, fill: blue)
      circle(p3, radius: 0.05, fill: blue)
    })
  ]



+ Laboratorio 2: Explique en el problema de 2 cuerpos, bajo qué condiciones las trayectorias son parabólicas, elípticas e hiperbólicas. Justifique su respuesta.

  *Resolución:*\
  Cuando las velocidades son muy pequeñas, la trayectoria es parabólica. En cambio, cuando las velocidades son mayores, la trayectoria es elíptica. Finalmente, cuando las velocidades son muy grandes, la trayectoria es hiperbólica. Esto se debe principalmente a la energía total del sistema. Si la energía total es cero, la trayectoria es parabólica. Si la energía total es negativa, la trayectoria es elíptica. Y si la energía total es positiva, la trayectoria es hiperbólica.

+ Laboratorio 3: Describa la simulación del problema de 3 cuerpos. Describa el código, desde el primer y segundo for, decisiones, etc.

  *Resolución:*\
  En el código, la primera iteración permite definir las condiciones iniciales de las masas, como sus posiciones y velocidades. En este ciclo va variando la velocidad inicial. Luego, el segundo for se encarga de graficar las trayectorias de las masas. En este ciclo se va variando el tiempo, lo que permite observar cómo evolucionan las posiciones de las masas a lo largo del tiempo. Durante las trayectorias pueden suscitar colisiones con las masas, cuando esto sucede, se pasa a la siguiente trayectoria.

+ Laboratorio 4: Analice la simulación en el espacio de fases en un movimiento subamortiguado. Marque con una aspa 'x', las aceleraciones máximas negativas.
  #align(center)[#image("img/exam_img_4.png", width: 50%)]

  *Resolución:*\
  #align(center)[#image("img/exam_img_4_with_x.png", width: 50%)]

  Los puntos marcados son los momentos en los que la velocidad es cero y la partícula cambia de dirección. La velocidad posterior disminuye, lo que indica que la aceleración es negativa. Por lo tanto, las aceleraciones máximas negativas ocurren en estos puntos.


+ Laboratorio 4: Indique las curvas $x(t)$, $v(t)$ y $a(t)$. Los valores iniciales $x(0)$, $v(0)$ y $a(0)$.
  #align(center)[#image("img/exam_img_5.png", width: 50%)]

  *Resolución:*\
  La curva de color azul corresponde a $x(t)$ ya que sus valores máximos son mayores a los de las demás curvas. La curva amarilla corresponde a la aceleración $a(t)$ ya que sus valores máximos son menores a los de las demás curvas y son contrarios a los de $x(t)$. Finalmente, la curva naranja corresponde a la velocidad $v(t)$. Los valores iniciales son $x(0) = 2.0$, $v(0) = -0.85$ aprox (entre $-0.5$ y $-0.1$) y $a(0) = -1.0$.
