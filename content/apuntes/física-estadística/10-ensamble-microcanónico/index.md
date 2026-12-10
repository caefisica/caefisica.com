---
title: "El ensamble microcanónico"
description:
  "La mecánica estadística de un sistema aislado: la multiplicidad, la entropía
  de Boltzmann, el origen de la temperatura y las temperaturas negativas."
lead:
  "La mecánica estadística de un sistema aislado: la multiplicidad, la entropía
  de Boltzmann, el origen de la temperatura y las temperaturas negativas."
date: 2026-12-10T11:40:00-05:00
draft: false
weight: 100
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 10 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-10" >}}).

Hasta ahora usaste el **ensamble canónico**. El sistema puede tener cualquier
tamaño, pero siempre está en contacto con un baño térmico muy grande. La
probabilidad de cada estado es la de Gibbs, $P = e^{-\beta E}/Z$.

En el **ensamble microcanónico** no hay baño. El sistema es muy grande y está
completamente aislado. La fórmula central es $S = k_B \ln \Omega$, donde
$\Omega$ cuenta microestados.

El ensamble microcanónico ayuda a entender qué son la entropía y la temperatura.
Para resolver problemas, en cambio, es muy incómodo. Landi recomienda los
capítulos 2 y 4 de Salinas y el capítulo 1 de Landau.

## El método de Laplace

Antes de empezar necesitas una herramienta para aproximar integrales de la forma

$$
I = \int_{-\infty}^{\infty} dx\, e^{N f(x)}. \tag{1}
$$

Aquí $f(x)$ es una función con un máximo en $x_0$, y $N$ es un número muy
grande, quizás $10^{23}$.

La exponencial exagera el máximo. Su posición no cambia, pero el pico se vuelve
cada vez más angosto cuando $N$ crece.

{{< svg src="laplace.svg" alt="Tres curvas con su máximo en x igual a 1. La de N igual a 1 es muy ancha, la de N igual a 10 es más angosta y la de N igual a 100 es un pico fino." caption="La exponencial de N f(x) para f(x) = ln x − x. Cada curva está dividida por su valor máximo." >}}

Como solo importa lo que pasa cerca de $x_0$, desarrolla $f(x)$ en serie de
Taylor alrededor de ese punto:

