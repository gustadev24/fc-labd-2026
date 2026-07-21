#import "lib.typ": code-block, lab-report, lab-section, table-border-width

#let course-name = "Física Computacional"
#let lab-title = "Ecuaciones de Lorenz"
#let lab-number = "10"
#let instructor-name = "Mg. Edwin Agapito Llamoca Llerena"
#let member-list = (
  "Sequeiros Condori Luis Gustavo",
)

#lab-report(
  course-name: course-name,
  lab-title: lab-title,
  lab-number: lab-number,
  instructor-name: instructor-name,
  member-list: member-list,
  sem-code: "2026-A",
)[
  #lab-section("EJERCICIOS PROPUESTOS", align-mode: left + top)[
    #show heading: set text(weight: "bold")
    #set par(justify: true)

    = SOLUCIÓN DE LOS EJERCICIOS PROPUESTOS

    Las ecuaciones de Lorenz describen un sistema de tres ecuaciones diferenciales ordinarias acopladas que modelan la convección atmosférica:

    $ d x / d t = sigma (y - x) $\
    $ d y / d t = x (r - z) - y $\
    $ d z / d t = x y - b z $

    Donde $sigma = 10$, $r = 28$ y $b = 8\/3$ son los parámetros clásicos que producen comportamiento caótico.

    == Ejercicio 1: Diagramas de fase y tiempo con método de Euler

    Se resuelven las ecuaciones de Lorenz utilizando el método de Euler con paso $h = 0.01$ hasta $t = 70$. Las condiciones iniciales son $x = 20$, $y = 10$, $z = 5$. Se grafican los diagramas de fase $x$-$y$, $x$-$z$, $y$-$z$ y la evolución temporal de $x$ en un arreglo de subplots $2 times 2$.

    Los diagramas de fase muestran el atractor de Lorenz, una estructura con forma de alas de mariposa que indica que la trayectoria del sistema orbita alrededor de dos puntos fijos sin jamás repetirse exactamente.

    #code-block("src/ej1.m", lang: "matlab")
    #figure(
      image("src/ej1.png"),
      caption: [Diagramas de fase $x$-$y$, $x$-$z$, $y$-$z$ y evolución de $x$ con el método de Euler.],
    )

    == Ejercicio 2: Gráficas de $x$-$t$, $y$-$t$, $z$-$t$

    Se utilizan los mismos parámetros del Ejercicio 1 pero con $t_(f i n) = 100$ para observar un intervalo temporal más amplio. Se grafican las tres variables de estado en función del tiempo usando un arreglo $3 times 1$.

    Las gráficas temporales muestran la evolución aparentemente irregular de cada variable, oscilando entre valores positivos y negativos sin un patrón periódico evidente, lo cual es característico del comportamiento caótico.

    #code-block("src/ej2.m", lang: "matlab")
    #figure(image("src/ej2.png"), caption: [Evolución temporal de $x$, $y$ y $z$ con el método de Euler.])

    == Ejercicio 3: Sensibilidad a las condiciones iniciales

    Se compara la evolución del sistema con dos condiciones iniciales casi idénticas: $(x_1, y_1, z_1) = (2, 1, 1)$ y $(x_2, y_2, z_2) = (2.0001, 1, 1)$, es decir, una diferencia de solo $0.0001$ en $x$. Se utilizan $h = 0.01$ y $t_(f i n) = 100$.

    Las gráficas superpuestas muestran que ambas soluciones coinciden al inicio pero divergen progresivamente. A partir de cierto momento, las trayectorias se vuelven completamente distintas, demostrando la sensibilidad extrema a las condiciones iniciales que caracteriza al sistema caótico de Lorenz.

    #code-block("src/ej3.m", lang: "matlab")
    #figure(
      image("src/ej3.png"),
      caption: [Sensibilidad a las condiciones iniciales: comparación de dos trayectorias con perturbación de $10^(-4)$.],
    )

    == Ejercicio 4: Comparación entre método de Euler y Runge-Kutta de orden 4

    Se resuelven las ecuaciones de Lorenz con ambos métodos usando condiciones iniciales $(x, y, z) = (5, 1, 1)$. El método de Euler utiliza paso $h_1 = 0.0005$ y RK4 utiliza paso $h_2 = 0.1$. Se comparan las tres variables de estado en un arreglo $3 times 1$.

    A continuación se presentan dos figuras con diferentes escalas temporales. Se observa que a medida que el tiempo avanza, la diferencia entre ambas soluciones se hace cada vez más notable. Con $t_(f i n) = 40$ las soluciones divergen significativamente, lo cual confirma la naturaleza caótica del sistema: incluso métodos numéricos más precisos producen trayectorias distintas debido a la acumulación de errores en un sistema sensible a las condiciones iniciales.

    #code-block("src/ej4.m", lang: "matlab")

    #figure(image("src/ej4_20.png"), caption: [Comparación Euler vs RK4 con $t_(f i n) = 20$.]) <fig:ej4-20>

    #figure(
      image("src/ej4_40.png"),
      caption: [Comparación Euler vs RK4 con $t_(f i n) = 40$. La diferencia entre métodos se hace más notoria a mayor escala temporal.],
    ) <fig:ej4-40>

    Las imágenes evidencian que RungeKutta es un método más preciso y estable que Euler, permitiendo pasos de integración mayores sin perder exactitud. Sin embargo, en sistemas caóticos, la divergencia de trayectorias es inevitable a largo plazo, independientemente del método numérico empleado.
  ]

  #lab-section("CONCLUSIONES")[
    #show heading: set text(weight: "bold")
    #set par(justify: true)

    == CONCLUSIONES

    + El sistema de Lorenz presenta un atractor extraño con estructura fractal, donde la trayectoria orbita indefinidamente alrededor de dos puntos fijos sin cerrarse nunca, generando el characteristic diagrama de alas de mariposa en los planos de fase.

    + Las gráficas temporales revelan oscilaciones aparentemente irregulares de las variables $x$, $y$ y $z$, confirmando que el sistema no es periódico ni converge a un punto fijo para los parámetros clásicos $(sigma=10, r=28, b=8\/3)$.

    + La prueba de sensibilidad a las condiciones iniciales demuestra que una perturbación de magnitud $10^(-4)$ produce trayectorias completamente distintas después de un tiempo suficientemente largo. Este es el fenómeno del efecto mariposa, propiedad fundamental de los sistemas caóticos.

    + La comparación entre el método de Euler y Runge-Kutta de orden 4 muestra que, aunque RK4 es significativamente más preciso por paso, ambas soluciones divergen en el largo plazo. Esto confirma que en sistemas caóticos la precisión numérica prolonga pero no elimina la divergencia de trayectorias.

    + El método de Euler requiere pasos temporales muy pequeños ($h = 0.0005$) para producir resultados razonablemente estables, mientras que RK4 logra resultados comparables con pasos mucho mayores ($h = 0.1$), demostrando su superior eficiencia computacional para este tipo de problemas.
  ]

  #lab-section("REFERENCIAS Y BIBLIOGRAFÍA")[
    + Lorenz, E. N. (1963). Deterministic nonperiodic flow. _Journal of the Atmospheric Sciences_, 20(2), 130-141.
    + Strogatz, S. H. (2018). _Nonlinear Dynamics and Chaos with Student Solutions Manual_. CRC Press.
    + Octave Documentation: https://docs.octave.org/
    + Sistemas dinámicos y atractores de Lorenz: https://es.wikipedia.org/wiki/Atractor_de_Lorenz
  ]
]
