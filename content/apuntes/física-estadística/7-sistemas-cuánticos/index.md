---
title: "Formalismo de Gibbs para sistemas cuánticos"
description:
  "Sistemas de dos y tres niveles, el oscilador armónico cuántico, el modelo de
  Einstein, el paramagnetismo y la susceptibilidad."
lead:
  "Sistemas de dos y tres niveles, el oscilador armónico cuántico, el modelo de
  Einstein, el paramagnetismo y la susceptibilidad."
date: 2026-12-10T10:30:00-05:00
draft: false
weight: 70
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 7 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-07" >}}).

Para acompañar este capítulo, Landi recomienda el capítulo 5 de Salinas.

## De lo clásico a lo cuántico

En el [capítulo
6]({{< relref "/apuntes/física-estadística/6-formalismo-de-gibbs" >}}) vimos el
formalismo de Gibbs para sistemas clásicos. Ahora lo extendemos a los sistemas
cuánticos. La gran diferencia es que la energía de un sistema cuántico confinado
solo toma valores de una lista discreta: $E_1$, $E_2$, $E_3$, etc.

Escribimos estas energías como $E_n$, donde $n$ es un **número cuántico**. El
microestado de un sistema cuántico queda especificado por un conjunto de números
cuánticos. Veamos tres ejemplos.

**Un espín 1/2.** Tiene un número cuántico $\sigma$, que vale $+1$ o $-1$. En un
campo magnético $B$, su energía es $E_\sigma = -\mu_B B \sigma$, donde $\mu_B$
es una constante.

**Un oscilador armónico cuántico.** Tiene un número cuántico $n = 0, 1, 2, 3,
\ldots$, y sus niveles de energía son

$$
E_n = \hbar\omega \left(n + \frac{1}{2}\right). \tag{1}
$$

**El electrón de un átomo de hidrógeno.** Tiene cuatro números cuánticos:

$$
\begin{aligned}
n &= 1, 2, 3, 4, \ldots \\
\ell &= 0, 1, 2, \ldots, n-1 \\
m &= -\ell, -\ell+1, \ldots, \ell-1, \ell \\
s &= +1/2 \ \text{ o } \ -1/2
\end{aligned} \tag{2}
$$

Sin embargo, la energía solo depende de uno de ellos:

$$
E_n = \frac{E_1}{n^2}, \qquad E_1 = -13.6\ \text{eV}. \tag{3}
$$

### Estados degenerados

Cuando varios estados tienen la misma energía, se llaman **degenerados**. En el
hidrógeno, si $n = 1$, entonces $\ell = 0$ y $m = 0$, y solo queda elegir $s =
\pm 1/2$. La energía $E_1$ tiene dos estados. Con $n = 2$ hay más opciones:

| $n$ | $\ell$ | $m$  | $s$       |
| --- | ------ | ---- | --------- |
| $2$ | $0$    | $0$  | $\pm 1/2$ |
| $2$ | $1$    | $-1$ | $\pm 1/2$ |
| $2$ | $1$    | $0$  | $\pm 1/2$ |
| $2$ | $1$    | $1$  | $\pm 1/2$ |

Cada fila son dos estados, así que la energía $E_2$ tiene ocho.

### La suma sobre estados

Para pasar a los sistemas cuánticos, en lugar de integrar sobre un microestado
continuo $y$, sumamos sobre los microestados discretos $n$:

$$
P_n = \frac{e^{-\beta E_n}}{Z}, \qquad Z = \sum_n e^{-\beta E_n}. \tag{4}
$$

Aquí $n$ representa a todos los números cuánticos, y hay que sumar sobre todos.
En el átomo de hidrógeno, por ejemplo,

$$
Z = \sum_{n, \ell, m, s} e^{-\beta E_n}. \tag{5}
$$

La energía solo depende de $n$, pero sumamos sobre todos los estados. La letra
$Z$ viene justamente de _Zustandssumme_, que en alemán quiere decir "suma sobre
estados". (La ecuación (5) muestra cómo se cuentan los estados. Si quisieras
calcularla para un átomo aislado, la suma no converge, porque hay infinitos
estados con energía cercana a cero.)

El resto del formalismo no cambia:

| Clásico                                   | Cuántico                    |
| ----------------------------------------- | --------------------------- |
| $P(y) = e^{-\beta H(y)}/Z$                | $P_n = e^{-\beta E_n}/Z$    |
| $Z = \int \mathcal{D}y\, e^{-\beta H(y)}$ | $Z = \sum_n e^{-\beta E_n}$ |
| $U = \int \mathcal{D}y\, H(y) P(y)$       | $U = \sum_n E_n P_n$        |
| $C = \partial U/\partial T$               | $C = \partial U/\partial T$ |
| $F = -k_B T \ln Z$                        | $F = -k_B T \ln Z$          |