$$
\begin{aligned}
f(x) \simeq {} & f(x_0) + \underbrace{f'(x_0)(x - x_0)}_{0} \\
& {} + \frac{f''(x_0)}{2!}(x - x_0)^2 + \ldots
\end{aligned} \tag{2}
$$

En un máximo, $f'(x_0) = 0$ y $f''(x_0) < 0$. Entonces

$$
I \simeq e^{N f(x_0)} \int_{-\infty}^{\infty} dx\, e^{-a(x - x_0)^2}, \qquad
a = \frac{N |f''(x_0)|}{2}.
$$

Es una integral gaussiana, que vale $\sqrt{\pi/a}$. El resultado es el **método
de Laplace**:

$$
\boxed{\int_{-\infty}^{\infty} e^{N f(x)}\, dx \simeq e^{N f(x_0)}
\sqrt{\frac{2\pi}{N |f''(x_0)|}}} \tag{3}
$$

Algunas observaciones:

- Los límites no tienen que ser $-\infty$ e $\infty$. Basta con que el máximo
  esté dentro del intervalo.
- Si $f(x)$ tiene varios máximos, domina el más alto.
- Si dos o más máximos tienen la misma altura, suma la contribución de cada uno.
- Lo importante de (3) es la exponencial. El otro factor es una corrección
  pequeña en el logaritmo de $I$. Si tienes prisa, usa solo

$$
\int_{-\infty}^{\infty} dx\, e^{N f(x)} \simeq e^{N f(x_0)}. \tag{4}
$$

{{< svg src="dos-maximos.svg" alt="La función f tiene un máximo alto cerca de x igual a menos 1.6 y otro bajo cerca de 2.6. La exponencial de 10 f solo muestra el pico alto." caption="Una función con dos máximos, f(x) = (x − 1)² exp(−x²/4), y la exponencial de 10 f(x). Cada curva está dividida por su valor máximo. El segundo pico desaparece." >}}

El método también se extiende a integrales en el plano complejo. Ahí se llama
**método del punto de silla**. El **método de la fase estacionaria** se parece,
pero se basa en otro principio.

### Otra vez la fórmula de Stirling

En el [capítulo 9]({{< relref "/apuntes/física-estadística/9-gas-ideal" >}})
obtuviste la fórmula de Stirling con una suma de Riemann. Con el método de
Laplace sale además la primera corrección. Escribe $N!$ con la función gamma:

$$
N! = \int_0^\infty dx\, x^N e^{-x} = \int_0^\infty dx\, e^{-x + N \ln x} \tag{5}
$$

$$
= \int_0^\infty dx\, \exp\left\{N\left(\ln x - \frac{x}{N}\right)\right\}. \tag{6}
$$

Tiene la forma (1) con $f(x) = \ln x - x/N$. El máximo está donde

$$
f'(x) = \frac{1}{x} - \frac{1}{N} = 0 \quad\Rightarrow\quad x_0 = N.
$$

En ese punto $f(x_0) = \ln N - 1$ y $|f''(x_0)| = 1/N^2$. La ecuación (3) da

$$
N! \simeq (2\pi N)^{1/2}\, e^{N(\ln N - 1)}, \tag{7}
$$

o bien

$$
\boxed{\ln N! \simeq N \ln N - N + \frac{1}{2} \ln(2\pi N)} \tag{8}
$$

Para $N = 10$, el valor exacto de $\ln N!$ es $15.104$. Los dos primeros
términos dan $13.026$, y los tres juntos dan $15.096$. Cuando $N$ es muy grande,
el último término es insignificante frente a los otros dos.

## La multiplicidad

Considera un sistema **aislado**, como un gas en un cilindro que no intercambia
nada con el exterior. El sistema es macroscópico y lo bastante caótico para ser
ergódico: con el tiempo pasa por todos los estados que su energía permite. En un
gas, de eso se encargan los choques entre las moléculas.

La cantidad central es la **multiplicidad**:

$$
\begin{aligned}
\Omega(E) \;=\; & \text{número de microestados que} \\
& \text{corresponden a un macroestado}
\end{aligned} \tag{9}
$$

Aquí el **macroestado** es un valor de la energía $E$.

### Ejemplo: partículas con dos estados

Tienes $N$ partículas. Cada una puede tener energía $E_0 = 0$ o $E_1 =
\epsilon$. ¿De cuántas formas puede el sistema tener una energía total $E$? Ese
número es $\Omega(E)$.

Si $N_1$ partículas tienen energía $\epsilon$, las otras $N_0 = N - N_1$ tienen
energía cero. La energía total es un múltiplo de $\epsilon$:

$$
E = N_0 E_0 + N_1 E_1 = N_1 \epsilon. \tag{10}
$$

Para tener una energía $E$, deben estar excitadas $N_1 = E/\epsilon$ partículas.
Solo queda contar de cuántas formas puedes elegir $N_1$ partículas entre $N$:

$$
\Omega(E) = \binom{N}{N_1} = \frac{N!}{N_1{}!\,(N - N_1)!}, \tag{11}
$$

es decir,

$$
\Omega(E) = \frac{N!}{\left(\frac{E}{\epsilon}\right)!\,\left(N -
\frac{E}{\epsilon}\right)!}. \tag{12}
$$

Por ejemplo, con $N = 4$ las energías $0$, $\epsilon$, $2\epsilon$, $3\epsilon$
y $4\epsilon$ tienen multiplicidades $1$, $4$, $6$, $4$ y $1$.

## El postulado fundamental

Toda la mecánica estadística del equilibrio se apoya en el postulado de igual
probabilidad a priori:

$$
\boxed{\begin{aligned}
&\text{En equilibrio térmico, todos los estados con} \\
&\text{la misma energía son igual de probables.}
\end{aligned}} \tag{13}
$$

Ya lo usaste en el [capítulo
6]({{< relref "/apuntes/física-estadística/6-formalismo-de-gibbs" >}}) para
deducir la fórmula de Gibbs. Ahora vas a aplicarlo a un sistema aislado.

Si preparas el sistema con una energía $E$, esa energía no cambia, porque no
entra calor ni se hace trabajo. En el equilibrio, los $\Omega(E)$ estados con
esa energía son igual de probables. Como las probabilidades suman 1, cada una
vale $1/\Omega(E)$:

$$
P_n = \begin{cases}
\dfrac{1}{\Omega(E)} & \text{si } E_n = E \\
0 & \text{en otro caso}
\end{cases} \tag{14}
$$

### La entropía de Boltzmann

Ahora calcula la entropía. En la suma solo cuentan los $\Omega$ estados con
energía $E$, y todos los términos son iguales:

$$
\begin{aligned}
S &= -k_B \sum_n P_n \ln P_n \\
&= -k_B\, \Omega \cdot \frac{1}{\Omega} \ln\left(\frac{1}{\Omega}\right).
\end{aligned}
$$

Por lo tanto,

$$
\boxed{S = k_B \ln \Omega} \tag{15}
$$

La entropía mide cuántos microestados tiene el macroestado. Es la **fórmula de
Boltzmann**, que está grabada en su tumba, en Viena.

Fíjate en que aquí $S$ es una función de la energía. La temperatura todavía no
aparece.

### La entropía de las partículas con dos estados

Usa la multiplicidad (11) y la fórmula de Stirling $\ln N! \simeq N \ln N - N$.
Los términos lineales se cancelan y queda

$$
\begin{aligned}
\frac{S}{k_B} &\simeq N \ln N - N_1 \ln N_1 \\
&\quad {} - (N - N_1) \ln(N - N_1) \\
&= N \ln\left(\frac{N}{N - N_1}\right) - N_1 \ln\left(\frac{N_1}{N -
N_1}\right).
\end{aligned}
$$

Con $N_1 = E/\epsilon$,

$$
\begin{aligned}
S(E, N) = k_B \Bigl\{ & N \ln\left(\frac{N}{N - E/\epsilon}\right) \\
& {} - \frac{E}{\epsilon} \ln\left(\frac{E/\epsilon}{N - E/\epsilon}\right)
\Bigr\}.
\end{aligned} \tag{16}
$$

Define $u = E/(N\epsilon)$, la fracción de partículas excitadas. La entropía por
partícula depende solo de $u$:

$$
\boxed{s = \frac{S}{N} = -k_B \ln(1 - u) - k_B u \ln\left(\frac{u}{1 -
u}\right)} \tag{17}
$$

Entonces la entropía es **extensiva**: si duplicas $N$ y $E$, $u$ no cambia y
$S$ se duplica.

La fracción $u$ va de cero a uno:

$$
0 \leq u \leq 1, \qquad 0 \leq E \leq N\epsilon. \tag{18}
$$

En $u = 0$ todas las partículas están en el estado fundamental. En $u = 1$ todas
están excitadas. En cada uno de esos extremos hay un solo microestado, y la
entropía es cero.

{{< svg src="entropia-dos-estados.svg" alt="Entropía por partícula en función de u. Vale cero en u igual a 0 y en u igual a 1, y tiene un máximo igual al logaritmo natural de 2 en u igual a 0.5." caption="Entropía por partícula. El máximo está en u = 0.5, con la mitad de las partículas excitadas." >}}

## Otra deducción de la fórmula de Gibbs

La fórmula de Gibbs también sale del postulado (13). Mira una parte pequeña del
sistema grande. Llama $S$ a esa parte y **reservorio** $R$ a todo lo demás. No
confundas este $S$ con la entropía, que siempre aparece como función de la
energía.

{{< svg src="reservorio.svg" alt="Una caja grande, el reservorio R, con energía E menos épsilon n. Dentro hay un círculo pequeño, el subsistema S, con energía épsilon n." caption="Un subsistema pequeño dentro de un sistema aislado." >}}

¿Cuál es la probabilidad $P_n$ de que el subsistema esté en un estado con
energía $\epsilon_n$? Como es muy pequeño, puedes suponer que es
estadísticamente independiente del reservorio:

$$
\underbrace{P_{S+R}}_{1/\Omega(E)} \simeq
\underbrace{P_R}_{1/\Omega_R(E - \epsilon_n)}\; \underbrace{P_S}_{P_n}
$$

La energía total es $E$. Si el subsistema tiene $\epsilon_n$, al reservorio le
queda $E - \epsilon_n$. Sus $\Omega_R(E - \epsilon_n)$ estados son igual de
probables. Despeja $P_n$:

$$
P_n = \frac{\Omega_R(E - \epsilon_n)}{\Omega(E)}. \tag{19}
$$

El reservorio es casi todo el sistema, así que puedes escribir $\Omega_R = c\,
\Omega$, donde $c$ es una constante. Con la fórmula de Boltzmann,

$$
\begin{aligned}
P_n &= c\, \frac{\Omega(E - \epsilon_n)}{\Omega(E)} \\
&= c \exp\left\{\frac{S(E - \epsilon_n) - S(E)}{k_B}\right\}.
\end{aligned}
$$

Como $\epsilon_n$ es mucho menor que $E$, basta el primer orden de la serie de
Taylor:

$$
S(E - \epsilon_n) \simeq S(E) - \frac{\partial S}{\partial E}\, \epsilon_n.
$$

Entonces

$$
P_n = c \exp\left\{-\frac{1}{k_B} \left(\frac{\partial S}{\partial E}\right)
\epsilon_n\right\}. \tag{20}
$$

Es la fórmula de Gibbs si defines

$$
\beta = \frac{1}{k_B} \frac{\partial S}{\partial E}. \tag{21}
$$

La constante $c$ sale de que las probabilidades suman 1, así que $c = 1/Z$:

$$
\boxed{P_n = \frac{e^{-\beta \epsilon_n}}{Z}} \tag{22}
$$

### Qué es la temperatura

En la ecuación (21), $\beta$ es una propiedad del reservorio. Eso da una
definición microscópica de la temperatura:

$$
\boxed{\frac{1}{T} = \frac{\partial S}{\partial E} = k_B
\frac{\partial}{\partial E} \ln \Omega(E)} \tag{23}
$$

La inversa de la temperatura mide cuánto crece $\ln \Omega$ cuando agregas un
poco de energía. En un sistema frío, un poco de energía abre muchos microestados
nuevos. En uno caliente, la misma energía cambia poco la cuenta.

### Ejemplo: la temperatura de las partículas con dos estados

Deriva la entropía (17). Como $E = N\epsilon u$ y $S = Ns$,

$$
\begin{aligned}
\frac{\partial S}{\partial E} &= \frac{1}{\epsilon} \frac{\partial s}{\partial
u} \\
&= \frac{k_B}{\epsilon} \left[\frac{1}{1 - u} - \frac{u}{u(1 - u)} -
\ln\left(\frac{u}{1 - u}\right)\right].
\end{aligned}
$$

Los dos primeros términos se cancelan:

$$
\frac{1}{T} = -\frac{k_B}{\epsilon} \ln\left(\frac{u}{1 - u}\right)
\quad\Rightarrow\quad \frac{u}{1 - u} = e^{-\beta\epsilon}.
$$

Al despejar $u$ obtienes la energía por partícula:

$$
\frac{E}{N} = \epsilon u = \frac{\epsilon}{e^{\beta\epsilon} + 1}.
$$

Compara con el ensamble canónico. La función de partición de una partícula es
$Z_1 = 1 + e^{-\beta\epsilon}$, y su energía media es

$$
-\frac{\partial}{\partial\beta} \ln Z_1 = \frac{\epsilon\,
e^{-\beta\epsilon}}{1 + e^{-\beta\epsilon}} =
\frac{\epsilon}{e^{\beta\epsilon} + 1}.
$$

El resultado es el mismo.

## La segunda ley de la termodinámica

En un sistema aislado, la segunda ley se puede enunciar así:

$$
\boxed{\begin{aligned}
&\text{Un sistema que evoluciona aislado tiende al} \\
&\text{macroestado de mayor multiplicidad, que} \\
&\text{es también el de mayor entropía.}
\end{aligned}} \tag{24}
$$

Para ver cómo funciona, considera dos sistemas separados por una pared que deja
pasar el calor.

{{< svg src="contacto.svg" alt="Una caja cerrada dividida por una pared. El lado izquierdo tiene energía E1 y el derecho E2. Una flecha doble cruza la pared." caption="Dos sistemas que intercambian calor. El conjunto está aislado." >}}

La energía total $E = E_1 + E_2$ es fija, pero las partes intercambian calor
hasta llegar al equilibrio. Cada microestado del primer sistema se puede
combinar con cada uno del segundo, así que las multiplicidades se multiplican:

$$
\Omega(E, E_1) = \Omega_1(E_1)\, \Omega_2(E - E_1). \tag{25}
$$

Como $E$ es fija, lo único que puede cambiar es $E_1$. Según la segunda ley, el
equilibrio está en el valor de $E_1$ que hace máxima la multiplicidad.

El logaritmo es una función creciente, de modo que puedes buscar el máximo de la
entropía:

$$
\begin{aligned}
S(E, E_1) &= k_B \ln \Omega(E, E_1) \\
&= S_1(E_1) + S_2(E - E_1).
\end{aligned} \tag{26}
$$

Deriva con respecto a $E_1$. En el segundo término, $E_2 = E - E_1$ baja cuando
$E_1$ sube, y por eso aparece un signo menos. El máximo está donde

$$
\frac{\partial S_1}{\partial E_1} - \frac{\partial S_2}{\partial E_2} = 0.
\tag{27}
$$

Por la ecuación (23), esto es $1/T_1 - 1/T_2 = 0$, es decir,

$$
\boxed{T_1 = T_2} \tag{28}
$$

La configuración más probable es la que tiene la misma temperatura en los dos
lados, y hacia ella evoluciona el sistema.

¿Qué tan probable es? Toma dos gases ideales, uno con $N$ átomos y otro con
$2N$. Más adelante verás que la multiplicidad de un gas ideal crece como
$E^{3N/2}$. Con eso puedes dibujar $\Omega(E, E_1)$.

{{< svg src="reparto.svg" alt="Multiplicidad en función de la fracción de energía del primer gas. Las tres curvas tienen su máximo en un tercio. La de N igual a 2 es ancha, la de N igual a 20 es más angosta y la de N igual a 200 es un pico fino." caption="Multiplicidad de cada reparto de la energía entre un gas de N átomos y otro de 2N. Cada curva está dividida por su valor máximo." >}}

El máximo está en $E_1 = E/3$, con la misma energía por átomo en los dos gases.
Con pocos átomos hay repartos muy distintos que también son probables. Con $N
\sim 10^{23}$ el pico es tan angosto que nunca verás otro reparto. Es el mismo
efecto que aprovecha el método de Laplace.

### Una pared que se mueve

Ahora la pared, además de dejar pasar el calor, se puede mover.

{{< svg src="pared-movil.svg" alt="Una caja cerrada dividida por una pared gruesa que se puede mover. El lado izquierdo tiene energía E1 y volumen V1, y el derecho E2 y V2." caption="Dos sistemas que intercambian calor y volumen." >}}

Son fijas la energía total $E = E_1 + E_2$ y el volumen total $V = V_1 + V_2$.
La entropía es

$$
S = S_1(E_1, V_1) + S_2(E - E_1, V - V_1).
$$

En el equilibrio es máxima con respecto a las dos variables:

$$
\frac{\partial S}{\partial E_1} = 0, \qquad \frac{\partial S}{\partial V_1} = 0.
$$

La primera condición da otra vez $T_1 = T_2$. La segunda da

$$
\frac{\partial S_1}{\partial V_1} = \frac{\partial S_2}{\partial V_2}.
$$

Para interpretar esas derivadas, recuerda la primera ley en un proceso
cuasiestático, del [capítulo
8]({{< relref "/apuntes/física-estadística/8-leyes-de-la-termodinámica" >}}).
Con el trabajo de un gas, $\delta W = -P\, dV$, queda

$$
dE = T\, dS - P\, dV \quad\Rightarrow\quad dS = \frac{dE}{T} + \frac{P}{T}\, dV.
$$

Entonces $\partial S_i/\partial V_i = P_i/T_i$, y la condición es

$$
\frac{P_1}{T_1} = \frac{P_2}{T_2}.
$$

Como las temperaturas son iguales,

$$
\boxed{P_1 = P_2}
$$

La pared se detiene cuando la presión es la misma en los dos lados. Si no lo
fuera, el lado con más presión la seguiría empujando.

## Los dos ensambles son equivalentes

Si el sistema es macroscópico, los dos ensambles dan los mismos resultados. Para
verlo, empieza con la función de partición. En un sistema clásico es

$$
Z = \int d^3\vec{r}_1\, d^3\vec{p}_1 \cdots d^3\vec{r}_N\, d^3\vec{p}_N\,
e^{-\beta H}, \tag{29a}
$$

y en uno cuántico,

$$
Z = \sum_{n_1, \ldots, n_N} e^{-\beta E_{n_1, \ldots, n_N}}, \tag{29b}
$$

donde $n_i$ representa todos los números cuánticos de la partícula $i$.

En los dos casos puedes cambiar a una integral sobre la energía total $E$.
Incluso en el caso cuántico hay tantos niveles que $E$ es prácticamente
continua. Es la misma idea de la densidad de estados del capítulo 9, pero ahora
$E$ es la energía de las $N$ partículas. El factor que cuenta cuántos estados
hay en cada energía es la multiplicidad:

$$
\boxed{Z = c \int dE\, \Omega(E)\, e^{-\beta E}} \tag{30}
$$

La constante $c$ no es importante. Esta integral es una **transformada de
Laplace**, parecida a la de Fourier. Por eso $Z$ y $\Omega$ contienen la misma
información.

Calcular (30) de forma exacta suele ser difícil. Por suerte, el método de
Laplace da una aproximación que es casi exacta cuando $N$ es grande. Escribe
$\Omega = e^{S/k_B}$:

$$
Z = c \int dE\, \exp\left\{\frac{S(E)}{k_B} - \beta E\right\}. \tag{31}
$$

Tanto $S$ como $E$ son extensivas, así que el exponente es $N$ por una cantidad
que no crece con $N$. Es justo la forma (1).

El primer paso es encontrar el máximo del exponente. La multiplicidad crece muy
rápido con la energía y $e^{-\beta E}$ decrece muy rápido. El producto tiene un
pico en una energía $E^\ast$.

{{< svg src="energia-dominante.svg" alt="La multiplicidad crece con la energía y la exponencial de menos beta E decrece. Su producto tiene un pico en la energía E asterisco." caption="El pico aparece donde se equilibran las dos tendencias. Cada curva tiene su propia escala vertical." >}}

Al derivar el exponente e igualar a cero obtienes la condición que define
$E^\ast(\beta)$:

$$
\left.\frac{1}{k_B} \frac{\partial S}{\partial E}\right|_{E = E^\ast} = \beta.
\tag{32}
$$

Es la definición de temperatura (23). Con la ecuación (4),

$$
Z \simeq c \exp\left\{\frac{S(E^\ast)}{k_B} - \beta E^\ast\right\}. \tag{33}
$$

Ahora calcula la energía interna del ensamble canónico. Como $E^\ast$ depende de
$\beta$, usa la regla de la cadena:

$$
\begin{aligned}
U &= -\frac{\partial}{\partial\beta} \ln Z \\
&= -\underbrace{\frac{1}{k_B} \frac{\partial S}{\partial E^\ast}}_{\beta}
\frac{\partial E^\ast}{\partial\beta} + E^\ast + \beta \frac{\partial
E^\ast}{\partial\beta}.
\end{aligned}
$$

El primer término y el último se cancelan:

$$
\boxed{U = E^\ast} \tag{34}
$$

La energía media del ensamble canónico es la energía del pico. Por último, la
energía libre es

$$
F = -k_B T \ln Z = U - TS - k_B T \ln c.
$$

El último término no crece como $N$. En la energía libre por partícula, $F/N$,
desaparece cuando $N$ es grande. Queda la fórmula que ya conocías:

$$
\boxed{F = U - TS} \tag{35}
$$

## El gas ideal en el ensamble microcanónico

El hamiltoniano del gas ideal es

$$
H = \sum_{i=1}^{N} \frac{\vec{p}_i^{\,2}}{2m} = \sum_{i=1}^{N} \frac{p_{ix}^2 +
p_{iy}^2 + p_{iz}^2}{2m}. \tag{36}
$$

Los estados varían de forma continua, así que no puedes contarlos uno por uno.
En su lugar, mide la parte del espacio de fases que tiene energía $E$:

$$
\Omega(E) = \int_{H = E} d^3\vec{r}_1 \cdots d^3\vec{r}_N\, d^3\vec{p}_1 \cdots
d^3\vec{p}_N. \tag{37}
$$

Como $H$ no depende de las posiciones, cada integral sobre $\vec{r}_i$ da el
volumen $V$:

$$
\Omega(E) = V^N \int_{\sum_i \vec{p}_i^{\,2} = 2mE} d^3\vec{p}_1 \cdots
d^3\vec{p}_N. \tag{38}
$$

La condición $\sum_i \vec{p}_i^{\,2} = 2mE$ describe una esfera de radio $R =
\sqrt{2mE}$ en un espacio de $3N$ dimensiones. La integral que queda es el área
de su superficie.

El área de una esfera en $n$ dimensiones es

$$
S_n = \frac{2\pi^{n/2}}{\Gamma\left(\frac{n}{2}\right)} R^{n-1}. \tag{39}
$$

Compruébala en los casos que conoces:

- Con $n = 3$, $\Gamma(3/2) = \sqrt{\pi}/2$ y $S_3 = 4\pi R^2$, el área de la
  esfera.
- Con $n = 2$, $\Gamma(1) = 1$ y $S_2 = 2\pi R$, el perímetro del círculo.

Para el gas, $n = 3N$:

$$
\Omega(E) = V^N\, \frac{2\pi^{3N/2}}{\Gamma\left(\frac{3N}{2}\right)}\,
(2mE)^{(3N - 1)/2}. \tag{40}
$$

Como $N$ es muy grande, reemplaza $3N - 1$ por $3N$. Además, $\Gamma(3N/2) =
(3N/2 - 1)! \simeq (3N/2)!$. La fórmula de Stirling se puede escribir como $N!
\simeq (N/e)^N$, de modo que

$$
\Gamma\left(\frac{3N}{2}\right) \simeq
\left(\frac{3N}{2e}\right)^{3N/2}. \tag{41}
$$

La multiplicidad queda

$$
\Omega(E) = 2 V^N \left(\frac{4\pi m e E}{3N}\right)^{3N/2}, \tag{42}
$$

donde $e$ es la base de los logaritmos naturales. La entropía es

$$
\begin{aligned}
S &= k_B \ln \Omega \\
&= k_B \ln 2 + N k_B \ln\left[V \left(\frac{4\pi m e E}{3N}\right)^{3/2}\right].
\end{aligned} \tag{43}
$$

### Otra vez el factorial

Esta entropía no es extensiva, por culpa del volumen dentro del logaritmo. Es la
paradoja de Gibbs del capítulo 9, que se arregló al dividir $Z$ entre $N!$.

En el ensamble microcanónico la razón es más clara, porque $\Omega$ cuenta
microestados. Las partículas son idénticas. Dos estados que solo se diferencian
en qué partícula es cuál son el mismo estado, y lo contaste $N!$ veces. Divide
(42) entre $N! \simeq (N/e)^N$:

$$
\Omega(E) = 2 \left(\frac{Ve}{N}\right)^N \left(\frac{4\pi m e
E}{3N}\right)^{3N/2}. \tag{44}
$$

La entropía es entonces

$$
\boxed{\begin{aligned}
& S(E, V, N) = k_B \ln 2 \\
& \quad {} + N k_B \ln\left[\frac{Ve}{N} \left(\frac{4\pi m e
E}{3N}\right)^{3/2}\right]
\end{aligned}} \tag{45}
$$

El término $k_B \ln 2$ es insignificante. El resto es extensivo, porque el
logaritmo depende solo de $V/N$ y $E/N$.

Con la definición (23) recuperas la energía del gas ideal:

$$
\frac{1}{T} = \frac{\partial S}{\partial E} = \frac{3Nk_B}{2E}
\quad\Rightarrow\quad E = \frac{3}{2} N k_B T.
$$

Si reemplazas esa energía en (45), obtienes la ecuación de Sackur-Tetrode, salvo
el factor $1/h^3$ dentro del logaritmo. Falta porque aquí medimos el espacio de
fases sin dividirlo en celdas de tamaño $h^3$ por partícula.

## Otra vez el paramagnetismo

Vuelve al paramagnetismo de espín 1/2 del [capítulo
7]({{< relref "/apuntes/física-estadística/7-sistemas-cuánticos" >}}). Hay $N$
partículas, cada una con un espín $\sigma_i = \pm 1$. La energía de los espines
en un campo magnético $B$ es

$$
E = -\mu B \sum_{i=1}^{N} \sigma_i. \tag{46}
$$

Vas a calcular la entropía con los dos ensambles.

### Con el ensamble canónico

La función de partición es una suma de $2^N$ términos:

$$
Z = \sum_{\sigma_1, \ldots, \sigma_N} e^{-\beta E}. \tag{47}
$$

Como los espines no interactúan, se separa en un producto de $N$ sumas iguales.
Cada una vale

$$
Z_1 = \sum_{\sigma = \pm 1} e^{\beta\mu B\sigma} = 2\cosh(\beta\mu B).
$$

Por lo tanto,

$$
Z = Z_1^N = \left[2\cosh(\beta\mu B)\right]^N. \tag{48}
$$

Esta separación es la mayor ventaja del ensamble canónico cuando no hay
interacciones. Con $Z$, el resto es rutina. La energía interna es

$$
U = -\frac{\partial}{\partial\beta} \ln Z = -N\mu B \tanh(\beta\mu B), \tag{49}
$$

la energía libre es

$$
F = -k_B T \ln Z = -N k_B T \ln\left[2\cosh(\beta\mu B)\right], \tag{50}
$$

y de $S = (U - F)/T$ sale la entropía:

$$
\frac{S}{Nk_B} = -\beta\mu B \tanh(\beta\mu B) + \ln\left[2\cosh(\beta\mu
B)\right]. \tag{51}
$$

Aquí $S$ es una función de la temperatura. Para compararla con el otro ensamble,
escríbela en función de la energía. Define

$$
\epsilon = \frac{U}{N\mu B}. \tag{52}
$$

En esta sección $\epsilon$ no tiene unidades y va de $-1$ a $1$. La ecuación
(49) se convierte en

$$
\tanh(\beta\mu B) = -\epsilon. \tag{53}
$$

Al despejar,

$$
\beta\mu B = \frac{1}{2} \ln\left(\frac{1 - \epsilon}{1 + \epsilon}\right).
\tag{54}
$$

Y como $\cosh x = 1/\sqrt{1 - \tanh^2 x}$,

$$
\cosh(\beta\mu B) = \frac{1}{\sqrt{1 - \epsilon^2}}. \tag{55}
$$

Reemplaza las tres en (51):

$$
\begin{aligned}
s = \frac{S}{Nk_B} = {} & \frac{\epsilon}{2} \ln\left(\frac{1 - \epsilon}{1 +
\epsilon}\right) \\
& {} + \ln 2 - \frac{1}{2} \ln(1 - \epsilon^2).
\end{aligned} \tag{56}
$$

### Con el ensamble microcanónico

Ahora no puedes tratar cada espín por separado. Tienes que partir de la energía
total. Hay $2^N$ configuraciones, pero muchas tienen la misma energía. Si $N_+$
espines apuntan hacia arriba y $N_-$ hacia abajo,

$$
E = -\mu B N_+ + \mu B N_-. \tag{57}
$$

Como $N_+ + N_- = N$, la energía depende solo de $N_+$:

$$
E = \mu B N - 2\mu B N_+. \tag{58}
$$

El problema es idéntico al de las partículas con dos estados. Hay que elegir
$N_+$ espines entre $N$:

$$
\Omega(E) = \binom{N}{N_+} = \frac{N!}{N_+{}!\,(N - N_+)!}.
$$

De (58) sale

$$
N_+ = \frac{N}{2} \left(1 - \frac{E}{N\mu B}\right) = \frac{N}{2}(1 - \epsilon).
\tag{59}
$$

Con la fórmula de Stirling, igual que antes,

$$
\frac{S}{k_B} \simeq N \ln\left(\frac{N}{N - N_+}\right) - N_+
\ln\left(\frac{N_+}{N - N_+}\right).
$$

Los cocientes son

$$
\frac{N}{N - N_+} = \frac{2}{1 + \epsilon}, \qquad \frac{N_+}{N - N_+} =
\frac{1 - \epsilon}{1 + \epsilon}.
$$

Al reemplazarlos,

$$
\begin{aligned}
s = {} & \ln 2 - \ln(1 + \epsilon) \\
& {} - \frac{1}{2}(1 - \epsilon) \ln\left(\frac{1 - \epsilon}{1 +
\epsilon}\right).
\end{aligned}
$$

Si juntas los términos que no llevan el factor $\epsilon$, obtienes

$$
\boxed{\begin{aligned}
s = \frac{S}{Nk_B} = {} & \ln 2 + \frac{\epsilon}{2} \ln\left(\frac{1 -
\epsilon}{1 + \epsilon}\right) \\
& {} - \frac{1}{2} \ln(1 - \epsilon^2)
\end{aligned}} \tag{60}
$$

Es exactamente la ecuación (56).

## Temperaturas negativas

Dibuja la entropía (60) en función de la energía.

{{< svg src="espines-entropia.svg" alt="Entropía por espín en función de la energía épsilon, de menos 1 a 1. Sube hasta el logaritmo natural de 2 en épsilon igual a 0 y luego baja hasta cero. La mitad izquierda dice T mayor que 0 y la derecha T menor que 0." caption="Entropía de los espines. La pendiente es la inversa de la temperatura, y en la mitad derecha es negativa." >}}

En la mitad izquierda, al agregar energía aumenta la entropía. En la derecha
pasa lo contrario. La mayoría de los espines ya apunta en contra del campo, y
con más energía quedan menos formas de acomodarlos. Según la definición (23),
ahí la temperatura es **negativa**:

$$
\frac{1}{T} = \frac{\partial S}{\partial E} = \frac{k_B}{\mu B} \frac{\partial
s}{\partial \epsilon}.
$$

No hace falta calcular la derivada, porque la ecuación (54) ya da el resultado:

$$
\frac{k_B T}{\mu B} = \frac{2}{\ln\left(\frac{1 - \epsilon}{1 +
\epsilon}\right)}.
$$

{{< svg src="espines-temperatura.svg" alt="Temperatura en función de épsilon. Para épsilon negativo es positiva y crece sin límite al acercarse a cero. Para épsilon positivo es negativa, empieza en menos infinito y sube hasta cero en épsilon igual a 1." caption="Temperatura de los espines, en unidades de μB/kB. En ε = 0 salta de infinito a menos infinito." >}}

Si empiezas en $\epsilon = -1$ y agregas energía, la temperatura sube desde cero
hasta infinito. En $\epsilon = 0$ hay tantos espines a favor del campo como en
contra. Si sigues agregando energía, la temperatura pasa a $-\infty$ y se acerca
a cero por el lado negativo.

Un sistema con temperatura negativa no es más frío que el cero absoluto. Es más
caliente que cualquier sistema con temperatura positiva. Para verlo, ponlo en
contacto con uno de temperatura positiva. Si pasa un poco de calor $q$ del
sistema 1 al 2, la entropía total (26) cambia en

$$
\Delta S = q \left(\frac{1}{T_2} - \frac{1}{T_1}\right).
$$

Con $T_1 < 0$ y $T_2 > 0$, los dos términos son positivos y la entropía aumenta.
El calor fluye del sistema con temperatura negativa al otro.

Esto solo puede pasar si la energía tiene un máximo, como en los espines. En un
gas siempre puedes agregar energía cinética, la entropía nunca deja de crecer y
la temperatura siempre es positiva.
