---
title: "Gases de Fermi"
description:
  "Los electrones de un metal como un gas de fermiones: la energía de Fermi, la
  presión que ejercen a temperatura cero y por qué su calor específico es
  proporcional a la temperatura."
lead:
  "Los electrones de un metal como un gas de fermiones: la energía de Fermi, la
  presión que ejercen a temperatura cero y por qué su calor específico es
  proporcional a la temperatura."
date: 2026-12-10T12:50:00-05:00
draft: false
weight: 140
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 14 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas de Gabriel Landi (Universidade de São Paulo). Se publica con su
permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del original. Las ecuaciones conservan los números del original
para que puedas compararlas. También está disponible la [transcripción en
inglés]({{< relref "/apuntes/física-estadística/landi/landi-14" >}}).

En el [capítulo
13]({{< relref "/apuntes/física-estadística/13-ensamble-gran-canónico" >}})
vimos la primera corrección cuántica a un gas casi clásico. Los electrones de un
metal están en el extremo opuesto. Incluso a temperatura ambiente, lo que hacen
depende del principio de exclusión.

Landi recomienda dos lecturas para acompañar el tema: el capítulo 9 de Salinas y
el capítulo 2 de Ashcroft y Mermin.

## Los electrones de un metal

El gas de Fermi más importante es el de los electrones de un metal. Algunos
electrones de cada átomo están poco ligados a su ion y se mueven casi libremente
por el cristal. Lo que no pueden hacer es salir. Para sacar un electrón hay que
darle una energía mínima $W$, la **función trabajo**, que es la misma del efecto
fotoeléctrico.

{{< svg src="pozo.svg" alt="Un pozo de energía que representa el metal. Los electrones llenan los niveles desde el fondo hasta cierta altura. La distancia desde el último nivel lleno hasta el borde del pozo es W." caption="El metal como un pozo de energía. La función trabajo W es lo que le falta al electrón más energético para salir." >}}

Si ningún electrón recibe tanta energía, podemos suponer que las paredes del
pozo son infinitas. Entonces tratamos a los electrones como **un gas de Fermi en
una caja**.

Este modelo ignora dos interacciones:

- **Electrones y fonones.** Los iones vibran, y esas vibraciones afectan a los
  electrones. En los superconductores convencionales, por ejemplo, los fonones
  producen una atracción entre electrones. En metales simples como el oro, la
  plata o el cobre, y si la temperatura no es muy baja, podemos despreciar este
  efecto en una primera aproximación.
- **Electrones entre sí.** Los electrones se repelen porque tienen carga, y esa
  repulsión no es pequeña. Un gas de electrones que interactúan se puede
  describir como un **líquido de Fermi**, y sus propiedades se parecen bastante
  a las del gas. Por eso ignorar la repulsión da mejores resultados de lo que
  esperarías.

Lo que no podemos ignorar es el **principio de exclusión de Pauli**: dos
electrones no pueden ocupar el mismo estado cuántico.

## El estado fundamental

Los estados de un electrón en una caja de lado $L$ se identifican con el vector
de onda y el espín, $j = (\vec{k}, \sigma)$:

$$
\begin{aligned}
k_i &= \frac{2\pi \ell_i}{L}, \qquad \ell_i = 0, \pm 1, \pm 2, \ldots \\
\sigma &= \pm 1, \qquad \epsilon_k = \frac{\hbar^2 k^2}{2m}.
\end{aligned} \tag{1}
$$

Busquemos el estado de menor energía según el número de electrones.

**Un electrón.** Lo pones en el estado de menor energía, $\vec{k} = (0, 0, 0)$.
Sin campo magnético, los dos valores del espín tienen la misma energía, así que
da igual cuál elijas. La energía total es cero.

**Dos electrones.** Los dos caben en $\vec{k} = (0, 0, 0)$ si tienen espines
opuestos. La energía total sigue siendo cero.

**Tres electrones.** El tercero ya no cabe en $\vec{k} = 0$. Tiene que ir a uno
de los estados con

$$
\vec{k} = \left( \pm\frac{2\pi}{L}, 0, 0 \right), \quad \left( 0, \pm\frac{2\pi}{L}, 0 \right), \quad \left( 0, 0, \pm\frac{2\pi}{L} \right).
$$

