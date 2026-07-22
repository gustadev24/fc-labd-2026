#import "lib.typ": code-block, lab-report, lab-section, table-border-width

#let course-name = "Física Computacional"
#let lab-title = "Autómatas celulares"
#let lab-number = "12"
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

    == Ejercicio 1: Autómata celular elemental — Regla 135

    Un autómata celular elemental es un sistema dinámico discreto donde una línea de celdas (cada una en estado 0 o 1) evoluciona en pasos de tiempo según una regla local: el estado futuro de cada celda depende únicamente de su propio estado y el de sus dos vecinos inmediatos (izquierda y derecha).

    *Reglas del juego*

    1. Se inicializa una grilla de 150 × 150 celdas con estados binarios aleatorios (0 o 1).
    2. En cada paso temporal, se recorre la grilla y para cada celda $i$ se calcula la suma de estados de los tres vecinos: $S = L + C + R$ (izquierda, centro, derecha).
    3. Se aplican las siguientes reglas para determinar el nuevo estado:
      - $S = 0$ → nueva celda = 1
      - $S = 1$ → nueva celda = 1, *excepto* si el vecino izquierdo vale 1, en cuyo caso nueva celda = 0
      - $S = 2$ → nueva celda = 0
      - $S = 3$ → nueva celda = 1
    4. Las condiciones de frontera son periódicas: la celda 1 tiene como vecino izquierdo a la celda 150, y la celda 150 tiene como vecino derecho a la celda 1.

    *Tabla de verdad de la Regla 135*

    La expresión booleana de la Regla 135 es: $a_(-1) a_0 a_1 + overline(a_(-1)) overline(a_1) + overline(a_(-1)) overline(a_0)$. A continuación se presenta la tabla de verdad completa con las operaciones intermedias:

    #v(1.5em)
    #set text(size: 8pt)
    #figure(
      table(
        align: center + horizon,
        stroke: black + 0.5pt,
        columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto),
        inset: 0.8em,
        table.cell(fill: rgb("#C8310E"))[#text(fill: white, weight: "bold", size: 10pt)[$a_(-1)$]],
        table.cell(fill: rgb("#C8310E"))[#text(fill: white, weight: "bold", size: 10pt)[$a_0$]],
        table.cell(fill: rgb("#C8310E"))[#text(fill: white, weight: "bold", size: 10pt)[$a_1$]],
        table.cell(fill: rgb("#C8310E"))[#text(fill: white, weight: "bold", size: 10pt)[$a_(-1) a_0 a_1$]],
        table.cell(fill: rgb("#C8310E"))[#text(fill: white, weight: "bold", size: 10pt)[$overline(a)_(-1)$]],
        table.cell(fill: rgb("#C8310E"))[#text(fill: white, weight: "bold", size: 10pt)[$overline(a)_1$]],
        table.cell(fill: rgb("#C8310E"))[#text(
          fill: white,
          weight: "bold",
          size: 10pt,
        )[$overline(a)_(-1) overline(a_1)$]],
        table.cell(fill: rgb("#C8310E"))[#text(
          fill: white,
          weight: "bold",
          size: 10pt,
        )[$overline(a_(-1)) overline(a_0)$]],
        table.cell(fill: rgb("#C8310E"))[#text(fill: white, weight: "bold", size: 6.5pt)[Resultado]],
        [1], [1], [1], [*1*], [0], [0], [0], [0], [*1*],
        [1], [1], [0], [0], [0], [1], [0], [0], [*0*],
        [1], [0], [1], [0], [0], [0], [0], [0], [*0*],
        [1], [0], [0], [0], [0], [1], [0], [0], [*0*],
        [0], [1], [1], [0], [1], [0], [0], [0], [*0*],
        [0], [1], [0], [0], [1], [1], [1], [0], [*1*],
        [0], [0], [1], [0], [1], [0], [0], [1], [*1*],
        [0], [0], [0], [0], [1], [1], [1], [1], [*1*],
      ),
      caption: [Tabla de verdad completa de la Regla 135. El resultado se obtiene de la operación OR ($+$) de las tres últimas columnas intermedias.],
    )
    #set text(size: 8.5pt)
    #v(1.5em)

    *Representación de las reglas*

    Cada regla se representa como un patrón de 4 cuadrados: 3 arriba (vecindario: izquierda, centro, derecha) y 1 abajo (resultado). Cuadrado blanco = 0, cuadrado negro = 1.

    #set align(center)
    #let cell-size = 14pt
    #let black = rgb("#1a1a2e")
    #let white-cell = rgb("#f0f0f0")
    #let stroke-c = black + 0.8pt

    #let tetrimino(l, c, r, res) = {
      grid(
        columns: (cell-size, cell-size, cell-size),
        rows: (cell-size, cell-size),
        column-gutter: 2pt,
        row-gutter: 2pt,
        grid.cell(fill: if l == 1 { black } else { white-cell }, stroke: stroke-c)[],
        grid.cell(fill: if c == 1 { black } else { white-cell }, stroke: stroke-c)[],
        grid.cell(fill: if r == 1 { black } else { white-cell }, stroke: stroke-c)[],
        grid.cell(colspan: 3, align: center)[#pad(top: 2pt)[#grid(
          columns: (cell-size,),
          rows: (cell-size,),
          grid.cell(fill: if res == 1 { black } else { white-cell }, stroke: stroke-c)[],
        )]],
      )
    }

    #grid(
      columns: (1fr, 1fr, 1fr, 1fr),
      column-gutter: 1.5em,
      row-gutter: 1em,
      align(center)[#tetrimino(1, 1, 1, 1) #text(size: 7pt)[111 → 1]],
      align(center)[#tetrimino(1, 1, 0, 0) #text(size: 7pt)[110 → 0]],
      align(center)[#tetrimino(1, 0, 1, 0) #text(size: 7pt)[101 → 0]],
      align(center)[#tetrimino(1, 0, 0, 0) #text(size: 7pt)[100 → 0]],

      align(center)[#tetrimino(0, 1, 1, 0) #text(size: 7pt)[011 → 0]],
      align(center)[#tetrimino(0, 1, 0, 1) #text(size: 7pt)[010 → 1]],
      align(center)[#tetrimino(0, 0, 1, 1) #text(size: 7pt)[001 → 1]],
      align(center)[#tetrimino(0, 0, 0, 1) #text(size: 7pt)[000 → 1]],
    )
    #set align(left)

    *Código*
    De las reglas anteriores se deriva el siguiente código en Matlab que implementa la Regla 135 con condiciones de frontera periódicas:

    #code-block("src/main.m", lang: "matlab")

    *Resultado*


    #figure(
      image("src/main.png"),
      caption: [Evolución de la Regla 135 en una grilla de 150 × 150 celdas con condiciones de frontera periódicas. Cada fila representa una generación temporal.],
    )
  ]

  #lab-section("CONCLUSIONES")[
    #show heading: set text(weight: "bold")
    #set par(justify: true)

    == CONCLUSIONES

    + Los autómatas celulares elementales son sistemas simples que generan patrones de complejidad arbitraria a partir de reglas locales y condiciones iniciales aleatorias. La Regla 135, clasificada en la categoría 3 de Wolfram, produce estructuras tipo "caminos" con comportamiento caótico sensible a las condiciones iniciales.

    + La implementación verifica que las condiciones de frontera periódicas son esenciales para evitar artefactos en los bordes y preservar la homogeneidad del sistema. La grilla circular garantiza que cada celda tenga siempre exactamente dos vecinos.

    + La equivalencia entre la descripción por suma de vecinos ($S = L + C + R$) y la tabla de verdad de 8 entradas demuestra que cualquier regla de autómata celular elemental puede expresarse de ambas formas: como una función booleana de 3 variables o como una tabla de 8 valores binarios codificada en un número entero (el "número de regla").

    + El patrón visual resultante revela que la Regla 135 genera estructuras con dominancia de estado 1 y regiones localizadas de estado 0 que se propagan de forma irregular, un comportamiento intermedio entre el orden total de las reglas de clase 1 y el caos completo de las reglas de clase 3.
  ]

  #lab-section("REFERENCIAS Y BIBLIOGRAFÍA")[
    + Wolfram, S. (2002). _A New Kind of Science_. Wolfram Media. Capítulo 3: The World of Simple Programs.
    + Wolfram, S. (2002). _A New Kind of Science_. Wolfram Media. Apéndix C: Cellular Automaton Classification.
    + Wolfram MathWorld — Cellular Automaton: https://mathworld.wolfram.com/CellularAutomaton.html
    + Wolfram MathWorld — Rule 135: https://mathworld.wolfram.com/Rule135.html
    + Octave Documentation: https://docs.octave.org/
  ]
]