## Un sistema de dos niveles

Supongamos que un sistema solo tiene dos estados:

$$
\begin{aligned}
\text{estado fundamental } 0&: \quad E_0 = 0 \\
\text{estado excitado } 1&: \quad E_1 = \epsilon
\end{aligned} \tag{6}
$$

El cero de la energía es arbitrario, y lo elegimos para que $E_0 = 0$.

{{< svg src="dos-niveles.svg" alt="Dos líneas horizontales. La de abajo es el estado 0, con energía 0. La de arriba es el estado 1, con energía épsilon." caption="Los niveles de energía de un sistema de dos estados." >}}

La función de partición tiene dos términos:

$$
Z = e^{-\beta E_0} + e^{-\beta E_1} = 1 + e^{-\beta\epsilon}. \tag{7}
$$

Las probabilidades son

$$
\begin{aligned}
P_0 &= \frac{1}{1 + e^{-\beta\epsilon}} \\
P_1 &= \frac{e^{-\beta\epsilon}}{1 + e^{-\beta\epsilon}} = \frac{1}{e^{\beta\epsilon} + 1}
\end{aligned} \tag{8}
$$

$P_1$ es la probabilidad de encontrar el sistema en el estado excitado. Esta
función se conoce como **distribución de Fermi-Dirac**, y volverá a aparecer
cuando estudiemos los gases cuánticos.

{{< svg src="dos-niveles-probabilidad.svg" alt="Probabilidades de los dos estados en función de la temperatura. La del estado fundamental empieza en 1 y baja. La del estado excitado empieza en 0 y sube. Las dos se acercan a un medio." caption="Probabilidad de cada estado. El eje horizontal es la temperatura, medida como la energía térmica dividida entre ε." >}}

De este gráfico sale una lección muy valiosa:

$$
\text{Cuando } T \to 0, \text{ el sistema va al estado fundamental.} \tag{9}
$$

Landi pide que la recuerdes el resto de tu vida. Por eso, cuando describimos la
configuración electrónica de un átomo, ponemos los electrones en los estados de
menor energía: a temperaturas bajas, casi siempre están ahí.

En el límite opuesto, $T \to \infty$, tanto $P_0$ como $P_1$ tienden a $1/2$. A
temperatura infinita, todos los estados son igual de probables.

Además, $P_0$ siempre es mayor que $P_1$. Esto ya lo usamos al deducir la
fórmula de Gibbs, y está relacionado con la estabilidad termodinámica del
sistema.

### La energía y la capacidad calorífica

La energía media es

$$
U = \langle E_n \rangle = \sum_n E_n P_n. \tag{10}
$$

En nuestro caso, $U = E_0 P_0 + E_1 P_1$. Como $E_0 = 0$, queda

$$
U = \frac{\epsilon}{e^{\beta\epsilon} + 1}. \tag{11}
$$

Es $P_1$ multiplicada por $\epsilon$, así que el gráfico de $U$ tiene la misma
forma que el de $P_1$. La capacidad calorífica es

$$
C = \frac{\partial U}{\partial T} = -\frac{\epsilon}{(e^{\beta\epsilon} + 1)^2}\, \frac{\partial}{\partial T} e^{\epsilon/k_B T},
$$

y al derivar la exponencial obtenemos

$$
C = \frac{\epsilon^2}{k_B T^2}\, \frac{e^{\beta\epsilon}}{(e^{\beta\epsilon} + 1)^2}. \tag{12}
$$

{{< svg src="dos-niveles-calor.svg" alt="Capacidad calorífica del sistema de dos niveles. Empieza en cero, sube hasta un máximo de 0.44 cuando la energía térmica es 0.42 épsilon, y después baja hacia cero." caption="Capacidad calorífica de un sistema de dos niveles, dividida entre la constante de Boltzmann. El eje horizontal es la energía térmica dividida entre ε." >}}

La capacidad calorífica tiene un máximo cerca de $k_B T = 0.42\,\epsilon$ y
tiende a cero en los dos extremos. A temperaturas muy bajas, la energía térmica
no alcanza para excitar el sistema. A temperaturas muy altas, los dos estados ya
son casi igual de probables, y calentar más casi no cambia la energía.

La energía libre es

$$
F = -k_B T \ln Z = -k_B T \ln\left(1 + e^{-\epsilon/k_B T}\right). \tag{13}
$$

## Tres estados y el papel de la degeneración