Son 6 vectores y cada uno admite dos espines, así que hay 12 estados. Todos
tienen la misma energía:

$$
\epsilon_1 = \frac{\hbar^2}{2m} \left( \frac{2\pi}{L} \right)^2.
$$

{{< svg src="llenado.svg" alt="Tres diagramas de niveles. Con un electrón, el nivel cero tiene una flecha. Con dos, tiene dos flechas opuestas. Con tres, el tercer electrón ocupa una de las seis rayas del nivel siguiente." caption="El estado fundamental con uno, dos y tres electrones. Cada raya es un vector de onda y admite dos espines opuestos." >}}

Si sigues así, $N$ electrones ocupan los $N$ estados de menor energía.

### Cuántos electrones hay

El número de electrones depende del metal. Cada átomo de oro aporta un electrón
al gas, y los demás siguen ligados al núcleo. Con la densidad del oro obtienes
$n = 5.9 \times 10^{28}$ electrones por metro cúbico. En un solo centímetro
cúbico hay $5.9 \times 10^{22}$.

En el capítulo 13 vimos que un gas se comporta de forma clásica si

$$
n = \frac{N}{V} \ll \frac{1}{\lambda^3}, \qquad \lambda = \sqrt{\frac{2\pi\hbar^2}{m k_B T}}. \tag{2}
$$

Para un electrón a 300 K, $\lambda \approx 4.3 \times 10^{-9}$ m. Entonces

$$
\frac{1}{\lambda^3} \approx 1.25 \times 10^{25}\ \text{m}^{-3}.
$$

La densidad del oro es unas 4700 veces mayor. **En un metal, los efectos
cuánticos son esenciales incluso a temperatura ambiente.**

## El nivel de Fermi

Después de acomodar los $N$ electrones, el **nivel de Fermi** es el último
estado ocupado. Su vector de onda tiene magnitud $k_F$ y su energía es la
**energía de Fermi** $\epsilon_F$.

Vamos a calcularlo de dos maneras. Primero contamos los estados uno por uno.
Después usamos la densidad de estados.

### Contar los estados

Los valores de $\vec{k}$ forman una red de puntos. La energía crece con la
distancia al origen, así que los puntos se llenan de adentro hacia afuera.

{{< svg src="espacio-k.svg" alt="Una red cuadrada de puntos en el plano kx, ky. Los puntos dentro de un círculo de radio kF están llenos y los de afuera están vacíos. La separación entre puntos es dos pi sobre L." caption="Un corte del espacio de los vectores de onda. Los puntos llenos son los estados ocupados." >}}

En tres dimensiones se llena una esfera, la **esfera de Fermi**. Su borde no es
perfecto porque los puntos están separados. Pero $N$ es enorme y los puntos
están muy juntos, así que podemos tratarla como una esfera lisa de radio $k_F$.
La superficie de la esfera se llama **superficie de Fermi**.

El volumen de la esfera es $4\pi k_F^3/3$. También podemos medirlo en cubos. A
cada punto le corresponde un cubo de volumen

$$
\Delta k_x\, \Delta k_y\, \Delta k_z = \left( \frac{2\pi}{L} \right)^3.
$$

En cada cubo caben 2 electrones, uno por cada espín. Entonces $N$ electrones
llenan $N/2$ cubos. Con $V = L^3$, los dos volúmenes deben ser iguales:

$$
\frac{4\pi k_F^3}{3} = \frac{N}{2} \left( \frac{2\pi}{L} \right)^3 = \frac{N}{V}\, \frac{(2\pi)^3}{2}.
$$

Al despejar obtienes $k_F^3 = 3\pi^2 N/V$, es decir,

$$
\boxed{k_F = (3\pi^2 n)^{1/3}, \qquad n = \frac{N}{V}} \tag{3}
$$

La energía de Fermi es

$$
\boxed{\epsilon_F = \frac{\hbar^2 k_F^2}{2m} = \frac{\hbar^2}{2m} (3\pi^2 n)^{2/3}} \tag{4}
$$

Las dos dependen solo de la densidad de electrones. No importa si el trozo de
metal es grande o pequeño.

### La velocidad y la temperatura de Fermi

