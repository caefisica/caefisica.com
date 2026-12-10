---
title: "Cadenas de Markov"
description:
  "La propiedad de Markov, la matriz de transición, el estado estacionario, el
  balance detallado y el algoritmo PageRank de Google."
lead:
  "La propiedad de Markov, la matriz de transición, el estado estacionario, el
  balance detallado y el algoritmo PageRank de Google."
date: 2026-12-10T10:00:00-05:00
draft: false
weight: 50
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 5 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-05" >}}).

Para acompañar la lectura, Landi recomienda la sección 9.2 de Ross, las
secciones 8.2 y 8.3 de _Introduction to Linear Algebra_ de Gilbert Strang, y el
capítulo 6 de Tomé y de Oliveira.

## La propiedad de Markov

La caminata aleatoria es un ejemplo de **proceso estocástico**: una variable
aleatoria que cambia con el tiempo.

$$
X_t = \text{estado del sistema en el tiempo } t \tag{1}
$$

La caminata aleatoria es un caso limitado. Como suma variables independientes,
cada paso es independiente del estado actual. En una cadena de Markov, en
cambio, el siguiente paso puede depender del estado en el que estás.

Aquí solo veremos el caso de tiempo y espacio discretos: $X_t$ toma valores
discretos y $t$ avanza en pasos enteros. A medida que pasa el tiempo, $X_t$
recorre una serie de estados al azar. Ese recorrido se llama **trayectoria
estocástica**.

{{< svg src="trayectoria.svg" alt="Trayectoria de un sistema con tres estados, a, b y c, en los tiempos 1 a 8. El sistema pasa por a, b, b, c, a, c, b y a." caption="Una trayectoria posible de un sistema con tres estados. El eje horizontal es t." >}}

La hipótesis básica de una cadena de Markov es la **propiedad de Markov**:

$$
\begin{aligned}
&P(X_{t+1} = m_{t+1} \mid X_t = m_t, X_{t-1} = m_{t-1}, \ldots, X_0 = m_0) \\
&\qquad = P(X_{t+1} = m_{t+1} \mid X_t = m_t).
\end{aligned} \tag{2}
$$

Piensa en $t$ como el presente. La propiedad dice que el futuro depende solo del
estado actual y no de lo que pasó antes. Un sistema así tiene muy poca memoria,
como los peces.

## La matriz de transición

Las cantidades

$$
Q_{nm} = P(X_{t+1} = n \mid X_t = m) = P(m \to n) \tag{3}
$$

se llaman **probabilidades de transición**. $Q_{nm}$ es la probabilidad de pasar
del estado $m$ al estado $n$. En este capítulo suponemos que no cambian con el
tiempo.

Si conocemos $P(X_t = m)$ para todos los estados, la ley de la probabilidad
total nos da la distribución en el siguiente paso:

$$
P(X_{t+1} = n) = \sum_m \underbrace{P(X_{t+1} = n \mid X_t = m)}_{Q_{nm}} P(X_t = m). \tag{4}
$$

Con la notación más corta

$$
P_n(t) = P(X_t = n), \tag{5}
$$

la ecuación (4) queda así:

$$
P_n(t+1) = \sum_m Q_{nm} P_m(t). \tag{6}
$$

Esta es la fórmula básica de una cadena de Markov. Es una ecuación dinámica:
dice cómo evoluciona el sistema en el tiempo, igual que la ley de Newton.

La suma de (6) es un producto de matrices. Si ponemos las probabilidades en un
vector columna

$$
\vec{p}(t) = \begin{bmatrix} P_1(t) \\ P_2(t) \\ \vdots \end{bmatrix} \tag{7}
$$

y los números $Q_{nm}$ en una matriz $Q$, entonces

$$
\vec{p}(t+1) = Q\,\vec{p}(t). \tag{8}
$$

$Q$ se llama **matriz de transición**. Si empezamos con la distribución
$\vec{p}(0)$, los primeros pasos son

$$
\vec{p}(1) = Q\,\vec{p}(0), \qquad \vec{p}(2) = Q\,\vec{p}(1) = Q^2\,\vec{p}(0).
$$