Ahora consideremos un sistema con un estado fundamental y dos excitados, con
$\Delta < \epsilon$:

$$
\begin{aligned}
\text{estado fundamental } 0&: \quad E_0 = 0 \\
\text{estado excitado } 1&: \quad E_1 = \epsilon + \Delta \\
\text{estado excitado } 2&: \quad E_2 = \epsilon - \Delta
\end{aligned} \tag{14}
$$

{{< svg src="tres-niveles.svg" alt="Tres líneas horizontales. Abajo está el estado 0. Arriba están el estado 2, con energía épsilon menos delta, y el estado 1, con energía épsilon más delta. Una línea punteada entre los dos marca la energía épsilon." caption="Los niveles de energía de un sistema de tres estados. La línea punteada marca la energía ε." >}}

Cuando $\Delta = 0$, los estados 1 y 2 son degenerados. La función de partición
es

$$
\begin{aligned}
Z &= 1 + e^{-\beta(\epsilon + \Delta)} + e^{-\beta(\epsilon - \Delta)} \\
&= 1 + e^{-\beta\epsilon} \underbrace{\left(e^{-\beta\Delta} + e^{\beta\Delta}\right)}_{2\cosh(\beta\Delta)},
\end{aligned}
$$

es decir,

$$
Z = 1 + 2 e^{-\beta\epsilon} \cosh(\beta\Delta). \tag{15}
$$

$Z$ siempre es una suma sobre estados, nunca una suma sobre energías. Aunque
$\Delta = 0$, la suma tiene tres términos, no dos:

$$
\Delta = 0: \qquad Z = 1 + 2 e^{-\beta\epsilon}. \tag{16}
$$

Este resultado es distinto de (7). Cuando $\Delta \to 0$ no obtenemos un sistema
de dos estados. Sigue siendo un sistema de tres estados, y dos de ellos tienen
la misma energía.

## El oscilador armónico cuántico

En el curso de mecánica cuántica se demuestra que los niveles de energía de un
oscilador armónico son

$$
E_n = \hbar\omega \left(n + \frac{1}{2}\right), \qquad n = 0, 1, 2, 3, \ldots \tag{17}
$$

El estado fundamental, el de menor energía, es el de $n = 0$:

$$
E_0 = \frac{\hbar\omega}{2}. \tag{18}
$$

Esta es la **energía de punto cero**. Los niveles están igualmente espaciados:
la distancia entre dos niveles vecinos siempre es $\hbar\omega$. Esto es propio
del oscilador armónico.

{{< svg src="oscilador.svg" alt="Una parábola representa el potencial del oscilador. Dentro hay cinco líneas horizontales, de n igual a 0 hasta n igual a 4, separadas por la misma energía h barra omega." caption="Los primeros niveles del oscilador armónico cuántico." >}}

Conviene tener en mente dos modelos. El primero es la vibración de una molécula
diatómica, como $\text{O}_2$. Con muy buena aproximación, esa vibración es
armónica, y $n$ es el número de cuantos de vibración de la molécula.

El segundo son los fotones. La energía de un fotón es $E = h\nu$, y como $h =
2\pi\hbar$ y $\nu = \omega/2\pi$, también es $\hbar\omega$. Entonces la energía
de $n$ fotones es $n\hbar\omega$. Salvo por el término $\hbar\omega/2$, que solo
desplaza todas las energías, es la misma ecuación (17).

### La función de partición del oscilador

Sumamos sobre todos los niveles:

$$
\begin{aligned}
Z &= \sum_{n=0}^{\infty} e^{-\beta\hbar\omega(n + 1/2)} \\
&= e^{-\beta\hbar\omega/2} \sum_{n=0}^{\infty} x^n, \qquad x = e^{-\beta\hbar\omega}.
\end{aligned}
$$

Es una serie geométrica:

$$
\sum_{n=0}^{\infty} x^n = \frac{1}{1 - x}. \tag{19}
$$

La serie converge porque $\beta\hbar\omega > 0$, y entonces $x < 1$. Con una
temperatura negativa no convergería. El resultado es

$$
Z = \frac{e^{-\beta\hbar\omega/2}}{1 - e^{-\beta\hbar\omega}}. \tag{20}
$$

Las probabilidades de Gibbs son

$$
P_n = \frac{e^{-\beta E_n}}{Z} = \frac{1 - e^{-\beta\hbar\omega}}{e^{-\beta\hbar\omega/2}}\, e^{-\beta\hbar\omega(n + 1/2)}.
$$

El factor $e^{-\beta\hbar\omega/2}$ se cancela. Es razonable: desplazar todos
los niveles en una constante no debe cambiar las probabilidades. Queda