El momento de un electrón es $\hbar k$ y su velocidad es $\hbar k/m$. Los
electrones del nivel de Fermi se mueven con la **velocidad de Fermi**:

$$
v_F = \frac{\hbar k_F}{m} = \frac{\hbar}{m} (3\pi^2 n)^{1/3}. \tag{5}
$$

También podemos expresar la energía de Fermi como una temperatura, la
**temperatura de Fermi**:

$$
k_B T_F = \epsilon_F. \tag{6}
$$

Esta tabla muestra los valores de algunos metales. Las densidades son las de la
tabla 1.1 de Ashcroft y Mermin, _Solid State Physics_. Lo demás sale de las
ecuaciones (4) a (6).

| Metal    | Electrones por átomo | $n$ ($10^{28}$ m⁻³) | $\epsilon_F$ (eV) | $T_F$ (K) | $v_F$ ($10^6$ m/s) |
| -------- | -------------------: | ------------------: | ----------------: | --------: | -----------------: |
| Sodio    |                    1 |                2.65 |               3.2 |    38 000 |                1.1 |
| Potasio  |                    1 |                1.40 |               2.1 |    25 000 |                0.9 |
| Cobre    |                    1 |                8.47 |               7.0 |    82 000 |                1.6 |
| Plata    |                    1 |                5.86 |               5.5 |    64 000 |                1.4 |
| Oro      |                    1 |                5.90 |               5.5 |    64 000 |                1.4 |
| Aluminio |                    3 |                18.1 |              11.7 |   135 000 |                2.0 |

Los electrones se comportarían de forma clásica a temperaturas mucho mayores que
$T_F$. Ningún metal sigue siendo sólido a esas temperaturas. Por eso **los
electrones de un metal siempre se tratan con la mecánica cuántica**.

Fíjate también en las velocidades. A temperatura cero, los electrones más
energéticos del cobre se mueven a 1600 km/s. Ese movimiento no viene del calor,
sino del principio de exclusión.

## La densidad de estados

La segunda manera usa la densidad de estados $D(\epsilon)$ del [capítulo
9]({{< relref "/apuntes/física-estadística/9-gas-ideal" >}}). Sirve para
convertir sumas sobre estados en integrales sobre la energía:

$$
\sum_{\vec{k}, \sigma} f(\epsilon_k) = \int_0^{\infty} D(\epsilon)\, f(\epsilon)\, d\epsilon. \tag{7}
$$

Repasemos cómo se calcula. La suma sobre el espín da un factor 2, y la suma
sobre $\vec{k}$ se convierte en una integral:

$$
\begin{aligned}
\sum_{\vec{k}, \sigma} f(\epsilon_k) &= 2\, \frac{V}{(2\pi)^3} \int f(\epsilon_k)\, d^3k \\
&= 2\, \frac{V}{(2\pi)^3}\, 4\pi \int_0^{\infty} k^2 f(\epsilon_k)\, dk.
\end{aligned}
$$

Ahora cambia de variable a $\epsilon = \hbar^2 k^2/(2m)$:

$$
k = \sqrt{\frac{2m}{\hbar^2}}\, \sqrt{\epsilon}, \qquad k^2\, dk = \left( \frac{2m}{\hbar^2} \right)^{3/2} \frac{\sqrt{\epsilon}}{2}\, d\epsilon.
$$

Al juntar los factores y comparar con (7), obtienes

$$
\boxed{D(\epsilon) = \frac{V}{2\pi^2} \left( \frac{2m}{\hbar^2} \right)^{3/2} \sqrt{\epsilon}} \tag{8}
$$

Es el doble de la ecuación (41) del capítulo 9 porque aquí contamos los dos
espines.

A temperatura cero están ocupados todos los estados hasta $\epsilon_F$, y el
número de estados ocupados es $N$:

$$
\boxed{\int_0^{\epsilon_F} D(\epsilon)\, d\epsilon = N} \tag{9}
$$

{{< svg src="densidad.svg" alt="La densidad de estados crece como la raíz cuadrada de la energía. El área bajo la curva hasta la energía de Fermi está sombreada y corresponde a los estados ocupados. Una línea a trazos marca tres quintos de la energía de Fermi." caption="Los estados ocupados a temperatura cero. El área sombreada es N, y la línea a trazos marca la energía media de los electrones." >}}