Por lo tanto, $Q^2$ contiene las probabilidades de transición en dos pasos:

$$
(Q^2)_{nm} = P(X_{t+2} = n \mid X_t = m).
$$

Esto también significa que $X_0, X_2, X_4, \ldots$ es una cadena de Markov. Si
repetimos el procedimiento, llegamos a

$$
\vec{p}(t) = Q^t\,\vec{p}(0). \tag{9}
$$

La matriz $Q^t$ te lleva directamente de $\vec{p}(0)$ a $\vec{p}(t)$.

### Ejemplo: el clima

Supón que un día solo puede ser soleado o lluvioso. Si hoy hay sol, mañana
llueve con probabilidad 0.2. Si hoy llueve, mañana hay sol con probabilidad 0.4.
El clima real no cumple la propiedad de Markov, porque tiene mucha más memoria,
pero el ejemplo es útil.

Podemos representar el proceso con un grafo:

{{< svg src="clima.svg" alt="Grafo con dos estados, S y L. De S a L hay una flecha con probabilidad 0.2 y de L a S una con 0.4. S tiene una flecha hacia sí mismo con 0.8 y L una con 0.6." caption="El clima como cadena de Markov (10). S es soleado y L es lluvioso." >}}

Llamemos 1 al estado soleado y 2 al lluvioso. La ley de la probabilidad total da

$$
\begin{aligned}
P_1(t+1) &= 0.8\,P_1(t) + 0.4\,P_2(t), \\
P_2(t+1) &= 0.2\,P_1(t) + 0.6\,P_2(t),
\end{aligned} \tag{11}
$$

y de aquí leemos la matriz de transición:

$$
Q = \begin{bmatrix} 0.8 & 0.4 \\ 0.2 & 0.6 \end{bmatrix}. \tag{12}
$$

Si hoy ($t = 0$) hay sol, la distribución inicial es

$$
\vec{p}(0) = \begin{bmatrix} 1 \\ 0 \end{bmatrix}. \tag{13a}
$$

La de mañana es

$$
\vec{p}(1) = Q\,\vec{p}(0) = \begin{bmatrix} 0.8 & 0.4 \\ 0.2 & 0.6 \end{bmatrix} \begin{bmatrix} 1 \\ 0 \end{bmatrix} = \begin{bmatrix} 0.8 \\ 0.2 \end{bmatrix} \tag{13b}
$$

y la de pasado mañana es

$$
\vec{p}(2) = Q\,\vec{p}(1) = \begin{bmatrix} 0.8 & 0.4 \\ 0.2 & 0.6 \end{bmatrix} \begin{bmatrix} 0.8 \\ 0.2 \end{bmatrix} = \begin{bmatrix} 0.72 \\ 0.28 \end{bmatrix}. \tag{13c}
$$

### Ejemplo: del grafo a la matriz

Para escribir $Q$ a partir de un grafo, recuerda que

$$
Q_{nm} = P(m \to n).
$$

Los índices se leen de derecha a izquierda: la columna es el estado de salida y
la fila es el de llegada. Por ejemplo, para este grafo

{{< svg src="grafo.svg" alt="Grafo con cuatro estados. Del 1 salen flechas a sí mismo con probabilidad 1/3 y al 2 con 2/3. Del 2 salen flechas al 1 con 1/2 y al 3 con 1/2. Del 3 sale una flecha al 4 con 1. Del 4 salen flechas a sí mismo con 1/4, al 3 con 1/4 y al 1 con 1/2." caption="Una cadena con cuatro estados." >}}

la matriz de transición es

$$
Q = \begin{bmatrix}
1/3 & 1/2 & 0 & 1/2 \\
2/3 & 0 & 0 & 0 \\
0 & 1/2 & 0 & 1/4 \\
0 & 0 & 1 & 1/4
\end{bmatrix}. \tag{14}
$$

### La ley de Newton es una cadena de Markov

La segunda ley de Newton para una partícula en una dimensión es

$$
\frac{dp}{dt} = F(x), \qquad \frac{dx}{dt} = \frac{p}{m}.
$$