$$
P_n = \left(1 - e^{-\beta\hbar\omega}\right) e^{-\beta\hbar\omega n}. \tag{21}
$$

Es una **distribución geométrica**, $P_n = (1 - p)^n p$, con $p = 1 -
e^{-\beta\hbar\omega}$.

{{< svg src="ocupacion.svg" alt="Dos gráficos de barras de la probabilidad de los niveles 0 a 7. A la temperatura baja, el nivel 0 tiene 0.86 y el nivel 1 tiene 0.12. A la temperatura alta, el nivel 0 tiene 0.39 y las demás barras bajan poco a poco." caption="Probabilidad de cada nivel n del oscilador a dos temperaturas." >}}

La probabilidad del estado fundamental es $P_0 = 1 - e^{-\hbar\omega/k_B T}$,
que tiende a 1 cuando $T \to 0$. Al subir la temperatura, la probabilidad se
reparte entre más niveles, pero siempre se cumple que $P_0 > P_1 > P_2 > \ldots$
Otra vez, es la estabilidad termodinámica.

### El número medio de cuantos

La cantidad más importante de este problema es el número medio de cuantos,
$\langle n \rangle$. Con (21),

$$
\langle n \rangle = \sum_{n=0}^{\infty} n P_n = (1 - x) \sum_{n=0}^{\infty} n x^n.
$$

Esta suma sale de derivar la serie geométrica:

$$
\sum_{n=0}^{\infty} n x^n = x \frac{\partial}{\partial x} \sum_{n=0}^{\infty} x^n = x \frac{\partial}{\partial x} \frac{1}{1 - x} = \frac{x}{(1 - x)^2}.
$$

Entonces

$$
\langle n \rangle = \frac{x}{1 - x} = \frac{e^{-\beta\hbar\omega}}{1 - e^{-\beta\hbar\omega}}.
$$

Es más cómodo escribirlo así:

$$
\langle n \rangle = \frac{1}{e^{\beta\hbar\omega} - 1}. \tag{22}
$$

Esta es la **distribución de Bose-Einstein**. Compárala con la de Fermi-Dirac en
(8): solo cambia un signo. Como esperábamos, $\langle n \rangle$ tiende a cero
cuando $T \to 0$.

Veamos un caso real. En la molécula de $\text{O}_2$, $\hbar\omega/k_B$ es unos
2300 K. A temperatura ambiente, $\langle n \rangle$ es cerca de $0.0005$: casi
todas las moléculas de oxígeno del aire están en su estado fundamental de
vibración.

### La energía interna

Por linealidad,

$$
U = \langle E_n \rangle = \hbar\omega \left(\langle n \rangle + \frac{1}{2}\right) = \hbar\omega \left[\frac{1}{e^{\beta\hbar\omega} - 1} + \frac{1}{2}\right].
$$

También podemos obtenerla de la función de partición (20):

$$
\begin{aligned}
U &= -\frac{\partial}{\partial\beta} \ln Z \\
&= \frac{\partial}{\partial\beta} \left[\frac{\beta\hbar\omega}{2} + \ln\left(1 - e^{-\beta\hbar\omega}\right)\right] \\
&= \frac{\hbar\omega}{2} + \frac{\hbar\omega\, e^{-\beta\hbar\omega}}{1 - e^{-\beta\hbar\omega}}.
\end{aligned}
$$

Hay una forma más compacta de escribir este resultado. Sumamos los dos términos
y sacamos un factor $e^{\beta\hbar\omega/2}$ del numerador y del denominador:

$$
\begin{aligned}
U &= \frac{\hbar\omega}{2} \left[\frac{e^{\beta\hbar\omega} + 1}{e^{\beta\hbar\omega} - 1}\right] \\
&= \frac{\hbar\omega}{2} \left[\frac{e^{\beta\hbar\omega/2} + e^{-\beta\hbar\omega/2}}{e^{\beta\hbar\omega/2} - e^{-\beta\hbar\omega/2}}\right].
\end{aligned}
$$

Lo que está entre corchetes es una cotangente hiperbólica:

$$
\coth(x) = \frac{e^x + e^{-x}}{e^x - e^{-x}}.
$$

Por lo tanto,

$$
U = \hbar\omega \left(\langle n \rangle + \frac{1}{2}\right) = \frac{\hbar\omega}{2} \coth\left(\frac{\beta\hbar\omega}{2}\right). \tag{23}
$$