Comprobemos que da lo mismo que antes:

$$
\int_0^{\epsilon_F} D(\epsilon)\, d\epsilon = \frac{V}{2\pi^2} \left( \frac{2m}{\hbar^2} \right)^{3/2} \frac{2}{3}\, \epsilon_F^{3/2} = N. \tag{10}
$$

Al despejar,

$$
\epsilon_F = \frac{\hbar^2}{2m} \left( 3\pi^2\, \frac{N}{V} \right)^{2/3},
$$

que es la ecuación (4).

Si divides (8) entre (10), las constantes se cancelan y queda una forma más
cómoda:

$$
\boxed{D(\epsilon) = \frac{3N}{2\epsilon_F^{3/2}}\, \sqrt{\epsilon}, \qquad D(\epsilon_F) = \frac{3N}{2\epsilon_F}} \tag{11}
$$

### La energía a temperatura cero

La energía total es la suma de las energías de los estados ocupados:

$$
U = \int_0^{\epsilon_F} \epsilon\, D(\epsilon)\, d\epsilon. \tag{12}
$$

Con (11),

$$
U = \frac{3N}{2\epsilon_F^{3/2}} \int_0^{\epsilon_F} \epsilon^{3/2}\, d\epsilon = \frac{3N}{2\epsilon_F^{3/2}}\, \frac{2}{5}\, \epsilon_F^{5/2}.
$$

El resultado es

$$
\boxed{U = \frac{3}{5}\, N \epsilon_F} \tag{13}
$$

Cada electrón tiene en promedio una energía de $\frac{3}{5}\epsilon_F$. Podrías
esperar $\frac{1}{2}\epsilon_F$, porque están llenos todos los estados entre 0 y
$\epsilon_F$. Pero hay más estados con energía alta que con energía baja, y eso
sube el promedio.

## La presión y el módulo de compresibilidad

En el capítulo 13 mostramos que todo gas ideal de bosones o de fermiones, con
$\epsilon = \hbar^2 k^2/(2m)$ en tres dimensiones, cumple

$$
pV = \frac{2}{3}\, U. \tag{14}
$$

Con la energía (13), la presión de los electrones a temperatura cero es

$$
p = \frac{2}{3}\, \frac{U}{V} = \frac{2}{5}\, n \epsilon_F.
$$

Si escribes $\epsilon_F$ en función de la densidad,

$$
p = \frac{2}{5}\, \frac{\hbar^2}{2m}\, (3\pi^2)^{2/3} \left( \frac{N}{V} \right)^{5/3}. \tag{15}
$$

Un gas clásico a temperatura cero no ejerce presión. Este sí, y mucha. En el oro
son unos $2.1 \times 10^{10}$ Pa, unas 200 000 veces la presión atmosférica. El
metal no explota porque los iones atraen a los electrones.

El **módulo de compresibilidad** mide cuánto se resiste un material a que lo
compriman:

$$
B = -V\, \frac{\partial p}{\partial V}. \tag{16}
$$

Su inverso, $1/B$, es la compresibilidad. La presión (15) es proporcional a
$V^{-5/3}$, así que

$$
B = \frac{5}{3}\, p = \frac{5}{3} \cdot \frac{2}{5}\, n \epsilon_F.
$$

Es decir,

$$
\boxed{B = \frac{2}{3}\, n \epsilon_F} \tag{17}
$$

Esta tabla compara la fórmula con las mediciones. Los datos son de la tabla 2.2
de Ashcroft y Mermin.

| Metal    | $B$ calculado (GPa) | $B$ medido (GPa) |
| -------- | ------------------: | ---------------: |
| Litio    |                23.9 |             11.5 |
| Sodio    |                9.23 |             6.42 |
| Potasio  |                3.19 |             2.81 |
| Rubidio  |                2.28 |             1.92 |
| Cesio    |                1.54 |             1.43 |
| Cobre    |                63.8 |            134.3 |
| Plata    |                34.5 |             99.9 |
| Aluminio |                 228 |             76.0 |

El modelo no tiene ningún parámetro ajustado, y aun así da el orden de magnitud
correcto. Buena parte de la resistencia de un metal a la compresión viene del
principio de exclusión. La diferencia se debe a lo que el modelo ignora: la
atracción de los iones y la repulsión entre electrones.