El estado del sistema es el par $(x, p)$, la posición y el momento. Si dividimos
el tiempo en pasos $\Delta t$, el estado actual determina por completo el
siguiente. Es decir, la ley de Newton cumple la propiedad de Markov. Su grafo es
una sola fila de flechas:

$$
\cdots \to (x_1, p_1) \to (x_2, p_2) \to (x_3, p_3) \to \cdots
$$

Hay una gran diferencia con los ejemplos anteriores. A cada nodo llega una sola
flecha y de cada nodo sale una sola. Si estás en $(x_i, p_i)$, es seguro que
vienes de $(x_{i-1}, p_{i-1})$ y que irás a $(x_{i+1}, p_{i+1})$. La ley de
Newton es una cadena de Markov **determinista**, y por eso las trayectorias en
el espacio de fases nunca se cruzan.

## Matrices estocásticas

La matriz de transición tiene dos propiedades especiales. La primera es que sus
elementos nunca son negativos, porque son probabilidades:

$$
Q_{nm} = P(X_t = n \mid X_{t-1} = m) \geq 0. \tag{15}
$$

La segunda se ve en los ejemplos (12) y (14): cada columna de $Q$ suma uno.

$$
\sum_n Q_{nm} = 1 \quad \text{para todo } m \tag{16}
$$

Esto debe cumplirse porque, si estás en $m$, en el siguiente paso tienes que
estar en algún estado. Para ver qué consecuencia tiene, sumamos (6) sobre $n$:

$$
\begin{aligned}
\sum_n P_n(t+1) &= \sum_n \sum_m Q_{nm} P_m(t) \\
&= \sum_m \left( \sum_n Q_{nm} \right) P_m(t) \\
&= \sum_m P_m(t).
\end{aligned}
$$

El proceso conserva la probabilidad: si la distribución está normalizada en $t$,
también lo está en $t + 1$. Puedes comprobarlo en (13a), (13b) y (13c).

Una matriz que cumple (15) y (16) se llama **matriz estocástica**.

## El estado estacionario

Volvamos al ejemplo del clima y sigamos la evolución de (13):

| $t$  | $P_1(t)$, soleado | $P_2(t)$, lluvioso |
| :--- | :---------------- | :----------------- |
| 0    | 1                 | 0                  |
| 1    | 0.8               | 0.2                |
| 2    | 0.72              | 0.28               |
| 3    | 0.688             | 0.312              |
| 4    | 0.6752            | 0.3248             |
| 5    | 0.67008           | 0.32992            |
| 6    | 0.668032          | 0.331968           |
| 1000 | 0.666667          | 0.333333           |

Con el tiempo, las probabilidades se estabilizan. La distribución a la que
llegan se llama **estado estacionario**. Si hoy llueve en vez de hacer sol, el
resultado final es el mismo:

{{< svg src="convergencia.svg" alt="Probabilidad de sol en los días 0 a 8. Si hoy hay sol, la curva empieza en 1 y baja. Si hoy llueve, empieza en 0 y sube. Desde el día 5 las dos están casi en 2/3." caption="Probabilidad de que el día t sea soleado. El eje horizontal es t." >}}

Una vez que el sistema llega al estado estacionario $\vec{p}^{\,*}$, un paso más
no cambia nada. Por eso

$$
Q\,\vec{p}^{\,*} = \vec{p}^{\,*}. \tag{17}
$$

Esta es una ecuación de autovalores: el estado estacionario es el autovector de
$Q$ con autovalor 1. Encontrarlo es un problema de álgebra lineal.

Comprobémoslo con la matriz (12). Sus autovalores salen de

$$
\begin{aligned}
\det(Q - \lambda I) &= \left( \tfrac{4}{5} - \lambda \right) \left( \tfrac{3}{5} - \lambda \right) - \tfrac{2}{5} \cdot \tfrac{1}{5} \\
&= \lambda^2 - \tfrac{7}{5} \lambda + \tfrac{2}{5} = 0,
\end{aligned}
$$

y son

$$
\lambda_1 = 1 \quad \text{y} \quad \lambda_2 = \frac{2}{5}. \tag{18}
$$

