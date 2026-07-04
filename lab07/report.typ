#import "lib.typ": code-block, lab-report, lab-section, table-border-width

#let course-name = "Física Computacional"
#let lab-title = "Ondas"
#let lab-number = "07"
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

    == Ejercicio 1: Onda triangular (sierra)

    Se define una función de onda periódica con forma de diente de sierra, cuya expresión matemática por ciclo es:

    $
      y(x, t) = cases(
        -(x - v t) + a & "si" n lambda_0 <= x <= n lambda_0 + lambda_0 / 2,
        +(x - v t) - a & "en otro caso"
      )
    $

    Donde $a = 4$ es la amplitud, $v = 0.5$ es la velocidad de propagación, $lambda_0 = 2a$ es la longitud de onda y $n$ es el índice del ciclo. La función consiste en dos segmentos lineales: uno con pendiente negativa en la primera mitad del período y otro con pendiente positiva en la segunda mitad, generando la característica forma triangular asimétrica tipo diente de sierra.

    La animación muestra cómo la onda se propaga hacia la derecha a medida que avanza el tiempo. En cada paso temporal, se calcula la función de onda para un nuevo ciclo y se grafica, desplazando la ventana de visualización para seguir el frente de onda. Esto demuestra el principio de propagación de ondas unidimensionales: la forma de la onda se mantiene intacta mientras se desplaza a velocidad constante $v$.

    #code-block("src/ej1.m", lang: "matlab")

    #image("src/ej1.png")

    == Ejercicio 2: Onda escalonada (trapecial)

    La función de onda en este caso tiene tres tramos por ciclo:

    $
      y(x, t) = cases(
        +(x - v t) & "si" n lambda_0 <= x <= n lambda_0 + lambda_0 / 2,
        a & "si" n lambda_0 + lambda_0 / 2 < x < n lambda_0 + lambda_0,
        0 & "en otro caso"
      )
    $

    Con $a = 5$ y $v = 0.5$. En la primera mitad del período, la onda crece linealmente desde cero. En la segunda mitad, se mantiene constante en el valor máximo $a$, formando una meseta. Esta forma de onda es similar a una onda cuadrada con transiciones suaves, y es útil para modelar pulsos de señal en sistemas de transmisión.

    La animación replica el mecanismo de propagación del ejercicio anterior: en cada instante se evalúa la función para un nuevo período y se agrega al gráfico, desplazando la vista para observar el movimiento de la onda hacia la derecha. La forma escalonada permite visualizar claramente la conservación de la forma de onda durante la propagación.

    #code-block("src/ej2.m", lang: "matlab")

    #image("src/ej2.png")

    == Ejercicio 3: Onda triangular invertida

    En este ejercicio se modela una onda con la función:

    $
      y(x, t) = cases(
        +(x - v t) & "si" x < n lambda_0 + lambda_0 - a,
        -a & "en otro caso"
      )
    $

    Con $a = 4$ y $v = 0.5$. A diferencia de los ejercicios anteriores, la onda tiene un segmento lineal ascendente seguido de una meseta en el valor negativo $-a$. La longitud de onda es $lambda_0 = 2a$ y el rango de evaluación comienza desde $x = -a$, lo que genera una onda centrada en el origen al inicio de la simulación.

    La animación muestra la propagación de esta onda asimétrica, donde la parte ascendente se desplaza mientras la meseta negativa se mantiene. Se observa que el eje vertical se extiende hacia valores negativos, a diferencia de los ejercicios anteriores donde la onda era siempre no negativa. Esto demuestra que las ondas pueden oscilar tanto por encima como por debajo de una referencia, abarcando amplitudes negativas.

    #code-block("src/ej3.m", lang: "matlab")

    #image("src/ej3.png")

    == Ejercicio 4: Onda asimétrica con pendientes distintas

    La función de onda combina dos segmentos con pendientes diferentes:

    $
      y(x, t) = cases(
        +(x - v t) & "si" n lambda_0 <= x <= n lambda_0 + lambda_0 / 2,
        -(1/2)(x - v t - a) + a & "si" n lambda_0 + lambda_0 / 2 < x < n lambda_0 + lambda_0,
        0 & "en otro caso"
      )
    $

    Con $a = 5$ y $v = 0.5$. El primer tramo tiene pendiente $+1$ (crecimiento lineal), mientras que el segundo tiene pendiente $-1/2$ (decrecimiento más gradual). Esta asimetría en las pendientes genera una forma de onda triangular sesgada, donde el flanco de subida es más pronunciado que el flanco de bajada.

    La animación incluye un bucle adicional que ajusta la ventana de visualización para seguir cada ciclo individual de la onda, permitiendo observar la propagación de cada pulso de forma independiente. Este tipo de onda asimétrica es común en señales de audio y en la síntesis de sonido, donde la diferente pendiente de los flancos genera un timbre particular.

    #code-block("src/ej4.m", lang: "matlab")

    #image("src/ej4.png")

    == Ejercicio 5: Onda electromagnética en 3D (polarización circular)

    Se visualiza una onda electromagnética tridimensional con polarización circular, definida por sus componentes eléctricas:

    $ E_y (x) = E_(y o) cos(k x) $ \
    $ E_z (x) = E_(z o) cos(k x + delta) $

    Donde $E_(y o) = 1$, $E_(z o) = 1.5$, $delta = pi/4$ es el desfase entre las componentes y $k = 1$ es el número de onda. Las componentes $E_y$ y $E_z$ oscilan con la misma frecuencia pero con un desfase de $pi/4$ radianes, lo que genera una elipse de polarización en el plano perpendicular a la dirección de propagación.

    Si el desfase fuera exactamente $delta = pi/2$ y las amplitudes iguales ($E_(y o) = E_(z o)$), se obtendría polarización circular perfecta. Con $delta = pi/4$ y amplitudes diferentes, la elipse de polarización es asimétrica. La gráfica 3D muestra la trayectoria hélice que describe el vector eléctrico a lo largo del eje $x$, evidenciando la naturaleza transversal de las ondas electromagnéticas.

    #code-block("src/ej5.m", lang: "matlab")

    #image("src/ej5.png")
  ]

  #lab-section("CONCLUSIONES")[
    #show heading: set text(weight: "bold")
    #set par(justify: true)

    == CONCLUSIONES

    + Las ondas mecánicas unidimensionales se modelan mediante funciones periódicas $y(x, t) = f(x - v*t)$, donde la forma de la función $f$ determina el tipo de onda (triangular, escalonada, asimétrica) y el término $(x - v*t)$ describe la propagación a velocidad constante $v$ hacia la derecha.

    + Se observó que diferentes formas de onda —diente de sierra, escalonada, triangular invertida y asimétrica— comparten el mismo mecanismo de propagación. Independientemente de la forma, el pulso se desplaza sin deformarse en un medio no dispersivo, verificando la relación $v = lambda f$ entre velocidad, longitud de onda y frecuencia.

    + Las animaciones permiten visualizar la propagación temporal de las ondas de manera intuitiva. En cada paso, la función se reevalúa con un nuevo valor de $t$, desplazando la forma de onda según la velocidad $v$. El uso de la variable $n$ (número de ciclo) permite generar sucesivos períodos de la onda a medida que avanza el tiempo.

    + La onda electromagnética en 3D demostró que la superposición de dos componentes oscilatorias perpendiculares ($E_y$ y $E_z$) con un desfase genera polarización elíptica. El desfase $delta$ controla la forma de la elipse: $delta = 0$ produce una línea recta (polarización lineal), $delta = pi/2$ con amplitudes iguales produce un círculo (polarización circular), y valores intermedios producen elipses. En el ejercicio, con $delta = pi/4$ y amplitudes diferentes, se obtuvo una elipse asimétrica.

    + El estudio de las ondas es fundamental en física computacional porque permite simular fenómenos de propagación de señales, vibraciones en cuerdas, ondas sonoras y ondas electromagnéticas. Las herramientas de simulación como Octave facilitan la visualización de estos fenómenos, que de otro modo serían difíciles de comprender solo con análisis matemático estático.
  ]

  #lab-section("REFERENCIAS Y BIBLIOGRAFÍA")[
    + Halliday, D., Resnick, R., & Walker, J. (2014). _Fundamentals of Physics_. Wiley.
    + Tipler, P. A., & Mosca, G. (2008). _Physics for Scientists and Engineers_. W. H. Freeman.
    + Octave Documentation: https://docs.octave.org/
    + Serway, R. A., & Jewett, J. W. (2018). _Physics for Scientists and Engineers_. Cengage Learning.
    + Ondas mecánicas y electromagnéticas: https://es.wikipedia.org/wiki/Onda
  ]
]
