#import "lib.typ": code-block, lab-report, lab-section, table-border-width

#let course-name = "Física Computacional"
#let lab-title = "Sección de Poincaré"
#let lab-number = "11"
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

    == Ejercicio 1: Diagramas $x$-$t$, $v$-$t$, $a$-$t$, $x$-$v$ (Euler)

    Se resuelve numéricamente el oscilador de Duffing sin amortiguamiento ni forzamiento: $a = b x - d x^3$ con $b = 1$, $d = 1$. Las condiciones iniciales son $x(0) = 1$, $v(0) = 1$, y se integra hasta $t_f = 100$ usando el método de Euler con paso $h = 0.0001$.

    El método de Euler actualiza posición y velocidad como:
    $ x_(n+1) = x_n + h v_n, quad v_(n+1) = v_n + h a_n $

    Se grafican cuatro paneles: posición vs tiempo, velocidad vs tiempo, aceleración vs tiempo, y el diagrama de fase $x$-$v$. En ausencia de amortiguamiento, el sistema conserva energía y las oscilaciones se mantienen con amplitud constante.

    #code-block("src/ej1.m", lang: "matlab")
    #figure(
      image("src/ej1.png"),
      caption: [Diagramas $x$-$t$, $v$-$t$, $a$-$t$ y $x$-$v$ con método de Euler para el oscilador de Duffing sin amortiguamiento.],
    )

    == Ejercicio 2: Diagramas con forzamiento y amortiguamiento (RK4)

    Se resuelve el oscilador de Duffing completo: $a = b x - d x^3 - c v + f cos(omega t)$ con amortiguamiento $c = 0.24$ y fuerza externa de amplitud $f = 0.68$ y frecuencia $omega = 1.7$. Las condiciones iniciales son $x(0) = 1$, $v(0) = 1$, y se integra hasta $t_f = 600$ usando Runge-Kutta 4 con paso $h = 0.01$.

    Las ecuaciones del método RK4 para este sistema son:
    $ k_1 = h a(t_n, x_n, v_n) $
    $ k_2 = h a(t_n + h/2, x_n + h v_n / 2, v_n + k_1 / 2) $
    $ k_3 = h a(t_n + h/2, x_n + h(v_n + k_1/2)/2, v_n + k_2 / 2) $
    $ k_4 = h a(t_n + h, x_n + h v_n + h k_2/2, v_n + k_3) $

    Se grafican $x$-$t$, $v$-$t$, $a$-$t$ y el diagrama de fase $x$-$v$-$t$ en 3D. Se observa la transición entre el régimen transitorio y el régimen estacionario donde el sistema responde a la frecuencia de forzamiento.

    #code-block("src/ej2.m", lang: "matlab")
    #figure(
      image("src/ej2.png"),
      caption: [Diagramas $x$-$t$, $v$-$t$, $a$-$t$ y diagrama de fase $x$-$v$-$t$ con RK4 para el oscilador forzado y amortiguado.],
    )

    == Ejercicio 3: Sección de Poincaré con forzamiento

    La sección de Poincaré es una herramienta para reducir la dimensionalidad de un sistema dinámico. En lugar de graficar toda la trayectoria, se toma una muestra del estado $(x, v)$ una vez por cada periodo de forzamiento $T = 2 pi / (omega m)$, donde $m = 20$ es el número de pasos por periodo. Esto equivale a "fotografiar" el sistema sincronizado con la fuerza externa.

    Para el oscilador $a = b x - d x^3 - c v + f cos(omega t)$ con $c = 0.24$, $f = 0.68$, $omega = 1.7$, se integra con RK4 hasta $t_f = 100000$. El paso se calcula como $h = 2 pi / (omega m)$ para que cada periodo contenga exactamente $m$ pasos.

    Un punto fijo en la sección de Poincaré indica un ciclo límite (respuesta periódica con el mismo periodo que el forzamiento). Una curva cerrada indica respuesta cuasiperiódica. Nubes de puntos dispersos indican comportamiento caótico.

    #code-block("src/ej3.m", lang: "matlab")
    #figure(
      image("src/ej3.png"),
      caption: [Sección de Poincaré para el oscilador de Duffing con amortiguamiento $c = 0.24$ y forzamiento $f = 0.68$, $omega = 1.7$.],
    )

    == Ejercicio 4: Sección de Poincaré para Movimiento Armónico Simple

    Se aplica la sección de Poincaré al movimiento armónico simple: $a = -k x / c$ con $k = 0.1$, $c = 0.5$, lo que give $omega = sqrt(k/c) = sqrt(0.2)$. Las condiciones iniciales son $x(0) = 0.2$, $v(0) = 0$, con $m = 400$ pasos por periodo.

    Dado que el MAS es un sistema periódico exacto, cada muestra tomada al mismo fase del ciclo cae exactamente en el mismo punto del plano $(x, v)$. La sección de Poincaré degenera en un único punto, confirmando la naturaleza perfectamente periódica del sistema.

    #code-block("src/ej4.m", lang: "matlab")
    #figure(
      image("src/ej4.png"),
      caption: [Sección de Poincaré para el movimiento armónico simple. El único punto confirma la periodicidad exacta del sistema.],
    )

    == Ejercicio 5: Sección de Poincaré para oscilador $x - x^3$ (sin forzamiento)

    Para el oscilador no forzado $a = b x - d x^3$ con $b = 1$, $d = 1$, no hay periodo de forzamiento que usar como referencia. En su lugar, se determina el periodo del movimiento usando el *método de cambio de signo* en la velocidad.

    === Método de detección del periodo por cambio de signo

    El método se basa en detectar cuándo la velocidad $v$ cruza cero (cambia de signo). En cada paso de integración se verifica la condición:

    $ v_(n-1) dot v_n < 0 $

    Cuando se detecta un cruce, se aplica *interpolación lineal* para encontrar el tiempo exacto del cruce:

    $ t_(c r u c e) = t - h dot v / (v - v_(n-1)) $

    Esta fórmula estima el instante preciso en que $v = 0$, asumiendo variación lineal de la velocidad entre dos pasos consecutivos. Se registran tres tiempos de cruce consecutivos: $t_(a n t)$, $t_(m i d)$, $t_(p o s)$. El periodo se calcula como:

    $ T = t_(p o s) - t_(a n t) $

    es decir, la diferencia entre dos cruces del mismo sentido (por ejemplo, de negativo a positivo). Esto corresponde a un ciclo completo del movimiento.

    #code-block("src/ej5.m", lang: "matlab")
    #figure(
      image("src/ej5.png"),
      caption: [Sección de Poincaré para el oscilador $x - x^3$ sin forzamiento. El periodo se determina por cambio de signo de la velocidad.],
    )

    == Ejercicio 6: Sección de Poincaré para oscilador con amortiguamiento

    Se resuelve el oscilador $a = b x - d x^3 - c v + f cos(omega t)$ con $c = 0.05$ (amortiguamiento) y $f = 0$ (forzamiento externo), $omega = 1.27$. Las condiciones iniciales son $x(0) = 1$, $v(0) = 1$, con $m = 600$ pasos por periodo, hasta $t_f = 5000$.

    Al igual que en el ejercicio 5, se utiliza el método de cambio de signo para detectar el periodo del movimiento. Se busca el cruce de $v$ por cero, se aplica interpolación lineal para obtener $t_(c r u c e)$, y se registra el periodo como $T = t_(p o s) - t_(a n t)$.

    En este caso, la presencia de amortiguamiento y forzamiento externo hace que el sistema eventualmente se sincronice con la frecuencia de forzamiento. La frecuencia $omega = 1.27$ se eligió para que la sección de Poincaré muestre el comportamiento estacionario del sistema. Tras el régimen transitorio, el periodo encontrado por cambio de signo converge hacia el periodo de forzamiento $T_f = 2 pi / omega$.

    #code-block("src/ej6.m", lang: "matlab")
    #figure(
      image("src/ej6.png"),
      caption: [Sección de Poincaré para el oscilador con amortiguamiento y forzamiento. Refleja la afección de la fricción en el oscilador.],
    )
  ]

  #lab-section("CONCLUSIONES")[
    #show heading: set text(weight: "bold")
    #set par(justify: true)

    == CONCLUSIONES

    + La sección de Poincaré es una herramienta poderosa para analizar sistemas dinámicos. Al muestrear el estado del sistema una vez por periodo, reduce la dimensión del problema y revela estructuras ocultas: puntos fijos indican periodicidad, curvas cerradas indican cuasiperiodicidad y nubes dispersas indican caoticidad.

    + El método de Euler (ejercicio 1) produce resultados cualitativamente correctos para el oscilador de Duffing sin forzamiento, pero su bajo orden de precisión requiere pasos de tiempo muy pequeños ($h = 0.0001$). El método RK4 (ejercicio 2) permite pasos mayores manteniendo precisión, siendo más eficiente para integraciones prolongadas.

    + En el oscilador de Duffing sin forzamiento (ejercicio 5), el periodo se determina mediante el método de cambio de signo: se detecta cuando la velocidad cruza cero, se aplica interpolación lineal para encontrar el tiempo exacto del cruce ($t_(c r u c e) = t - h v / (v - v_(a n t))$) y se calcula el periodo como la diferencia entre dos cruces consecutivos del mismo sentido. Este método es simple pero efectivo para sistemas autónomos.

    + La comparación entre el oscillator sin forzamiento (ejercicio 5) y con forzamiento y amortiguamiento (ejercicio 6) muestra cómo la fuerza externa domina el comportamiento a largo plazo. En el sistema forzado, el periodo detectado por cambio de signo converge al periodo de forzamiento $T = 2 pi / omega$ después del régimen transitorio.

    + La sección de Poincaré del MAS (ejercicio 4) confirma que un sistema periódico exacto produce un único punto, validando la metodología. Para el oscilador de Duffing con parámetros específicos (ejercicio 3), la sección de Poincaré revela la estructura de la respuesta estacionaria, que puede ser un ciclo límite o un atractor extraño según los parámetros.
  ]

  #lab-section("REFERENCIAS Y BIBLIOGRAFÍA")[
    + Strogatz, S. H. (2015). _Nonlinear Dynamics and Chaos_. Westview Press.
    + Nayfeh, A. H., & Mook, D. T. (2008). _Nonlinear Oscillations_. Wiley-VCH.
    + Octave Documentation: https://docs.octave.org/
    + Poincaré, H. (1892). _Les Méthodes Nouvelles de la Mécanique Céleste_. Gauthier-Villars.
    + Thompson, J. M. T., & Stewart, H. B. (2002). _Nonlinear Dynamics and Chaos_. Wiley.
  ]
]