{{< svg src="energia.svg" alt="Energía interna del oscilador en función de la temperatura. La curva cuántica empieza plana en un medio y después sube. La recta clásica empieza en cero. Las dos se juntan a temperaturas altas." caption="Energía interna del oscilador cuántico y del clásico. Los dos ejes están en unidades de ħω: el vertical es U, y el horizontal es la energía térmica." >}}

Cuando $T \to 0$, la energía tiende a la del estado fundamental,
$\hbar\omega/2$. Veamos qué pasa a temperaturas altas. En ese caso
$\hbar\omega/k_B T \ll 1$, y podemos usar el primer término de la expansión de
la cotangente hiperbólica, $\coth(x) \simeq 1/x$. La ecuación (23) da

$$
U \simeq \frac{\hbar\omega}{2}\, \frac{2 k_B T}{\hbar\omega} = k_B T. \tag{24}
$$

Es el resultado del oscilador armónico clásico. La conclusión vale en general:
**a temperaturas altas, los resultados cuánticos se acercan a los clásicos**.

## El calor específico y el modelo de Einstein

La capacidad calorífica del oscilador sale de (23). El término $\hbar\omega/2$
es constante y no contribuye:

$$
\begin{aligned}
C = \frac{\partial U}{\partial T} &= -\frac{1}{k_B T^2}\, \frac{\partial U}{\partial\beta} \\
&= -\frac{1}{k_B T^2}\, \frac{\partial}{\partial\beta} \left[\frac{\hbar\omega}{e^{\beta\hbar\omega} - 1}\right] \\
&= \frac{\hbar\omega}{k_B T^2}\, \frac{\hbar\omega\, e^{\beta\hbar\omega}}{(e^{\beta\hbar\omega} - 1)^2}.
\end{aligned}
$$

Entonces

$$
C = k_B \left(\frac{\hbar\omega}{k_B T}\right)^2 \frac{e^{\beta\hbar\omega}}{(e^{\beta\hbar\omega} - 1)^2}. \tag{25}
$$

A temperaturas altas tiende al resultado clásico, $C = k_B$. A temperaturas
bajas tiende a cero.

En el capítulo 6 tratamos un sólido de $N$ átomos como $3N$ osciladores
independientes. Con osciladores clásicos obtuvimos la ley de Dulong y Petit:

$$
C = 3N k_B. \tag{26}
$$

Esa ley solo vale a temperaturas altas. Einstein propuso usar el resultado
cuántico (25) para cada oscilador:

$$
C = 3N k_B \left(\frac{\hbar\omega}{k_B T}\right)^2 \frac{e^{\beta\hbar\omega}}{(e^{\beta\hbar\omega} - 1)^2}. \tag{27}
$$

Este es el **modelo de Einstein**. Su único parámetro libre es $\omega$, que
depende del material.

{{< svg src="einstein.svg" alt="Capacidad calorífica en el modelo de Einstein, dividida entre el valor de Dulong y Petit. Empieza en cero, sube con forma de S, vale 0.72 cuando la energía térmica es la mitad de h barra omega, y se acerca a 1." caption="Capacidad calorífica de un sólido en el modelo de Einstein, dividida entre el valor de Dulong y Petit. El eje horizontal es la energía térmica dividida entre ħω." >}}

El modelo reproduce la ley de Dulong y Petit a temperaturas altas y explica por
qué el calor específico cae al enfriar el sólido. Es un gran avance, pero tiene
un defecto: a temperaturas bajas predice que $C$ cae de forma exponencial, y los
experimentos muestran que $C \sim T^3$. El **modelo de Debye** corrige este
problema. En lugar de una sola frecuencia, considera que las ondas elásticas del
sólido tienen muchas, desde valores casi nulos hasta un máximo.

## Una cadena de Markov para el oscilador

Si el oscilador es una molécula diatómica, el baño térmico puede ser el campo
electromagnético. A veces la molécula absorbe un fotón y sube de $n$ a $n + 1$.
Otras veces emite un fotón y baja de $n$ a $n - 1$. Mientras está en contacto
con el campo, su estado cuántico salta de un nivel a otro: es un proceso de
Markov.

{{< svg src="transiciones.svg" alt="Tres niveles de energía: n menos 1, n y n más 1. Entre niveles vecinos hay una flecha hacia arriba, cuando la molécula absorbe un fotón, y una hacia abajo, cuando lo emite." caption="La molécula solo salta entre niveles vecinos." >}}

El proceso ocurre en tiempo continuo, pero podemos aproximarlo con pasos de
tiempo discretos y cortos. Como solo hay transiciones entre niveles vecinos, la
[cadena de
Markov]({{< relref "/apuntes/física-estadística/5-cadenas-de-markov" >}}) es

