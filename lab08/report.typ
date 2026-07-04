#import "lib.typ": code-block, lab-report, lab-section, table-border-width

#let course-name = "Física Computacional"
#let lab-title = "Método Montecarlo"
#let lab-number = "08"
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

    == Ejercicio 1: Área entre $y = x^4 - 2$ e $y = x^2$

    Se calcula el área de la región donde $x^4 - 2 < y < x^2$. Las curvas se intersecan cuando $x^4 - x^2 - 2 = 0$, que factoriza como $(x^2 - 2)(x^2 + 1) = 0$, dando $x = plus.minus sqrt(2)$.

    *Intervalos:*
    - $x in [-sqrt(2), sqrt(2)]$ (puntos de intersección)
    - $y in [-2, 2]$ (mínimo de $x^4 - 2$ es $-2$ en $x=0$; máximo de $x^2$ es $2$ en $x=plus.minus sqrt(2)$)

    Se generan puntos aleatorios en el rectángulo $[-sqrt(2), sqrt(2)] times [-2, 2]$ y se cuentan los que caen entre ambas curvas.

    #code-block("src/ej1.m", lang: "matlab")
    #image("src/ej1.png")

    == Ejercicio 2: Volumen del elipsoide $x^2 + y^2/4 + z^2/9 = 1$

    Se calcula el volumen de la porción del elipsoide con $z < 0$ e $y > 0$, es decir, un cuarto del elipsoide completo. Los semiejes son $a=1$, $b=2$, $c=3$.

    *Intervalos:*
    - $x in [-1, 1]$, $y in [0, 2]$, $z in [-3, 0]$ (acotados por las condiciones $y > 0$, $z < 0$)
    - Volumen de la caja: $(2)(2)(3) = 12$
    - Volumen teórico: $1/4$ del elipsoide $= (1/4)(4/3) pi (1)(2)(3) = 2 pi approx 6.283$

    #code-block("src/ej2.m", lang: "matlab")
    #image("src/ej2.png")

    == Ejercicio 3: Área entre $y = ln(x)/(4x)$ e $y = x ln(x)$

    Para $x in (0, 1)$, ambas funciones son negativas y $ln(x)/(4x) > x ln(x)$. Se intersecan en $x = 1$ (ambas valen 0). Se elige $x = 0.5$ como límite izquierdo para acotar la región.

    *Intervalos:*
    - $x in [0.5, 1]$
    - $y in [0.5 ln(0.5), 0] approx [-0.347, 0]$
    - Area de la caja: $(0.5)(0.347) approx 0.173$

    #code-block("src/ej3.m", lang: "matlab")
    #image("src/ej3.png")

    == Ejercicio 4: Área entre $x^2 + y^2 = 1$ e $y = x^3$

    La región está limitada arriba por el círculo $y = sqrt(1 - x^2)$ y abajo por $y = x^3$. Para determinar el límite derecho de integración, se encuentra la intersección igualando ambas curvas:

    $ sqrt(1 - x^2) = x^3 => 1 - x^2 = x^6 => x^6 + x^2 - 1 = 0 $

    Esta ecuación no tiene solución analítica simple, por lo que se aplica el método de Newton con $f(x) = x^6 + x^2 - 1$ y $f'(x) = 6x^5 + 2x$. Partiendo de $x_0 = 0.8$:

    $ x_(n+1) = x_n - f(x_n)/f'(x_n) $

    Tras 3-4 iteraciones se converge a $x approx 0.8262$, que es el punto donde ambas curvas se cruzan en el primer cuadrante.

    *Intervalos:*
    - $x in [0, 0.826]$ (desde el origen hasta la intersección)
    - $y in [0, 1]$ (el círculo alcanza $y=1$ en $x=0$)
    - Area de la caja: $0.826 times 1 = 0.826$
    - Area teórica: $pi/4 - 1/4 approx 0.536$ (cuarto de círculo menos área bajo $y = x^3$)

    #code-block("src/ej4.m", lang: "matlab")
    #image("src/ej4.png")

    == Ejercicio 5: Volumen entre $(x-1)^2 + y^2 = z$ y $2x + z = 2$

    La intersección del paraboloide con el plano $z = 2 - 2x$ da $(x-1)^2 + y^2 = 2 - 2x$, que se simplifica a $x^2 + y^2 = 1$. La región de integración es el cilindro unitario en $x y$.

    *Intervalos:*
    - $x in [-1, 1]$, $y in [-1, 1]$, $z in [0, 4]$
    - Volumen de la caja: $(2)(2)(4) = 16$
    - Los puntos válidos satisfacen $(x-1)^2 + y^2 < z < 2 - 2x$

    #code-block("src/ej5.m", lang: "matlab")
    #image("src/ej5.png")
  ]

  #lab-section("CONCLUSIONES")[
    #show heading: set text(weight: "bold")
    #set par(justify: true)

    == CONCLUSIONES

    + El método Montecarlo estima áreas y volúmenes generando puntos aleatorios dentro de una caja delimitadora y contando los que caen en la región de interés. Su principal ventaja es que no requiere conocer analíticamente los límites complejos de integración.

    + La precisión depende del número de puntos $m$, con error proporcional a $1/sqrt(m)$. Se utilizaron $m = 10000$ puntos y 100 repeticiones para obtener promedio y desviación estándar como medida de incerteza.

    + La selección de intervalos ajustados es crucial: una caja demasiado amplia reduce la eficiencia al disminuir la proporción de puntos válidos, incrementando la varianza del estimador.

    + El método funciona de la misma manera en 2D (ejercicios 1, 3, 4) y 3D (ejercicios 2, 5), demostrando su versatilidad frente a métodos determinísticos que se degradan con la dimensionalidad.
  ]

  #lab-section("REFERENCIAS Y BIBLIOGRAFÍA")[
    + Press, W. H., Teukolsky, S. A., Vetterling, W. T., & Flannery, B. P. (2007). _Numerical Recipes: The Art of Scientific Computing_. Cambridge University Press.
    + Kalos, M. H., & Whitlock, P. A. (2008). _Monte Carlo Methods_. Wiley-VCH.
    + Octave Documentation: https://docs.octave.org/
    + Método de Montecarlo para integración: https://es.wikipedia.org/wiki/Método_de_Montecarlo
  ]
]