## El gas a temperatura finita

A temperatura cero, la esfera de Fermi está llena y afuera no hay nada. Si subes
la temperatura, algunos electrones pasan a estados de mayor energía. La
ocupación media de un estado es la distribución de Fermi-Dirac del capítulo 13:

$$
\bar{n}(\epsilon) = \frac{1}{e^{\beta(\epsilon - \mu)} + 1}. \tag{18}
$$

### El límite de temperatura cero

Cuando $T \to 0$, $\beta \to \infty$ y la exponencial se va a uno de dos
extremos:

$$
e^{\beta(\epsilon - \mu)} \to \begin{cases} \infty & \text{si } \epsilon > \mu, \\ 0 & \text{si } \epsilon < \mu. \end{cases} \tag{19}
$$

Por lo tanto,

$$
\bar{n}(\epsilon) = \begin{cases} 0 & \text{si } \epsilon > \mu, \\ 1 & \text{si } \epsilon < \mu. \end{cases} \tag{20}
$$

Todos los estados con energía menor que $\mu$ están llenos y los demás están
vacíos. Esa es la definición de la energía de Fermi:

$$
\boxed{\mu(T = 0) = \epsilon_F} \tag{21}
$$

A otras temperaturas, $\mu$ cambia. Solo coincide con $\epsilon_F$ en el cero.

También puedes escribir la ocupación como

$$
\boxed{\bar{n}(\epsilon) = \Theta(\epsilon_F - \epsilon) \qquad (T = 0)} \tag{22}
$$

donde $\Theta$ es la **función escalón**, o función de Heaviside:

$$
\Theta(x) = \begin{cases} 1 & \text{si } x > 0, \\ 0 & \text{si } x < 0. \end{cases} \tag{23}
$$

### La temperatura ambiente

A 300 K, $k_B T = 0.026$ eV. Tomemos el oro, con $\mu \approx \epsilon_F = 5.53$
eV. La ocupación queda así:

{{< svg src="fermi-dirac.svg" alt="Dos gráficas de la ocupación media contra la energía. En la primera, de 0 a 7 electronvoltios, la curva de 300 K casi coincide con el escalón de temperatura cero. La segunda amplía la zona de 5.3 a 5.76 electronvoltios y muestra que la curva baja de forma suave." caption="La ocupación media en el oro a 300 K (línea continua) y a temperatura cero (a trazos). Abajo, la misma curva ampliada cerca de 5.53 eV." >}}

La curva solo se aparta del escalón cerca de $\epsilon_F$, en una franja de unas
décimas de electronvoltio. Los electrones del interior de la esfera de Fermi
casi no sienten la temperatura. Para cambiar de estado necesitan uno vacío, y
los que tienen cerca están ocupados.

Para calcular cualquier cantidad, basta con incluir $\bar{n}(\epsilon)$ en la
integral:

$$
N = \int_0^{\infty} D(\epsilon)\, \bar{n}(\epsilon)\, d\epsilon, \tag{24}
$$

$$
U = \int_0^{\infty} \epsilon\, D(\epsilon)\, \bar{n}(\epsilon)\, d\epsilon. \tag{25}
$$

El producto $D(\epsilon)\, \bar{n}(\epsilon)$ dice cuántos electrones hay en
cada intervalo de energía.

{{< svg src="ocupacion.svg" alt="El producto de la densidad de estados y la ocupación media contra la energía. A temperatura cero crece y se corta de golpe en la energía de Fermi. A un décimo de la temperatura de Fermi, la curva baja de forma suave y deja algunos electrones por encima." caption="Cómo se reparten los electrones según su energía. La temperatura de la curva continua es exagerada para que se note la diferencia: en el oro serían unos 6400 K." >}}

A temperatura cero, la ecuación (24) se reduce a la (9):

$$
N = \int_0^{\infty} D(\epsilon)\, \Theta(\epsilon_F - \epsilon)\, d\epsilon = \int_0^{\epsilon_F} D(\epsilon)\, d\epsilon. \tag{26}
$$

Lo que más nos interesa es el calor específico por electrón:

$$
c = \frac{1}{N}\, \frac{\partial U}{\partial T}. \tag{27}
$$

### Una estimación rápida