$$
\begin{aligned}
P_n(t+1) = {} & \underbrace{Q_{n,n+1} P_{n+1}(t)}_{\text{emite un fotón}} \\
& {} + \underbrace{Q_{n,n-1} P_{n-1}(t)}_{\text{absorbe un fotón}} \\
& {} + \underbrace{Q_{n,n} P_n(t)}_{\text{no pasa nada}}.
\end{aligned} \tag{28}
$$

Recuerda que $Q_{n,m}$ es la probabilidad de pasar de $m$ a $n$. Con mecánica
cuántica se demuestra que

$$
Q_{n,n+1} = \gamma\, \frac{e^{\beta\hbar\omega}}{e^{\beta\hbar\omega} - 1}\, (n + 1), \tag{29}
$$

$$
Q_{n,n-1} = \gamma\, \frac{n}{e^{\beta\hbar\omega} - 1}, \tag{30}
$$

donde $\gamma$ es una constante que fija la escala de tiempo.

Para entender estas fórmulas, mira primero la emisión: la probabilidad de bajar
de $n + 1$ a $n$ es proporcional a $n + 1$. Cuanto más arriba está la molécula,
más probable es que emita un fotón.

Ahora veamos el límite $T \to 0$. Conviene definir

$$
N = \frac{1}{e^{\beta\hbar\omega} - 1}. \tag{31}
$$

Es la misma fórmula de $\langle n \rangle$ en (22), pero aquí $N$ no es el valor
medio actual de la molécula. Es el que tendría en equilibrio térmico. Además,

$$
N + 1 = \frac{1 + e^{\beta\hbar\omega} - 1}{e^{\beta\hbar\omega} - 1} = \frac{e^{\beta\hbar\omega}}{e^{\beta\hbar\omega} - 1}. \tag{32}
$$

Así, (29) y (30) quedan

$$
\begin{aligned}
Q_{n,n+1} &= \gamma (N + 1)(n + 1) \\
Q_{n,n-1} &= \gamma N n
\end{aligned} \tag{33}
$$

Cuando $T \to 0$, ya vimos que $N \to 0$. Entonces

$$
T = 0: \qquad Q_{n,n+1} = \gamma (n + 1), \qquad Q_{n,n-1} = 0. \tag{34}
$$

A temperatura cero, la molécula no absorbe fotones, solo los emite. Con el
tiempo baja de nivel en nivel hasta quedarse en el estado fundamental.

### El balance detallado

Por último, comprobemos que esta cadena cumple el balance detallado:

$$
Q_{n,n+1} P_{n+1}^{\text{eq}} = Q_{n+1,n} P_n^{\text{eq}}, \tag{35}
$$

donde $P_n^{\text{eq}}$ es la distribución de Gibbs (21). Para obtener
$Q_{n+1,n}$, cambiamos $n$ por $n + 1$ en (30):

$$
Q_{n+1,n} = \gamma\, \frac{n + 1}{e^{\beta\hbar\omega} - 1}.
$$

Al dividir (29) entre esta expresión, casi todo se cancela:

$$
\frac{Q_{n,n+1}}{Q_{n+1,n}} = e^{\beta\hbar\omega}.
$$

Por otro lado,

$$
\frac{P_n^{\text{eq}}}{P_{n+1}^{\text{eq}}} = \frac{e^{-\beta\hbar\omega n}}{e^{-\beta\hbar\omega(n+1)}} = e^{\beta\hbar\omega}.
$$

Los dos cocientes son iguales, así que (35) se cumple. El balance detallado es
una propiedad muy física: la mayoría de los sistemas físicos en equilibrio la
cumple.

## El paramagnetismo de un espín 1/2

Una partícula como el electrón tiene una propiedad intrínseca que se llama
**espín**, con dos estados posibles, "arriba" y "abajo". Hay varias formas de
escribirlos:

$$
\begin{aligned}
\text{arriba}&: \quad \sigma = +1 \ \text{ o } \ S = +1/2 \ \text{ o } \uparrow \\
\text{abajo}&: \quad \sigma = -1 \ \text{ o } \ S = -1/2 \ \text{ o } \downarrow
\end{aligned} \tag{36}
$$

Usaremos $\sigma$, porque no lleva el factor $1/2$. Los espines interactúan con
el campo magnético, y la energía de esa interacción es

$$
E_\sigma = -\mu_B B \sigma, \tag{37}
$$

donde $\mu_B$ es el **magnetón de Bohr**:

$$
\begin{aligned}
\mu_B = \frac{e\hbar}{2m_e} &= 5.788 \times 10^{-5}\ \text{eV/T} \\
&= 9.274 \times 10^{-24}\ \text{J/T}.
\end{aligned} \tag{38}
$$