El autovector de $\lambda_1 = 1$ cumple

$$
\frac{1}{5} \begin{bmatrix} 4 & 2 \\ 1 & 3 \end{bmatrix} \begin{bmatrix} a \\ b \end{bmatrix} = \begin{bmatrix} a \\ b \end{bmatrix}.
$$

La primera fila dice que $4a/5 + 2b/5 = a$, es decir, $a = 2b$. La normalización
pide que $2b + b = 1$, así que $b = 1/3$ y

$$
\vec{p}^{\,*} = \begin{bmatrix} 2/3 \\ 1/3 \end{bmatrix}. \tag{19}
$$

Es lo mismo que encontramos para $t = 1000$.

El estado estacionario es lo más importante de una cadena de Markov. Dada una
matriz $Q$, nos interesa saber:

1. ¿Existe $\vec{p}^{\,*}$?
2. ¿Es único?
3. ¿La cadena siempre llega a él?
4. ¿Depende de la distribución inicial $\vec{p}(0)$?
5. ¿Cómo se calcula de forma eficiente?

Para responder necesitamos algunas definiciones.

## Cadenas irreducibles

Compara estas cuatro cadenas:

{{< svg src="cadenas.svg" alt="Cuatro grafos. En A, los estados 1, 2 y 3 forman un ciclo, y 1 y 3 tienen flechas a sí mismos. En B hay dos grupos separados, 1, 2, 3 y 4, 5, 6. En C, los estados 2 y 3 están conectados en ambos sentidos, del 2 se puede ir al 1 (bar) y del 3 al 4 (cama), y de 1 y 4 no se sale. En D, los estados 1, 2 y 3 forman un ciclo sin flechas a sí mismos." caption="Cuatro cadenas de Markov. Cada flecha es una transición posible." >}}

- En B no hay ninguna conexión entre los estados 1, 2, 3 y los estados 4, 5, 6.
- C describe a una persona ebria que camina entre el bar y su cama. Tarde o
  temprano queda atrapada en 1 o en 4, que se llaman **estados absorbentes**.
- D es una **cadena cíclica**.

Una cadena es **irreducible** si se puede ir de cualquier estado a cualquier
otro, aunque sea en varios pasos. A y D son irreducibles; B y C no lo son. Si en
B agregas una flecha de 3 a 6, sigue sin ser irreducible, porque desde el grupo
de abajo no puedes llegar al de arriba.

En términos de la matriz de transición, una cadena es irreducible si para cada
par $(n, m)$ existe un entero $j$ tal que $(Q^j)_{nm} > 0$. Es decir, se puede
llegar a $n$ desde $m$ en $j$ pasos.

### El teorema de Perron-Frobenius

Para una cadena irreducible con un número finito de estados, el teorema de
Perron-Frobenius dice que:

1. $Q$ tiene un solo autovalor igual a 1.
2. Los demás autovalores cumplen $|\lambda| \leq 1$.
3. El autovector de $\lambda = 1$ es único, salvo una constante, y todas sus
   componentes son positivas. Normalizadas, son las probabilidades $P_n^*$.

Por lo tanto, en una cadena irreducible el estado estacionario existe y es
único. El manuscrito escribe $|\lambda| < 1$ en el segundo punto. Eso vale para
las cadenas regulares, que definimos más abajo, pero no para las cíclicas.

También se puede demostrar que

$$
P_n^* = \frac{1}{t_n},
$$

donde $t_n$ es el tiempo medio que tarda el sistema en volver al estado $n$
cuando sale de él. En el ejemplo del clima, $P_2^* = 1/3$: entre un día lluvioso
y el siguiente pasan, en promedio, 3 días.

### Cadenas regulares

Falta saber si la cadena siempre converge a $\vec{p}^{\,*}$. El problema son las
cadenas cíclicas, como D. Su matriz de transición es

$$
Q = \begin{bmatrix} 0 & 0 & 1 \\ 1 & 0 & 0 \\ 0 & 1 & 0 \end{bmatrix}. \tag{20}
$$

