#import "lib.typ": code-block, lab-report, lab-section, table-border-width

#let course-name = "Física Computacional"
#let lab-title = "Problema de los dos cuerpos"
#let lab-number = "02"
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

    == Ejercicio 1: Graficar una circunferencia con radio $r = 3$ cuyo centro esta en el origen

    En el siguiente código se elabora un programa en Python utilizando la biblioteca Matplotlib para graficar una circunferencia con radio $r = 3$ y centro en el origen. Esta circunferencia se dibuja sobre una simulación de trayectoria del problema de dos cuerpos, donde se muestra la órbita de un cuerpo alrededor de otro.

    #code-block("src/ej1.py", lang: "python")

    El resultado de la ejecución del programa es la siguiente gráfica:

    #image("src/ej1.png")

    == Ejercicio 2: Cuando la trayectoria llegue a $r = sqrt(x^2 + y^2) <= 3$ que no grafique pero debe continuar la simulación

    En el bucle de la simulación se agrega una condición para verificar si la distancia del cuerpo al origen es menor o igual a 3. Si esta condición se cumple, el programa no grafica la posición actual del cuerpo, pero continúa con la simulación normalmente. Esto se logra utilizando una estructura condicional dentro del bucle de simulación.

    #code-block("src/ej2.py", lang: "python")

    El resultado de la ejecución del programa es la siguiente gráfica, donde se puede observar que la trayectoria no se grafica cuando el cuerpo está dentro del círculo de radio 3, pero la simulación continúa sin interrupciones:

    #image("src/ej2.png")

    == Ejercicio 3: Grafique en un misma ventana, dos parábolas, dos elipses y dos hipérbolas

    Por medio de un conjunto de valores para cada tipo de curva, se pueden graficar dos parábolas, dos elipses y dos hipérbolas en la misma ventana utilizando Matplotlib. Cada tipo de curva se define por su propia ecuación, y se pueden utilizar diferentes colores para distinguirlas visualmente.

    #code-block("src/ej3.py", lang: "python")

    El resultado de la ejecución del programa es la siguiente gráfica, donde se pueden observar las dos parábolas, dos elipses y dos hipérbolas graficadas en la misma ventana:

    #image("src/ej3.png")


    == Ejercicio 4: Repita el paso anterior para $v_y > 0$. Genere una orbita elı́ptica

    Para generar una órbita elíptica con la condición de que $v_y > 0$, se puede modificar el código del ejercicio anterior para incluir esta restricción. Esto implica ajustar los parámetros de la simulación para asegurar que la velocidad en la dirección y sea positiva, lo que resultará en una órbita elíptica. A continuación se ajustó el parametro $v_y$ como $0.1$ y se graficó la elipse resultante con $v_x = 0.5$

    #code-block("src/ej4.py", lang: "python")

    El resultado de la ejecución del programa es la siguiente gráfica, donde se puede observar la órbita elíptica generada con la condición de $v_y > 0$:

    #image("src/ej4.png")

  ]

  #lab-section("CONCLUSIONES")[
    #show heading: set text(weight: "bold")
    #set par(justify: true)

    == CONCLUSIONES

    + La simulación de trayectorias en el problema de dos cuerpos permite visualizar cómo se comportan los objetos bajo la influencia de fuerzas gravitacionales, y cómo sus órbitas pueden ser elípticas, parabólicas o hiperbólicas dependiendo de sus velocidades y posiciones iniciales.
    + La condición de no graficar la trayectoria cuando el cuerpo está dentro de un círculo de radio 3 es útil para enfocarse en la parte de la simulación que se encuentra fuera de esa región, lo que puede ser relevante para ciertos análisis o visualizaciones específicas.
    + La capacidad de graficar múltiples curvas en la misma ventana permite comparar visualmente diferentes tipos de trayectorias y entender mejor las diferencias entre ellas.
  ]

  #lab-section("REFERENCIAS Y BIBLIOGRAFÍA")[
    + "Matplotlib Documentation: https://matplotlib.org/stable/contents.html"
    + "Python Programming Language: https://www.python.org/"
    + "Simulación de Trayectorias en el Problema de Dos Cuerpos: https://en.wikipedia.org/wiki/Two-body_problem"
  ]

]