Antes de hacer la cuenta, podemos adivinar el resultado. Esta estimación no está
en las notas originales.

Solo cambian de estado los electrones que están a una distancia de más o menos
$k_B T$ del nivel de Fermi. Son una fracción $T/T_F$ del total. Cada uno gana
una energía cercana a $k_B T$. Entonces

$$
U - U(0) \sim N\, \frac{T}{T_F}\, k_B T, \qquad c \sim 2 k_B\, \frac{T}{T_F}.
$$

El calor específico es proporcional a $T$ y mucho menor que el clásico,
$\frac{3}{2} k_B$. El cálculo completo solo cambia el factor 2.

## La expansión de Sommerfeld

Las integrales (24) y (25) no tienen una solución sencilla. Pero a temperaturas
bajas $\bar{n}(\epsilon)$ se parece mucho a un escalón, y podemos aprovecharlo.
Queremos aproximar integrales de la forma

$$
\int_0^{\infty} f(\epsilon)\, \bar{n}(\epsilon)\, d\epsilon. \tag{28}
$$

El resultado es la **expansión de Sommerfeld**:

$$
\boxed{\int_0^{\infty} f(\epsilon)\, \bar{n}(\epsilon)\, d\epsilon \approx \int_0^{\mu} f(\epsilon)\, d\epsilon + \frac{\pi^2}{6} (k_B T)^2 f'(\mu)} \tag{29}
$$

El primer término es lo que obtendrías con un escalón en $\mu$. El segundo es la
corrección por la temperatura. Si $T \to 0$, entonces $\mu \to \epsilon_F$ y
recuperas los resultados anteriores.

### De dónde sale

Landi no demuestra esta fórmula y remite al apéndice C de Ashcroft y Mermin.
Esta es una versión corta.

Llama $G(\epsilon)$ a la integral de $f$ desde 0 hasta $\epsilon$, e integra por
partes. Los extremos no aportan, porque $G(0) = 0$ y $\bar{n}$ se anula en el
infinito:

$$
\int_0^{\infty} f(\epsilon)\, \bar{n}(\epsilon)\, d\epsilon = \int_0^{\infty} G(\epsilon) \left( -\frac{\partial \bar{n}}{\partial \epsilon} \right) d\epsilon.
$$

La derivada de $\bar{n}$ solo es apreciable cerca de $\mu$, donde está el
escalón. Entonces basta con conocer $G$ en esa zona:

$$
G(\epsilon) \approx G(\mu) + f(\mu)\, (\epsilon - \mu) + \frac{1}{2}\, f'(\mu)\, (\epsilon - \mu)^2.
$$

Cambia de variable a $x = \beta(\epsilon - \mu)$. La derivada queda

$$
-\frac{\partial \bar{n}}{\partial \epsilon}\, d\epsilon = \frac{e^x}{(e^x + 1)^2}\, dx.
$$

Esta función de $x$ es par y su área es 1. El límite inferior es $-\beta\mu$,
que a temperaturas bajas puedes reemplazar por $-\infty$. Veamos cada término de
$G$:

- El primero da $G(\mu)$, que es la integral de $f$ hasta $\mu$.
- El segundo es impar en $x$ y se anula.
- El tercero necesita una integral conocida:

$$
\int_{-\infty}^{\infty} \frac{x^2\, e^x}{(e^x + 1)^2}\, dx = \frac{\pi^2}{3}.
$$

Al multiplicarla por $\frac{1}{2} (k_B T)^2 f'(\mu)$ obtienes el segundo término
de (29).

### El número de partículas y la energía

Aplica la expansión a (24), con $f = D$, y a (25), con $f = \epsilon D$:

$$
N \approx \int_0^{\mu} D(\epsilon)\, d\epsilon + \frac{\pi^2}{6} (k_B T)^2 D'(\mu), \tag{30}
$$

$$
\begin{aligned}
U \approx {} & \int_0^{\mu} \epsilon\, D(\epsilon)\, d\epsilon \\
& {} + \frac{\pi^2}{6} (k_B T)^2 \left[ D(\mu) + \mu D'(\mu) \right].
\end{aligned} \tag{31}
$$

Aquí hay que distinguir entre $\mu$ y $\epsilon_F$. Sabemos que

$$
N = \int_0^{\epsilon_F} D(\epsilon)\, d\epsilon, \tag{32}
$$

pero la integral hasta $\mu$ no es $N$. Pronto veremos que $\mu \approx
\epsilon_F - \alpha (k_B T)^2$, donde $\alpha$ es una constante positiva.

Vamos a conservar todos los términos hasta orden $(k_B T)^2$. Los términos que
ya tienen ese factor son fáciles: puedes cambiar $\mu$ por $\epsilon_F$, porque
la diferencia es de orden mayor. En las integrales hay que tener más cuidado.
Sepáralas así:

$$
\int_0^{\mu} f(\epsilon)\, d\epsilon = \int_0^{\epsilon_F} f(\epsilon)\, d\epsilon - \int_{\mu}^{\epsilon_F} f(\epsilon)\, d\epsilon.
$$

El último intervalo es muy angosto. En él, $f$ casi no cambia, y la integral es
el ancho por la altura:

$$
\int_{\mu}^{\epsilon_F} f(\epsilon)\, d\epsilon \approx (\epsilon_F - \mu)\, f(\epsilon_F).
$$

El ancho es de orden $(k_B T)^2$. El error que cometes al tomar $f$ constante es
de orden $(k_B T)^4$, así que lo puedes ignorar. Entonces

$$
\int_0^{\mu} f(\epsilon)\, d\epsilon \approx \int_0^{\epsilon_F} f(\epsilon)\, d\epsilon + (\mu - \epsilon_F)\, f(\epsilon_F). \tag{33}
$$

Con esto, (30) y (31) quedan

$$
\begin{aligned}
N \approx {} & \int_0^{\epsilon_F} D(\epsilon)\, d\epsilon + (\mu - \epsilon_F)\, D(\epsilon_F) \\
& {} + \frac{\pi^2}{6} (k_B T)^2 D'(\epsilon_F),
\end{aligned} \tag{34}
$$

$$
\begin{aligned}
U \approx {} & \int_0^{\epsilon_F} \epsilon\, D(\epsilon)\, d\epsilon + (\mu - \epsilon_F)\, \epsilon_F D(\epsilon_F) \\
& {} + \frac{\pi^2}{6} (k_B T)^2 \left[ D(\epsilon_F) + \epsilon_F D'(\epsilon_F) \right].
\end{aligned} \tag{35}
$$

### El potencial químico

La integral de (34) es $N$, por la ecuación (32). Los otros dos términos deben
sumar cero:

$$
(\mu - \epsilon_F)\, D(\epsilon_F) + \frac{\pi^2}{6} (k_B T)^2 D'(\epsilon_F) = 0.
$$

Al despejar $\mu$,

$$
\boxed{\mu = \epsilon_F - \frac{\pi^2}{6} (k_B T)^2\, \frac{D'(\epsilon_F)}{D(\epsilon_F)}} \tag{36}
$$

Como $D$ es proporcional a $\sqrt{\epsilon}$, el cociente
$D'(\epsilon_F)/D(\epsilon_F)$ vale $1/(2\epsilon_F)$. Entonces

$$
\mu = \epsilon_F \left[ 1 - \frac{\pi^2}{12} \left( \frac{T}{T_F} \right)^2 \right].
$$

En el oro a 300 K, $\mu$ es menor que $\epsilon_F$ en solo 2 partes en 100 000.
Por eso pudimos usar $\mu \approx \epsilon_F$ en la gráfica de la ocupación.

{{< svg src="potencial-quimico.svg" alt="El potencial químico dividido entre la energía de Fermi contra la temperatura dividida entre la temperatura de Fermi. Empieza en uno y baja. La aproximación de Sommerfeld coincide con la curva exacta a temperaturas bajas y luego queda por encima." caption="El potencial químico de un gas de Fermi. La aproximación de Sommerfeld, a trazos, es buena a temperaturas bajas." >}}

El potencial químico exacto llega a cero cerca de $T = 0.99\, T_F$. A
temperaturas mayores es negativo, como en un gas clásico.

### El calor específico

En la energía (35), la integral es $\frac{3}{5} N \epsilon_F$, por la ecuación
(13). Agrupa los términos que tienen el factor $\epsilon_F$:

$$
\begin{aligned}
U \approx {} & \frac{3}{5}\, N \epsilon_F + \frac{\pi^2}{6} (k_B T)^2 D(\epsilon_F) \\
& {} + \epsilon_F \left\{ (\mu - \epsilon_F)\, D(\epsilon_F) + \frac{\pi^2}{6} (k_B T)^2 D'(\epsilon_F) \right\}.
\end{aligned}
$$

Lo que está entre llaves es justo lo que acabamos de igualar a cero. Queda

$$
\boxed{U = \frac{3}{5}\, N \epsilon_F + \frac{\pi^2}{6} (k_B T)^2 D(\epsilon_F)} \tag{37}
$$

La capacidad calorífica es

$$
C = \frac{\partial U}{\partial T} = \frac{\pi^2}{3}\, k_B^2\, T\, D(\epsilon_F), \tag{38}
$$

y el calor específico por electrón es

$$
c = \frac{C}{N} = \frac{\pi^2 k_B^2}{3}\, T\, \frac{D(\epsilon_F)}{N}. \tag{39}
$$

Como $D(\epsilon_F) = 3N/(2\epsilon_F)$, por la ecuación (11),

$$
\boxed{c = \gamma T, \qquad \gamma = \frac{\pi^2 k_B^2}{2\epsilon_F}} \tag{40}
$$

El calor específico de los electrones es proporcional a la temperatura. La
constante $\gamma$ se llama **coeficiente de Sommerfeld**. También puedes
escribir el resultado como

$$
c = \frac{\pi^2}{2}\, k_B\, \frac{T}{T_F},
$$

que es la estimación de antes con $\pi^2/2 \approx 4.9$ en lugar de 2.

{{< svg src="calor-especifico.svg" alt="El calor específico por electrón contra la temperatura dividida entre la temperatura de Fermi. La curva exacta empieza en cero como una recta, se dobla y se acerca al valor clásico de tres medios. La recta de Sommerfeld solo coincide al principio." caption="El calor específico de un gas de Fermi. La recta de Sommerfeld, a trazos, vale cuando T es mucho menor que la temperatura de Fermi." >}}

En el cobre a 300 K, cada electrón aporta $0.018\, k_B$. Un gas clásico
aportaría $1.5\, k_B$, unas 80 veces más. Por eso los electrones de un metal
casi no se notan en su calor específico a temperatura ambiente, aunque haya al
menos uno por átomo.

## La comparación con los experimentos

Esta sección no está en las notas originales.

Los iones también absorben calor al vibrar. A temperaturas bajas, su aporte baja
como $T^3$ y el de los electrones baja como $T$. Si enfrías lo suficiente, ganan
los electrones, y entonces puedes medir $\gamma$. En el cobre, los dos aportes
son iguales cerca de 4 K, según los valores que recopiló el
[National Bureau of Standards](https://nvlpubs.nist.gov/nistpubs/Legacy/NSRDS/nbsnsrds18.pdf)
de Estados Unidos.

Si el modelo fuera exacto, bastaría con medir $\gamma$ para conocer la energía
de Fermi. Esta tabla compara la ecuación (40), calculada por mol de átomos, con
los
[valores medidos](https://knowledgedoor.com/2/elements_handbook/electronic_heat_capacity_coefficient.html).
Las cifras están en mJ mol⁻¹ K⁻².

| Metal    | $\gamma$ calculado | $\gamma$ medido |
| -------- | -----------------: | --------------: |
| Sodio    |               1.09 |            1.38 |
| Potasio  |               1.67 |            2.08 |
| Cobre    |               0.50 |            0.69 |
| Plata    |               0.64 |            0.64 |
| Aluminio |               0.91 |            1.35 |

En estos metales el modelo acierta en el orden de magnitud, y en la plata casi
coincide con la medición. En los demás, el valor medido es mayor. Los electrones
reales responden como si tuvieran una masa algo distinta, porque interactúan con
la red, con los fonones y entre sí. Esa masa se llama **masa efectiva**.

Ya viste una de estas mediciones en el [capítulo
9]({{< relref "/apuntes/física-estadística/9-gas-ideal" >}}). Cuando un campo
magnético destruye la superconductividad del aluminio, su calor específico es
una recta. La pendiente de esa recta es $\gamma$.