Es una matriz estocástica y la cadena es irreducible. Sin embargo, $Q^3 = I$,
como puedes comprobar. Cada tres pasos vuelves a la distribución inicial, así
que nunca llegas al estado estacionario, salvo que empieces en él.

Para evitar estos casos usamos las cadenas **regulares**. Cuando calculas $Q^2$,
$Q^3$, $Q^4$, etc., los ceros de la matriz cambian de lugar. En una cadena
regular, los ceros desaparecen a partir de cierta potencia.

El resultado es este: si existe un entero $k$ tal que todos los elementos de
$Q^k$ son positivos, la cadena converge al estado estacionario desde cualquier
distribución inicial.

$$
\lim_{t \to \infty} Q^t\,\vec{p}(0) = \vec{p}^{\,*} \quad \text{para todo } \vec{p}(0) \tag{21}
$$

## Por qué la cadena converge

Esta sección es opcional y usa un poco de álgebra lineal. La ecuación (21)
también da un método para calcular $\vec{p}^{\,*}$: empieza con cualquier
distribución y multiplícala por $Q$ muchas veces. Veamos por qué funciona.

Sean $\vec{x}_i$ los autovectores de $Q$:

$$
Q\,\vec{x}_i = \lambda_i\,\vec{x}_i. \tag{22}
$$

En una cadena regular, un autovalor es 1 y los demás cumplen $|\lambda_i| < 1$.
Llamemos $\lambda_1$ al autovalor 1. Entonces $\vec{x}_1$ es proporcional a
$\vec{p}^{\,*}$.

Suponemos que $\vec{p}(0)$ se puede escribir como una combinación lineal de los
autovectores:

$$
\vec{p}(0) = c_1 \vec{x}_1 + c_2 \vec{x}_2 + c_3 \vec{x}_3 + \cdots \tag{23}
$$

Multiplicamos por $Q$ y usamos (22):

$$
Q\,\vec{p}(0) = c_1 \lambda_1 \vec{x}_1 + c_2 \lambda_2 \vec{x}_2 + \cdots \tag{24}
$$

Cada multiplicación por $Q$ agrega otro factor $\lambda_i$ a cada término.
Después de $t$ pasos,

$$
Q^t\,\vec{p}(0) = c_1 \lambda_1^t \vec{x}_1 + c_2 \lambda_2^t \vec{x}_2 + \cdots \tag{25}
$$

Como $\lambda_1 = 1$, el primer término no cambia. En los demás, $|\lambda_i| <
1$, así que $\lambda_i^t$ se hace cada vez más pequeño. En el límite solo queda
el primero:

$$
\lim_{t \to \infty} Q^t\,\vec{p}(0) = c_1 \vec{x}_1 = \vec{p}^{\,*}. \tag{26}
$$

La última igualdad se cumple porque $Q$ conserva la normalización. En el ejemplo
del clima, si hoy hay sol, (25) es

$$
\vec{p}(t) = \begin{bmatrix} 2/3 \\ 1/3 \end{bmatrix} + \frac{1}{3} \left( \frac{2}{5} \right)^t \begin{bmatrix} 1 \\ -1 \end{bmatrix}.
$$

La distancia al estado estacionario se multiplica por $2/5$ cada día.

Las cadenas cíclicas no convergen porque tienen otros autovalores con
$|\lambda| = 1$, y esos términos de (25) nunca disminuyen. Los autovalores de
(20), por ejemplo, son las tres raíces cúbicas de 1: $1$, $e^{2\pi i/3}$ y
$e^{4\pi i/3}$.

## Balance detallado

En componentes, la ecuación del estado estacionario (17) es

$$
\sum_m Q_{nm} P_m^* = P_n^*.
$$

Podemos escribirla de forma más simétrica si multiplicamos el lado derecho por
$1 = \sum_m Q_{mn}$:

$$
\sum_m Q_{nm} P_m^* = \sum_m Q_{mn} P_n^*. \tag{27}
$$

Esta es una relación de **balance global**. El lado izquierdo es la probabilidad
que llega a $n$ en un paso y el derecho es la que sale. En el estado
estacionario, las dos se compensan.

Algunos sistemas cumplen una condición más fuerte. No solo son iguales las
sumas, sino también cada uno de sus términos:

