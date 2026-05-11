#import "lib.typ": code-block, lab-report, lab-section, table-border-width

#let course-name = "Física Computacional"
#let lab-title = "Movimiento oscilatorio"
#let lab-number = "04"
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

    == Ejercicio 1: Sistema masa-resorte sin fricción

    Se considera un resorte con $k = 0.1$ N/m unido a una masa $m = 0.2$ kg, que se mueve horizontalmente en un medio sin fricción. Las condiciones iniciales son $x = 0$ y $v_x = -2$ m/s.

    *a) Gráficos $x-t$, $v-t$, $a-t$ y $v-x$*

    Utilizando la función `subplot`, se generaron las cuatro gráficas para analizar la posición, velocidad y aceleración en el tiempo, así como el diagrama de fase ($v-x$).

    #code-block("src/ej1/a.py", lang: "python")

    #image("src/ej1/a.png")

    *b) Energías $U-x$, $K-x$, $E-x$ en un solo gráfico*

    Se graficó la energía potencial elástica ($U$), la energía cinética ($K$) y la energía total ($E$) en función de la posición.

    #code-block("src/ej1/b.py", lang: "python")

    #image("src/ej1/b.png")

    *c) Gráfico $v-x-t$*

    Se generó una gráfica tridimensional para visualizar la relación conjunta entre velocidad, posición y tiempo.

    #code-block("src/ej1/c.py", lang: "python")

    #image("src/ej1/c.png")

    *d) Gráfico conjunto de $x-t$, $v-t$, $a-t$*

    Se combinaron las tres variables cinemáticas en un único gráfico para facilitar la comparación de sus fases y variaciones temporales de manera simultánea.

    #code-block("src/ej1/d.py", lang: "python")

    #image("src/ej1/d.png")

    == Ejercicio 2: Sistema masa-resorte con fricción

    Se considera el mismo sistema ($k = 0.1$ N/m, $m = 0.2$ kg) pero ahora en un medio friccionante. Se determinó una constante de amortiguamiento $c$ tal que el resorte pase por $x = 0$ cinco veces antes de detenerse significativamente. Condiciones iniciales: $x = 0$ y $v_x = -2$ m/s.

    *a) Gráficos $x-t$, $v-t$, $a-t$ y $v-x$*

    A continuación, se muestran los cuatro gráficos correspondientes al movimiento amortiguado, evidenciando el decaimiento de las variables.

    #code-block("src/ej2/a.py", lang: "python")

    #image("src/ej2/a.png")

    *b) Gráfico $v-x-t$*

    Se realizó la representación tridimensional del espacio de fase en el tiempo para el sistema amortiguado, observando cómo la trayectoria forma una espiral hacia el origen.

    #code-block("src/ej2/b.py", lang: "python")

    #image("src/ej2/b.png")

    == Ejercicio 3: Sistema masa-resorte forzado y amortiguado

    El sistema se encuentra en un medio con fricción ($c = 0.05$ Ns/m) y es sometido a una fuerza externa con amplitud $F_0 = 0.01$ N y frecuencia angular $omega = 0.8$ rad/s. Condiciones iniciales: $x = 0$ y $v_x = -2$ m/s.

    *a) Simulación sin y con fuerza externa*

    Se comparó la respuesta del sistema al aplicar o no la fuerza externa armónica, mostrando la diferencia entre un oscilador amortiguado y uno forzado.

    #code-block("src/ej3/a.py", lang: "python")

    #image("src/ej3/a.png")

    *b) Gráficos $x-t$, $v-t$, $a-t$ y $v-x$*

    Se graficaron las variables del sistema forzado empleando subgráficos para identificar la contribución del estado estacionario.

    #code-block("src/ej3/b.py", lang: "python")

    #image("src/ej3/b.png")

    *c) Gráfico $v-x-t$*

    Evolución tridimensional del sistema forzado, evidenciando cómo converge hacia un ciclo límite estable impuesto por la fuerza externa.

    #code-block("src/ej3/c.py", lang: "python")

    #image("src/ej3/c.png")

    *d) Ubicación de la acción de la fuerza externa*

    Se identificó y graficó la acción de la fuerza externa en función del tiempo y la posición, contrastando las zonas de energía inyectada y disipada.

    #code-block("src/ej3/d.py", lang: "python")

    #image("src/ej3/d.png")

    Se puede observar en el código que la fuerza externa empieza a tener predominancia en 0.65, 1.16. Aunque la diferencia perceptible para el ojo humano en el gráfico empieza a darse después.

    == Ejercicio 4: Figuras de Lissajous

    Se graficaron las figuras de Lissajous variando los parámetros $l$ y $n$ que definen las relaciones de frecuencias en $x$ e $y$. Se utilizaron las condiciones iniciales: $x = 1$, $v_x = 2.36$, $y = 1$, $v_y = 0.0$.
    Se fabricaron de forma conjunta los casos con las distintas variaciones de $l$ y $n$ solicitadas (ej. $l=1, n=2$; $l=1, n=3$, etc.).

    #code-block("src/ej4/a.py", lang: "python")

    #image("src/ej4/a.png")

    En las figuras obtenidas se observa la superposición de dos movimientos armónicos simples en direcciones perpendiculares. Cuando la relación de frecuencias ($l/n$) es un número racional, como en los casos mostrados ($1/2$, $1/3$, $2/3$, etc.), la trayectoria resultante es una curva cerrada. La forma exacta de la figura de Lissajous depende tanto de esta relación de frecuencias como de la diferencia de fase dictada por las condiciones iniciales. Al aumentar el valor de los enteros $l$ y $n$, la curva se vuelve visualmente más compleja, presentando un mayor número de intersecciones horizontales y verticales. Estas gráficas ilustran cómo sistemas físicos con oscilaciones acopladas y diferentes frecuencias pueden generar patrones periódicos altamente simétricos y estructurados en el espacio bidimensional.

  ]

  #lab-section("CONCLUSIONES")[
    #show heading: set text(weight: "bold")
    #set par(justify: true)

    == CONCLUSIONES

    + La simulación del movimiento armónico simple permitió validar la conservación de la energía mecánica total en un sistema ideal sin fricción, donde las energías cinética y potencial elástica se alternan periódicamente sin pérdida neta.
    + La adición de una fuerza de amortiguamiento proporcional a la velocidad mostró el decaimiento exponencial de la amplitud a lo largo del tiempo. Al ajustar la constante de amortiguamiento $c$, se evidenció que es posible controlar el número de oscilaciones que experimenta el sistema antes de que el movimiento sea despreciable.
    + En el caso de un sistema forzado, se observó claramente la transición entre el régimen transitorio (dependiente de las condiciones iniciales y que se desvanece con el tiempo) y el régimen estacionario, donde el sistema oscila de forma sostenida en respuesta a la frecuencia de la fuerza externa aplicada, un comportamiento clave en el estudio de resonancias.
    + Las figuras de Lissajous, al combinar dos movimientos oscilatorios perpendiculares, mostraron la compleja dependencia geométrica de la trayectoria resultante con respecto a la proporción entre sus frecuencias ($l$ y $n$). Se constató que relaciones simples (racionales) generan trayectorias cerradas bien definidas y simétricas.
  ]

  #lab-section("REFERENCIAS Y BIBLIOGRAFÍA")[
    + "Matplotlib Documentation: https://matplotlib.org/stable/contents.html"
    + "SciPy Documentation: https://docs.scipy.org/doc/scipy/"
    + "Python Programming Language: https://www.python.org/"
    + "Movimiento Oscilatorio y Figuras de Lissajous: https://es.wikipedia.org/wiki/Curva_de_Lissajous"
  ]

]