Los dos estados tienen energías

$$
\begin{aligned}
\sigma = +1&: \quad E_+ = -\mu_B B \\
\sigma = -1&: \quad E_- = \mu_B B
\end{aligned} \tag{39}
$$

Si $B > 0$, el estado fundamental es $\sigma = +1$. El campo tiende a
**alinear** el espín en su misma dirección. Pero si $T \neq 0$, hay cierta
probabilidad de encontrarlo en $\sigma = -1$.

Si prefieres, puedes usar el campo $H$ en lugar de $B$:

$$
B = \mu_0 H, \qquad \mu_0 = 4\pi \times 10^{-7}\ \text{T m/A}. \tag{40}
$$

En cualquier caso, se suele escribir (37) como

$$
E_\sigma = -h\sigma, \qquad h = \mu_B B. \tag{41}
$$

Aquí $h$ es una energía, no la constante de Planck. La función de partición es

$$
Z = \sum_{\sigma = \pm 1} e^{-\beta E_\sigma} = e^{\beta h} + e^{-\beta h} = 2\cosh(\beta h). \tag{42}
$$

### La magnetización

La **magnetización** es el valor medio de $\sigma$:

$$
\langle \sigma \rangle = \sum_\sigma \sigma P_\sigma = \frac{e^{\beta h} - e^{-\beta h}}{2\cosh(\beta h)} = \frac{2\sinh(\beta h)}{2\cosh(\beta h)},
$$

es decir,

$$
\langle \sigma \rangle = \tanh(\beta h). \tag{43}
$$

{{< svg src="magnetizacion.svg" alt="Magnetización en función de beta h. Es una curva con forma de S que va de menos 1 a 1 y pasa por el origen. Una recta punteada coincide con ella cerca del origen." caption="Magnetización de un espín 1/2. Cerca del origen, la curva se confunde con una recta." >}}

Cuando el campo es muy intenso o la temperatura tiende a cero, $\langle \sigma
\rangle$ tiende a $\pm 1$. Es el estado de magnetización completa.

Miremos esto con más cuidado. Con todas las constantes físicas, (43) queda

$$
\langle \sigma \rangle = \tanh\left(\frac{\mu_B B}{k_B T}\right). \tag{44}
$$

El cociente de las dos constantes es

$$
\frac{\mu_B}{k_B} = \frac{9.274 \times 10^{-24}\ \text{J/T}}{1.381 \times 10^{-23}\ \text{J/K}} \simeq 0.672\ \text{K/T}.
$$

La tangente hiperbólica se aparta claramente de una recta cuando $\mu_B B/k_B T
\simeq 1$. A 300 K, eso exige un campo de unos 450 T. ¡Es enorme! En un
laboratorio ya cuesta llegar a 10 T.

Por eso, a temperatura ambiente, $\mu_B B/k_B T \ll 1$, y podemos usar

$$
\tanh(x) \simeq x. \tag{45}
$$

El resultado es

$$
\langle \sigma \rangle \simeq \frac{\mu_B B}{k_B T}. \tag{46}
$$

Esto es tan común que mucha gente asocia la palabra "paramagnetismo" con una
magnetización proporcional a $B$. Para ver que la curva se aparta de la recta
hay que bajar mucho la temperatura. A 1 K ya se nota con campos del orden de 0.5
T, donde la diferencia es de un 4 %.

### La ley de Curie

Lo que se mide en un experimento es $\mu_B \langle \sigma \rangle$. Si hay $N$
espines independientes, la magnetización total es

$$
M = N \mu_B \langle \sigma \rangle \simeq \frac{N \mu_B^2 B}{k_B T}. \tag{47}
$$

La **susceptibilidad** se define como

$$
\chi = \frac{\partial M}{\partial B}. \tag{48}
$$

Entonces

$$
\chi = \frac{N \mu_B^2}{k_B T} = \frac{C}{T}. \tag{49}
$$

La susceptibilidad es inversamente proporcional a la temperatura. Esta es la
**ley de Curie**, y $C = N\mu_B^2/k_B$ es la **constante de Curie**. No la
confundas con la capacidad calorífica, que usa la misma letra.

## La susceptibilidad de un sistema de espines

Ahora consideremos $N$ partículas de espín 1/2, cada una con su variable
$\sigma_i = \pm 1$. Supongamos que la energía es

$$
E(\sigma_1, \ldots, \sigma_N) = -\mu_B B \sum_{i=1}^{N} \sigma_i + V(\sigma_1, \ldots, \sigma_N), \tag{50}
$$