$$
Q_{nm} P_m^* = Q_{mn} P_n^*. \tag{28}
$$

Esta condición se llama **balance detallado**. No todas las cadenas la cumplen.
En la cadena D, por ejemplo, se pasa de 1 a 2 pero nunca de 2 a 1. Las cadenas
que describen procesos físicos sí suelen cumplirla, porque las leyes de la
física normalmente no cambian al invertir el tiempo.

## Caminatas aleatorias en grafos

Considera este grafo. Los enlaces no tienen flechas porque se pueden recorrer en
ambos sentidos:

{{< svg src="no-dirigido.svg" alt="Grafo con cuatro nodos y enlaces sin flechas: 1 con 2, 1 con 3, 2 con 3 y 3 con 4." caption="Un grafo no dirigido con cuatro nodos." >}}

En cada paso eliges al azar uno de los enlaces del nodo en el que estás, todos
con la misma probabilidad. Desde el nodo 3, por ejemplo, vas a 1, a 2 o a 4 con
probabilidad $1/3$ cada uno.

El **grado** $d_n$ de un nodo es el número de enlaces que tiene. En este grafo,
$d_1 = 2$, $d_2 = 2$, $d_3 = 3$ y $d_4 = 1$. Si $n$ y $m$ están conectados, la
probabilidad de transición es

$$
Q_{nm} = \frac{1}{d_m}, \tag{29}
$$

y si no lo están, es cero. En ambos casos se cumple que

$$
Q_{nm} d_m = Q_{mn} d_n. \tag{30}
$$

Esta ecuación tiene la misma forma que el balance detallado (28), con

$$
P_n^* \propto d_n. \tag{31}
$$

Solo falta normalizar:

$$
P_n^* = \frac{d_n}{\sum_m d_m}. \tag{32}
$$

La probabilidad de estar en un nodo es proporcional a su grado: los nodos con
más enlaces se visitan más. En general, puedes interpretar $P_n^*$ como la
fracción promedio del tiempo que el sistema pasa en el estado $n$.

### Ejemplo: un anillo y una línea

{{< svg src="anillo.svg" alt="Arriba, seis nodos en un anillo, cada uno enlazado con sus dos vecinos. Abajo, los mismos seis nodos en una línea, sin enlace entre el 6 y el 1." caption="Seis nodos en un anillo y en una línea." >}}

En el anillo, el sistema se mueve a cualquiera de sus dos vecinos con
probabilidad $1/2$. Todos los nodos tienen grado 2, así que

$$
P_n^* = \frac{d_n}{\sum_m d_m} = \frac{2}{6 \times 2} = \frac{1}{6}. \tag{33}
$$

El sistema puede estar en cualquier nodo con la misma probabilidad. Esto se debe
a la **invariancia traslacional**: si giras el anillo, nada cambia, y entonces
las probabilidades no pueden depender de $n$.

Ahora abrimos el anillo y lo convertimos en una línea. Los grados ya no son
todos iguales:

$$
d_n = \begin{cases}
2 & \text{si } n = 2, 3, 4, 5 \\
1 & \text{si } n = 1 \text{ o } 6
\end{cases} \tag{34}
$$

La suma de los grados es $1 + 4 \times 2 + 1 = 10$, y el estado estacionario es

$$
P_n^* = \begin{cases}
2/10 & \text{si } n = 2, 3, 4, 5 \\
1/10 & \text{si } n = 1 \text{ o } 6
\end{cases} \tag{35}
$$

Es menos probable encontrar el sistema en los extremos.

El anillo tiene **condiciones de borde periódicas** y la línea tiene
**condiciones de borde abiertas**. Solo las primeras conservan la invariancia
traslacional.

Estos dos ejemplos tienen un detalle: en cada paso se cambia de un nodo par a
uno impar, o al revés. Por eso la cadena no es regular. El estado estacionario
existe y es único, y $P_n^*$ sigue siendo la fracción del tiempo que se pasa en
cada nodo, pero $\vec{p}(t)$ oscila si empiezas en un nodo fijo.

## PageRank: cómo ordenaba Google las páginas

