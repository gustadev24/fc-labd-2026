#import "lib.typ": code-block, lab-report, lab-section, table-border-width

#let course-name = "Física Computacional"
#let lab-title = "Campo y Potencial Eléctrico"
#let lab-number = "05"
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

    == Ejercicio 1: Campo eléctrico de cuatro cargas en los vértices de un cuadrado

    Se calcula el campo eléctrico $vec(E)$ resultante de cuatro cargas puntuales ubicadas en los vértices de un cuadrado de 1 cm de lado, utilizando el principio de superposición. Se define una malla de puntos en el plano $(x, y)$ y para cada punto se suman las contribuciones de las cuatro cargas según la ley de Coulomb: $E = k q / r^2$, descomponiendo en sus componentes $E_x$ y $E_y$. El campo resultante se visualiza mediante líneas de flujo (`streamplot`).

    *a) Cuatro cargas negativas iguales*

    Se colocan cuatro cargas iguales con $q = -1$ en los vértices $(0, 0)$, $(0, 1)$, $(1, 0)$ y $(1, 1)$ del cuadrado unitario. Las líneas de flujo convergen hacia cada carga, indicando que el campo apunta hacia las cargas negativas en todo el dominio.

    #code-block("src/ej1/a.py", lang: "python")

    #image("src/ej1/a.png")

    *b) Cuatro cargas positivas iguales*

    Se colocan cuatro cargas iguales con $q = +1$ en los mismos vértices. Las líneas de flujo divergen desde cada carga, indicando que el campo apunta alejándose de las cargas positivas. La simetría del patrón es idéntica al caso anterior pero con dirección opuesta.

    #code-block("src/ej1/b.py", lang: "python")

    #image("src/ej1/b.png")

    *c) Cargas intercaladas (alternando signos)*

    Se colocan cargas con signos alternados: $q = -1$ en $(0, 0)$ y $(1, 1)$, y $q = +1$ en $(0, 1)$ y $(1, 0)$. El patrón de campo resultante presenta una estructura dipolar en cada par de cargas adyacentes de signo opuesto, generando regiones donde el campo cambia de dirección abruptamente. En el centro del cuadrado, las contribuciones de cargas opuestas parcialmente se cancelan.

    #code-block("src/ej1/c.py", lang: "python")

    #image("src/ej1/c.png")

    == Ejercicio 2: Potencial eléctrico de cuatro cargas en los vértices de un cuadrado

    Se calcula el potencial eléctrico $V$ en el plano debido a cuatro cargas puntuales en los vértices de un cuadrado de 1 cm de lado. A diferencia del campo eléctrico, el potencial es un escalar, por lo que basta sumar las contribuciones $V = k q / r$ de cada carga en cada punto de la malla. Las superficies equipotenciales se grafican mediante curvas de nivel (`contour`).

    *a) Cuatro cargas positivas iguales*

    Con $q = +1$ en los cuatro vértices, el potencial es positivo en todo el dominio y tiende a infinito en las cercanías de cada carga. Las curvas de nivel muestran círculos concéntricos alrededor de cada vértice que se deforman progresivamente hacia una forma cuadrada conforme nos alejamos.

    #code-block("src/ej2/a.py", lang: "python")

    #image("src/ej2/a.png")

    *b) Cuatro cargas negativas iguales*

    Con $q = -1$ en los cuatro vértices, el potencial es negativo en todo el dominio. Las curvas de nivel son similares en forma al caso anterior pero representan valores negativos, indicando pozos de potencial en cada vértice.

    #code-block("src/ej2/b.py", lang: "python")

    #image("src/ej2/b.png")

    *c) Superficies equipotenciales con cargas intercaladas*

    Se alternan los signos: $q = -1$ en $(0, 0)$ y $(1, 1)$, y $q = +1$ en $(0, 1)$ y $(1, 0)$. Las superficies equipotenciales revelan una estructura más compleja con crestas (potencial positivo) y valles (potencial negativo). Las curvas de nivel se densifican en las regiones de transición entre cargas de signo opuesto, donde el gradiente del potencial es más pronunciado.

    #code-block("src/ej2/c.py", lang: "python")

    #image("src/ej2/c.png")

    == Ejercicio 3: Espira cuadrada con distribución de cargas

    Se diseña una espira cuadrada de 1 cm de lado distribuyendo múltiples cargas puntuales uniformemente a lo largo de cada lado. Se utilizan las funciones `np.linspace(0, 1, N)` para generar $N$ posiciones equiespaciadas por lado, y se calculan tanto el potencial eléctrico (curvas de nivel) como el campo eléctrico (líneas de flujo) mediante superposición.

    *a) 8 cargas por lado, todas positivas ($q = +1$)*

    Con 8 cargas por lado, se obtienen 32 cargas en total distribuidas a lo largo del perímetro del cuadrado. Las curvas de nivel del potencial muestran una estructura cuasi-uniforme en el interior, similar a la de una espira continua con carga positiva. Las líneas de flujo revelan un campo que apunta hacia afuera en el interior de la espira y tiene simetría de cuatro ejes.

    #code-block("src/ej3/a.py", lang: "python")

    #image("src/ej3/a.png")

    *b) 8 cargas por lado, todas negativas ($q = -1$)*

    Con las mismas posiciones pero carga $q = -1$, el potencial es negativo y las líneas de flujo apuntan hacia el interior de la espira. El patrón geométrico es el reflejo del caso anterior.

    #code-block("src/ej3/b.py", lang: "python")

    #image("src/ej3/b.png")

    *c) 16 cargas por lado, todas positivas ($q = +1$)*

    Al duplicar la cantidad de cargas por lado a 16 (64 cargas en total), el campo y potencial se aproximan más al de una espira cuadrada continua con carga uniforme. Las curvas de nivel en el interior son más regulares y el campo eléctrico en el centro tiende a cancelarse por simetría.

    #code-block("src/ej3/c.py", lang: "python")

    #image("src/ej3/c.png")

    *d) 16 cargas por lado, todas negativas ($q = -1$)*

    Análogamente, con 16 cargas negativas por lado, el potencial es negativo y el campo apunta hacia el interior. La mayor densidad de carga produce un patrón más suave y cercano al caso continuo.

    #code-block("src/ej3/d.py", lang: "python")

    #image("src/ej3/d.png")

    == Ejercicio 4: Alambre de 5 cm con distribución de cargas

    Se diseña un alambre recto de 5 cm representado como una distribución discreta de 100 cargas puntuales igualmente espaciadas a lo largo del eje $x$ desde $x = 0$ hasta $x = 5$. Se calculan el potencial eléctrico y el campo eléctrico en una región rectangular que rodea al alambre, visualizando las curvas de nivel y las líneas de flujo.

    *a) 100 cargas negativas ($q = -1$)*

    Con 100 cargas negativas distribuidas uniformemente, el potencial es negativo y presenta una estructura alargada en la dirección del alambre. Las curvas de nivel son elípticas alrededor del centro del alambre y se vuelven más circulares en los extremos. Las líneas de flujo apuntan hacia el alambre desde todas las direcciones, comportándose de manera similar a un alambre infinito en las cercanías.

    #code-block("src/ej4/a.py", lang: "python")

    #image("src/ej4/a.png")

    *b) 100 cargas positivas ($q = +1$)*

    Con 100 cargas positivas, el potencial es positivo y las líneas de flujo divergen desde el alambre. La distribución de potencial es simétrica respecto del eje $x$ y muestra la transición desde un comportamiento similar a un alambre infinito (cerca del centro) hasta un comportamiento de carga puntual (en los extremos).

    #code-block("src/ej4/b.py", lang: "python")

    #image("src/ej4/b.png")

  ]

  #lab-section("CONCLUSIONES")[
    #show heading: set text(weight: "bold")
    #set par(justify: true)

    == CONCLUSIONES

    + El principio de superposición permite calcular el campo y potencial eléctrico de configuraciones complejas de cargas sumando vectorialmente las contribuciones individuales de cada carga. Se verificó que la simetría de la distribución de cargas determina el patrón resultante: cargas iguales generan campos con simetría de reflexión, mientras que cargas intercaladas producen estructuras dipolares con zonas de cancelación.
    + Las superficies equipotenciales son perpendiculares a las líneas de campo eléctrico en todo punto del espacio, relación que se observa claramente al comparar las gráficas de potencial (contour) con las de campo (streamplot). La densidad de curvas de nivel indica la intensidad del campo: a mayor proximidad entre curvas, mayor es el gradiente del potencial y por tanto la magnitud del campo.
    + Al aumentar la cantidad de cargas discretas que modelan una espira cuadrada (de 8 a 16 por lado), el campo y potencial resultantes convergen hacia los valores correspondientes a una distribución continua de carga. Esto demuestra que la discretización es una buena aproximación del modelo continuo cuando la densidad de puntos es suficientemente alta.
    + El modelado de un alambre de 5 cm como 100 cargas puntuales reproduce las características esenciales del campo eléctrico de un conductor lineal cargado: simetría cilíndrica cercana al centro del alambre y comportamiento de carga puntual en los extremos. La elección de 100 cargas proporciona una resolución adecuada para observar la transición entre ambos regímenes sin un costo computacional excesivo.
  ]

  #lab-section("REFERENCIAS Y BIBLIOGRAFÍA")[
    + "Matplotlib Documentation: https://matplotlib.org/stable/contents.html"
    + "NumPy Documentation: https://numpy.org/doc/stable/"
    + "Python Programming Language: https://www.python.org/"
    + "Ley de Coulomb y Potencial Eléctrico: https://es.wikipedia.org/wiki/Ley_de_Coulomb"
  ]

]
