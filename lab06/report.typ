#import "lib.typ": code-block, lab-report, lab-section, table-border-width

#let course-name = "Física Computacional"
#let lab-title = "Campo Magnético"
#let lab-number = "06"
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

    == Ejercicio 1: Fuerza magnética con velocidad unidimensional

    Se tiene una carga $q = -1 "C"$ moviéndose con velocidad $arrow(v) = 2 hat(i)$ en un campo magnético $arrow(B) = -10 hat(k)$. La fuerza magnética se calcula mediante la fuerza de Lorentz:

    $ arrow(F) = q (arrow(v) times arrow(B)) $

    Aplicando el producto cruz:

    $
      arrow(v) times arrow(B) = det mat(hat(i), hat(j), hat(k); 2, 0, 0; 0, 0, -10) = hat(i)(0) - hat(j)(-20) + hat(k)(0) = 20 hat(j)
    $

    Por lo tanto:

    $ arrow(F) = (-1)(20 hat(j)) = -20 hat(j) "N" $

    La fuerza resultante apunta en la dirección $-hat(j)$. Verificando con la regla de la mano derecha: se apunta los dedos de la mano derecha en la dirección de $arrow(v)$ (eje $+x$), se doblan hacia $arrow(B)$ (eje $-z$), y el pulgar apunta en la dirección de $arrow(v) times arrow(B)$ ($+y$). Como la carga es negativa, la fuerza se invierte hacia $-y$.

    #code-block("src/ej1/main.py", lang: "python")

    #figure(
      image("src/ej1/main.png", width: 70%),
      caption: [Vectores $arrow(v)$, $arrow(B)$ y $arrow(F)$ para $q = -1$, $arrow(v) = 2 hat(i)$, $arrow(B) = -10 hat(k)$],
    )

    == Ejercicio 2: Fuerza magnética con velocidad tridimensional

    Se tiene una carga $q = -1 "C"$ con velocidad $arrow(v) = 2 hat(i) - 5 hat(j) + 3 hat(k)$ en un campo $arrow(B) = 10 hat(k)$. Aplicando la fuerza de Lorentz:

    $
      arrow(v) times arrow(B) = det mat(hat(i), hat(j), hat(k); 2, -5, 3; 0, 0, 10) = hat(i)(-50) - hat(j)(20) + hat(k)(0) = -50 hat(i) - 20 hat(j)
    $

    La fuerza magnética resultante es:

    $ arrow(F) = (-1)(-50 hat(i) - 20 hat(j)) = 50 hat(i) + 20 hat(j) "N" $

    La fuerza se encuentra en el plano $x y$, perpendicular tanto a $arrow(v)$ como a $arrow(B)$. Con la regla de la mano derecha: los dedos apuntan en la dirección de $arrow(v)$ y se doblan hacia $arrow(B)$ (eje $+z$), el pulgar indica la dirección de $arrow(v) times arrow(B)$ ($-50 hat(i) - 20 hat(j)$). Al ser carga negativa, la fuerza se invierte hacia $+50 hat(i) + 20 hat(j)$.

    #code-block("src/ej2/main.py", lang: "python")

    #figure(
      image("src/ej2/main.png", width: 70%),
      caption: [Vectores $arrow(v)$, $arrow(B)$ y $arrow(F)$ para $q = -1$, $arrow(v) = 2 hat(i) - 5 hat(j) + 3 hat(k)$, $arrow(B) = 10 hat(k)$],
    )

    == Ejercicio 3: Campo magnético de alambres en vértices de un hexágono

    Se calcula el campo magnético $arrow(B)$ resultante de seis alambres conductores infinitos ubicados en los vértices de un hexágono de radio $R = 0.4$. Se utilizan corrientes alternadas ($I = +1$ e $I = -1$) para observar diferentes patrones de campo.

    Cada alambre infinito genera un campo magnético con simetría cilíndrica, cuya magnitud es $B = (mu_0 I) / (2 pi r)$, con direcciones circulares alrededor del alambre (regla de la mano derecha). El campo total se obtiene por superposición vectorial de las contribuciones de los seis alambres.

    Con corrientes alternadas, se observa que los campos de alambres adyacentes se refuerzan en las regiones entre ellos y se cancelan parcialmente en el centro del hexágono, generando patrones de líneas de flujo complejos con simetría hexagonal.

    #code-block("src/ej3/magnetico.py", lang: "python")

    #figure(
      image("src/ej3/magnetico.png", width: 70%),
      caption: [Líneas de flujo del campo magnético de 6 alambres en vértices de un hexágono con corrientes alternadas],
    )

    == Ejercicio 4: Campo magnético de una lámina infinita

    Se modela una lámina infinita de corriente como un conjunto de 100 alambres conductores infinitos alineados uniformemente sobre el eje $x$ desde $x = -0.3$ hasta $x = 0.3$, todos con corriente en la misma dirección ($I = -1$).

    Mediante el principio de superposición, se suman las contribuciones de cada alambre en una malla de puntos del plano $(x, y)$. Se observa que en las cercanías de la lámina, el campo magnético es aproximadamente uniforme y paralelo a la superficie, comportamiento consistente con la solución analítica de una lámina infinita de corriente. Lejos de la lámina, el campo decae y las líneas de flujo se curvan.

    #code-block("src/ej4/magnetico.py", lang: "python")

    #figure(
      image("src/ej4/magnetico.png", width: 70%),
      caption: [Líneas de flujo del campo magnético de una lámina de corriente (100 alambres alineados)],
    )

    == Ejercicio 5: Campo magnético de un anillo circular y solenoide

    Se grafica el campo magnético en el eje de un anillo circular de radio $R$ y corriente $I$, cuya expresión analítica es:

    $ B(x) = (mu_0 I R^2) / (2 (x^2 + R^2)^(3/2)) $

    Para un solo anillo con $R = 0.05 "m"$ e $I = 1.0 "A"$, el campo es máximo en el centro ($x = 0$) y decae simétricamente a medida que se aleja del anillo.

    Para simular un solenoide de 20 anillos, se distribuyen los anillos uniformemente a lo largo de una longitud $L = 0.2 "m"$ y se suman las contribuciones individuales de cada anillo desplazado en $x$. El campo resultante es aproximadamente uniforme en el interior del solenoide y cae rápidamente en los extremos, verificando la propiedad fundamental del solenoide ideal.

    #code-block("src/ej5/magnetico.py", lang: "python")

    #figure(
      image("src/ej5/magnetico.png", width: 90%),
      caption: [Campo magnético de un anillo circular (izquierda) y de un solenoide de 20 anillos (derecha)],
    )
  ]

  #lab-section("CONCLUSIONES")[
    #show heading: set text(weight: "bold")
    #set par(justify: true)

    == CONCLUSIONES

    + La fuerza magnética sobre una carga en movimiento se calcula mediante la fuerza de Lorentz $arrow(F) = q(arrow(v) times arrow(B))$, que es siempre perpendicular tanto a la velocidad como al campo magnético. Esto implica que la fuerza magnética no realiza trabajo sobre la carga, ya que el desplazamiento es siempre perpendicular a la fuerza, modificando únicamente la dirección del movimiento y no su rapidez.

    + Mediante el producto cruz y la regla de la mano derecha se determina la dirección de la fuerza magnética. Se verificó que para cargas negativas, la dirección de la fuerza se invierte respecto de la indicada por la regla de la mano derecha, lo cual es consistente con el signo negativo de la carga en la expresión de Lorentz.

    + El campo magnético de un alambre infinito tiene simetría cilíndrica y sus líneas de campo son círculos concéntricos alrededor del alambre. El principio de superposición permite calcular el campo de configuraciones complejas sumando las contribuciones individuales, como se demostró con el hexágono de alambres y la lámina de corriente.

    + El campo magnético en el eje de un anillo circular sigue una distribución tipo campana de Lorentz, con valor máximo en el centro. Al sumar las contribuciones de múltiples anillos distribuidos a lo largo de un eje, se obtiene un campo aproximadamente uniforme en el interior, verificando la propiedad del solenoide ideal donde $B = mu_0 n I$.

    + La lámina infinita de corriente modelada como alambres discretos convergió al comportamiento esperado teóricamente: campo uniforme paralelo a la superficie. Esto demuestra que la discretización con un número suficiente de alambres es una aproximación válida del modelo continuo, análogo al caso del campo eléctrico de distribuciones de carga discretas.
  ]

  #lab-section("REFERENCIAS Y BIBLIOGRAFÍA")[
    + Halliday, D., Resnick, R., & Walker, J. (2014). _Fundamentals of Physics_. Wiley.
    + Griffiths, D. J. (2017). _Introduction to Electrodynamics_. Cambridge University Press.
    + NumPy Documentation: https://numpy.org/doc/stable/
    + Matplotlib Documentation: https://matplotlib.org/stable/contents.html
    + Ley de Biot-Savart y Campo Magnético: https://es.wikipedia.org/wiki/Ley_de_Biot-Savart
  ]

]