Una búsqueda en la web tiene dos pasos. El primero es encontrar las páginas que
coinciden con lo que buscas. Eso es fácil: si buscas "chocolate", basta con
elegir las páginas que contienen esa palabra. El paso difícil es ordenarlas, es
decir, decidir cuáles son más importantes.

En los años noventa, los buscadores eran muy malos. Landi recuerda que bastaba
con escribir "chocolate" mil veces en una página para que saliera primera. Según
sus notas, AltaVista fue el primer buscador que usó la estructura de la web: una
página era importante si muchas otras la enlazaban. Pero eso no funciona bien si
los enlaces vienen de páginas malas.

La idea de Google fue contar los enlaces que recibe una página y dar más peso a
los que vienen de páginas importantes.

Larry Page y Sergey Brin inventaron el algoritmo PageRank en 1996, cuando hacían
el doctorado en Stanford. Modelaron la web como una cadena de Markov en un
grafo: los nodos son las páginas y las flechas son los enlaces. Si en el mundo
solo hubiera cuatro páginas, podríamos tener este grafo:

{{< svg src="web.svg" alt="Grafo con cuatro páginas. La 1 enlaza a la 2 y a la 3. La 2 enlaza a la 1 y a la 3. La 3 enlaza a la 4. La 4 enlaza a la 1 y a la 3." caption="Una web con cuatro páginas. Cada flecha es un enlace." >}}

La página 3 recibe tres enlaces, la 1 recibe dos, y la 2 y la 4 reciben uno cada
una.

Ahora imagina a alguien que navega al azar: en cada página hace clic en uno de
sus enlaces, todos con la misma probabilidad. Su recorrido es una cadena de
Markov con matriz de transición

$$
Q = \begin{bmatrix}
0 & 1/2 & 0 & 1/2 \\
1/2 & 0 & 0 & 0 \\
1/2 & 1/2 & 0 & 1/2 \\
0 & 0 & 1 & 0
\end{bmatrix}. \tag{36}
$$

El autovector con autovalor 1 es

$$
\vec{p}^{\,*} = \begin{bmatrix} 2/9 \\ 1/9 \\ 3/9 \\ 3/9 \end{bmatrix}. \tag{37}
$$

Las páginas 3 y 4 son las más importantes. La 4 recibe un solo enlace, pero
viene de la 3, que es importante y no enlaza a ninguna otra.

### Teletransportación

Hay un problema: algunas páginas no enlazan a ninguna otra. Son estados
absorbentes, y quien navega al azar queda atrapado en ellas.

La solución fue la **teletransportación**. En cada página se lanza una moneda
$\text{Bern}(\alpha)$:

- Si sale 1, haces clic al azar en uno de los enlaces de la página.
- Si sale 0, saltas al azar a cualquier página de la web.

La matriz de transición de este proceso es

$$
G = \alpha Q + \frac{1 - \alpha}{M} J, \tag{38}
$$

donde $M$ es el número total de páginas y $J$ es la matriz con todos sus
elementos iguales a 1:

$$
J = \begin{bmatrix}
1 & 1 & 1 & \cdots \\
1 & 1 & 1 & \cdots \\
\vdots & \vdots & \vdots & \ddots
\end{bmatrix}.
$$

El factor $1/M$ hace que $G$ siga siendo una matriz estocástica.

Si $\alpha < 1$, todos los elementos de $G$ son positivos. La cadena es entonces
irreducible y regular. Para encontrar $\vec{p}^{\,\ast}$ basta con empezar con
cualquier distribución $\vec{p}(0)$ y multiplicarla por $G$ muchas veces, porque
$G^t\,\vec{p}(0)$ converge a $\vec{p}^{\,\ast}$.

La matriz es enorme, porque hay miles de millones de páginas. Pero casi todos
los elementos de $Q$ son cero, ya que cada página enlaza a muy pocas. Una matriz
así se llama **dispersa**, y hay algoritmos muy eficientes para multiplicarla
por un vector. El término con $J$ es todavía más fácil: como las probabilidades
suman 1, solo agrega $(1 - \alpha)/M$ a cada componente.