donde $V$ describe alguna interacción entre los espines. La función de partición
es

$$
Z = \sum_{\sigma_1, \ldots, \sigma_N} e^{-\beta E(\sigma_1, \ldots, \sigma_N)}. \tag{51}
$$

Si los espines interactúan, esta suma no se puede separar en un producto de
términos independientes. Más adelante veremos un ejemplo, el modelo de Ising.

Queremos calcular la magnetización, que es el valor medio de una variable
aleatoria $\mathcal{M}$:

$$
M = \langle \mathcal{M} \rangle, \qquad \mathcal{M} = \mu_B \sum_{i=1}^{N} \sigma_i. \tag{52}
$$

Con esta variable, la energía (50) queda

$$
E(\sigma_1, \ldots, \sigma_N) = -B\mathcal{M} + V. \tag{53}
$$

### La magnetización a partir de la energía libre

Derivamos $Z$ con respecto a $B$:

$$
\begin{aligned}
\frac{\partial Z}{\partial B} &= \frac{\partial}{\partial B} \sum_{\sigma_1, \ldots, \sigma_N} e^{\beta B \mathcal{M} - \beta V} \\
&= \sum_{\sigma_1, \ldots, \sigma_N} \beta \mathcal{M}\, e^{\beta B \mathcal{M} - \beta V}.
\end{aligned}
$$

Al dividir entre $Z$ aparece un valor medio:

$$
\frac{1}{Z}\, \frac{\partial Z}{\partial B} = \beta \sum_{\sigma_1, \ldots, \sigma_N} \mathcal{M}\, \frac{e^{-\beta E}}{Z} = \beta \langle \mathcal{M} \rangle.
$$

El lado izquierdo es la derivada de $\ln Z$. Como $F = -k_B T \ln Z$, concluimos
que

$$
M = -\frac{\partial F}{\partial B}. \tag{54}
$$

Esta fórmula es bastante general. La susceptibilidad es la segunda derivada:

$$
\chi = \frac{\partial M}{\partial B} = -\frac{\partial^2 F}{\partial B^2}. \tag{55}
$$

### La susceptibilidad es una varianza

También podemos hacer la derivada de forma explícita. Con $Z' = \partial
Z/\partial B$,

$$
\chi = k_B T\, \frac{\partial^2}{\partial B^2} \ln Z = k_B T \left[\frac{Z''}{Z} - \left(\frac{Z'}{Z}\right)^2\right].
$$

Ya vimos que $Z'/Z = \beta \langle \mathcal{M} \rangle$. Al derivar otra vez
sale otro factor $\beta\mathcal{M}$, y $Z''/Z = \beta^2 \langle \mathcal{M}^2
\rangle$. Por lo tanto,

$$
\chi = \frac{1}{k_B T} \left[\langle \mathcal{M}^2 \rangle - \langle \mathcal{M} \rangle^2\right]. \tag{56}
$$

En el capítulo 6 vimos que la capacidad calorífica mide la varianza de la
energía. Ahora vemos que la susceptibilidad mide la varianza de $\mathcal{M}$.

Esta ecuación tiene una ventaja: permite calcular $\chi$ con $B = 0$, sin
resolver antes el problema con campo, aunque $\chi$ se defina como una derivada
con respecto a $B$.

### Con y sin interacciones

Landi insiste en que recuerdes este punto. Si $V = 0$, los espines no
interactúan, y las variables $\sigma_i$ son estadísticamente independientes. En
ese caso, la varianza de la suma es la suma de las varianzas:

$$
\chi = \frac{\mu_B^2}{k_B T} \sum_{i=1}^{N} \left[\langle \sigma_i^2 \rangle - \langle \sigma_i \rangle^2\right]. \tag{57}
$$

Esto solo se puede hacer cuando $V = 0$. Si hay interacciones, los espines en
general dejan de ser independientes, y hay que incluir las covarianzas:

$$
\text{Var}\left(\sum_{i=1}^{N} \sigma_i\right) = \sum_{i=1}^{N} \text{Var}(\sigma_i) + \sum_{i \neq j} \text{Cov}(\sigma_i, \sigma_j). \tag{58}
$$

Para terminar, recuperemos la ley de Curie. Sin interacciones y con $B = 0$,
$\langle \sigma_i \rangle = 0$. Además, como $\sigma_i = \pm 1$, siempre se
cumple que $\sigma_i^2 = 1$. La ecuación (57) da

$$
\chi = \frac{\mu_B^2}{k_B T} \sum_{i=1}^{N} 1 = \frac{N \mu_B^2}{k_B T}, \tag{59}
$$

que es la ecuación (49).
