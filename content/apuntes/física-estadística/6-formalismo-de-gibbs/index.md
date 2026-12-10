---
title: "Formalismo de Gibbs"
description:
  "El ensamble canónico, la función de partición, el gas ideal, la ley de Dulong
  y Petit, la energía libre y las fluctuaciones de la energía."
lead:
  "El ensamble canónico, la función de partición, el gas ideal, la ley de Dulong
  y Petit, la energía libre y las fluctuaciones de la energía."
date: 2026-12-10T10:20:00-05:00
draft: false
weight: 60
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 6 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-06" >}}).

La mayoría de los libros llega al ensamble canónico por otro camino: empieza con
el **ensamble microcanónico**, que veremos más adelante. La deducción de este
capítulo también está en el capítulo 1 de _Statistical Mechanics: A Set of
Lectures_ de Feynman y en el capítulo 1 de _Statistical Physics_ de Landau. Para
las aplicaciones, desde la partícula en una caja, Landi recomienda el capítulo 6
de Salinas y el capítulo 7 de Reif.

## El problema

Para especificar por completo el estado de un sistema clásico necesitas todas
sus coordenadas y todos sus momentos. Esa lista se llama **microestado**, y la
escribimos $y$:

$$
y = \text{todas las coordenadas y todos los momentos}. \tag{1}
$$

Si el sistema es una sola partícula,

$$
y = (x_1, x_2, x_3, p_1, p_2, p_3). \tag{2}
$$

Si tiene $N$ partículas, hacen falta $3N$ coordenadas y $3N$ momentos:

$$
y = (x_1, \ldots, x_{3N}, p_1, \ldots, p_{3N}). \tag{3}
$$

En la mecánica clásica, a cada microestado le corresponde una energía, que es el
valor del hamiltoniano:

$$
H(y) = E(y) = \text{energía del microestado } y. \tag{4}
$$

Más adelante extenderemos estas ideas a los sistemas cuánticos.

Por ejemplo, el microestado de un oscilador armónico en una dimensión es $y =
(x, p)$, y su hamiltoniano es

$$
H(x, p) = \frac{p^2}{2m} + \frac{1}{2} m\omega^2 x^2. \tag{5}
$$

### El baño térmico

El formalismo de Gibbs describe un sistema en contacto con un **baño térmico**:
un sistema muy grande a temperatura constante $T$. Landi siempre se imagina un
balde de agua.

El baño tiene que ser mucho más grande que el sistema. Si el sistema es una
molécula de ADN, un vaso de agua ya es enorme. Si es una pelota de ping-pong,
quizá convenga usar una bañera.

{{< svg src="bano.svg" alt="Un rectángulo grande representa el baño térmico a temperatura T. Dentro hay una región pequeña, que es el sistema, con microestado y." caption="Un sistema dentro de un baño térmico." >}}

Las moléculas del baño chocan todo el tiempo con el sistema e intercambian
energía con él. Por eso el sistema cambia al azar, y su microestado $y$ es una
variable aleatoria.

Este proceso es una [cadena de
Markov]({{< relref "/apuntes/física-estadística/5-cadenas-de-markov" >}}): el
microestado salta de un valor posible a otro. Aquí el tiempo y $y$ son
continuos, pero la idea es la misma. Si la cadena es irreducible y regular,
después de un tiempo llega a un estado estacionario. Cuando eso ocurre, decimos
que el sistema está en **equilibrio térmico** con el baño.

El objetivo del formalismo de Gibbs es encontrar la probabilidad $P(y)$ de cada
microestado en el equilibrio térmico. Es decir, $P(y)$ es la distribución
estacionaria de la cadena. Como $y$ es continuo, $P(y)$ es una densidad de
probabilidad.

## El postulado de igual probabilidad a priori

Para encontrar $P(y)$ basta con un postulado:

$$
\begin{aligned}
&\text{Todos los microestados con la misma energía} \\
&\text{son igual de probables.}
\end{aligned} \tag{8}
$$

Se llama **postulado de igual probabilidad a priori**. Dicho de otra forma, la
probabilidad de un microestado depende solo de su energía:

$$
P(y) = f(H(y)). \tag{9}
$$

Un postulado no se demuestra: se supone para construir la teoría. Aun así, este
es bastante intuitivo.

En el oscilador armónico, los microestados con la misma energía forman una
elipse en el plano $(x, p)$. El postulado dice que la probabilidad depende de en
qué elipse estás, pero no de en qué parte de la elipse.

{{< svg src="elipses.svg" alt="Tres elipses concéntricas en el plano de posición x y momento p. El microestado y está en la elipse interior. El microestado y prima está en la elipse exterior." caption="Curvas de energía constante de un oscilador armónico. El microestado y′ tiene más energía que y." >}}

### Dos sistemas en el mismo baño

Supón que el sistema tiene dos partes separadas, las dos dentro del mismo baño.

{{< svg src="dos-sistemas.svg" alt="Un rectángulo grande representa el baño térmico a temperatura T. Dentro hay dos regiones separadas, con microestados y1 y y2." caption="Dos sistemas que no interactúan, en el mismo baño." >}}

La primera tiene microestado $y_1$ y energía $H_1(y_1)$. La segunda tiene
microestado $y_2$ y energía $H_2(y_2)$. Si las vemos como un solo sistema, su
microestado es $y = (y_1, y_2)$. Como no interactúan, la energía total es la
suma:

$$
H(y) = H_1(y_1) + H_2(y_2). \tag{10}
$$

También esperamos que dos sistemas que no interactúan sean estadísticamente
independientes:

$$
P(y) = P(y_1, y_2) = P(y_1)\,P(y_2). \tag{11}
$$

Por otro lado, (9) dice que

$$
\begin{aligned}
P(y_1, y_2) &= f(H_1(y_1) + H_2(y_2)), \\
P(y_1) &= f(H_1(y_1)), \\
P(y_2) &= f(H_2(y_2)).
\end{aligned} \tag{12}
$$

Entonces la función $f$, que todavía no conocemos, debe cumplir

$$
f(H_1 + H_2) = f(H_1)\,f(H_2). \tag{13}
$$

Esto debería recordarte a la exponencial:

$$
e^{x + y} = e^x e^y. \tag{14}
$$

Probemos con

$$
P(y_i) = \frac{e^{\alpha_i H_i(y_i)}}{Z_i}, \tag{15}
$$

donde $\alpha_i$ y $Z_i$ son constantes. El producto (11) queda

$$
P(y_1)\,P(y_2) = \frac{e^{\alpha_1 H_1(y_1) + \alpha_2 H_2(y_2)}}{Z_1 Z_2}. \tag{16}
$$

Para que dependa solo de la energía total $H_1 + H_2$, hace falta que
$\alpha_1 = \alpha_2$. Por lo tanto,

$$
P(y_i) = \frac{e^{\alpha H_i(y_i)}}{Z_i}, \tag{17}
$$

y $\alpha$ es la misma para todos los sistemas que están en el mismo baño.

Se puede demostrar que, entre las funciones continuas, la exponencial es la
única solución. Cualquier otra que se te ocurra se puede escribir como (17) si
cambias $\alpha$ y $Z_i$.

## La distribución de Gibbs

Usamos dos sistemas para llegar a (17), pero el resultado vale para cualquier
sistema en contacto con un baño:

$$
P(y) = \frac{e^{\alpha H(y)}}{Z}. \tag{18}
$$

Falta saber cuánto valen $Z$ y $\alpha$. La primera es una constante de
normalización. Para entender la segunda, compara dos microestados $y$ y $y'$:

$$
\frac{P(y')}{P(y)} = \frac{e^{\alpha H(y')}}{e^{\alpha H(y)}} = e^{\alpha [H(y') - H(y)]}. \tag{19}
$$

Supón que $y'$ tiene más energía, $H(y') > H(y)$. En el oscilador, $y'$ está en
una elipse más grande. Entonces

$$
\text{si } \alpha > 0, \quad P(y') > P(y). \tag{20}
$$

Los microestados con más energía serían los más probables. El sistema siempre
querría más: absorbería toda la energía del baño, como un Power Ranger cuando se
transforma. Eso es absurdo. Además, la energía cinética no tiene un máximo, así
que $P(y)$ no se podría normalizar. Por lo tanto, $\alpha$ tiene que ser
negativa, y escribimos

$$
\alpha = -\beta, \qquad \beta > 0. \tag{21}
$$

¿Y cuánto vale $\beta$? La teoría sola no lo dice. Hay que comparar sus
predicciones con los experimentos, y eso haremos a lo largo del curso. El
resultado es

$$
\beta = \frac{1}{k_B T}, \tag{22}
$$

donde $T$ es la temperatura del baño y $k_B$ es la constante de Boltzmann:

$$
\begin{aligned}
k_B &= 1.380649 \times 10^{-23}\ \text{J/K} \\
&= 8.617333 \times 10^{-5}\ \text{eV/K}.
\end{aligned} \tag{23}
$$

La constante $k_B$ convierte kelvin en unidades de energía, como el joule o el
electronvoltio. Así, $k_B T$ es una energía y $\beta H$ no tiene unidades.

En resumen, las probabilidades en el equilibrio son

$$
P(y) = \frac{e^{-\beta H(y)}}{Z}, \qquad \beta = \frac{1}{k_B T}. \tag{24}
$$

Esta es la **distribución de Gibbs**. También se llama **ensamble canónico**.

### La función de partición

La constante $Z$ se llama **función de partición**. Su trabajo es que las
probabilidades sumen 1:

$$
\int P(y)\,dx_1 \ldots dx_{3N}\,dp_1 \ldots dp_{3N} = 1. \tag{25}
$$

Al reemplazar (24) y despejar,

$$
Z = \int e^{-\beta H(y)}\,dx_1 \ldots dx_{3N}\,dp_1 \ldots dp_{3N}. \tag{26}
$$

Si te aburre escribir todos esos diferenciales, puedes abreviarlos con
$\mathcal{D}y$:

$$
Z = \int e^{-\beta H(y)}\,\mathcal{D}y. \tag{27}
$$

La letra $Z$ viene del alemán _Zustandssumme_, que significa «suma sobre
estados». Es una buena forma de recordar qué es $Z$: una suma, o una integral,
sobre todos los microestados.

Más adelante veremos los límites de este formalismo. Primero lo aplicaremos a
algunos ejemplos simples.

## Una partícula en una caja

Una partícula se mueve dentro de una caja de volumen $V$. Solo tiene energía
cinética:

$$
H = \frac{p^2}{2m} = \frac{p_x^2 + p_y^2 + p_z^2}{2m}. \tag{28}
$$

En este ejemplo, $x$, $y$ y $z$ son las coordenadas de la partícula. La función
de partición es

$$
\begin{aligned}
Z_1 &= \int e^{-\beta H}\,dx\,dy\,dz\,dp_x\,dp_y\,dp_z \\
&= \int dx\,dy\,dz \int e^{-\beta (p_x^2 + p_y^2 + p_z^2)/2m}\,dp_x\,dp_y\,dp_z.
\end{aligned}
$$

La primera integral es el volumen $V$. La segunda es el producto de tres
integrales gaussianas iguales, una por cada componente del momento. Con

$$
\int_{-\infty}^{\infty} e^{-ax^2}\,dx = \sqrt{\frac{\pi}{a}}, \tag{29}
$$

cada una vale

$$
\int_{-\infty}^{\infty} e^{-\beta p_x^2/2m}\,dp_x = \sqrt{\frac{2\pi m}{\beta}} = \sqrt{2\pi m k_B T}. \tag{30}
$$

Entonces

$$
Z_1 = V (2\pi m k_B T)^{3/2}, \tag{31}
$$

y la distribución de Gibbs es

$$
P(x, y, z, p_x, p_y, p_z) = \frac{e^{-\beta (p_x^2 + p_y^2 + p_z^2)/2m}}{V (2\pi m k_B T)^{3/2}}. \tag{32}
$$

La posición y el momento son independientes, porque la densidad es un producto:

$$
P(x, y, z, p_x, p_y, p_z) = P(x, y, z)\,P(p_x, p_y, p_z), \tag{33}
$$

con

$$
P(x, y, z) = \frac{1}{V}, \tag{34}
$$

$$
P(p_x, p_y, p_z) = \frac{e^{-\beta (p_x^2 + p_y^2 + p_z^2)/2m}}{(2\pi m k_B T)^{3/2}}. \tag{35}
$$

La posición es uniforme: puedes encontrar la partícula en cualquier lugar de la
caja con la misma probabilidad. La densidad del momento también es un producto,

$$
P(p_x, p_y, p_z) = P(p_x)\,P(p_y)\,P(p_z), \tag{36}
$$

donde cada factor tiene la forma

$$
P(p_i) = \frac{e^{-\beta p_i^2/2m}}{\sqrt{2\pi m k_B T}}. \tag{37}
$$

Es decir, cada componente del momento tiene una distribución normal:

$$
p_i \sim N(0, \sigma^2), \qquad \sigma^2 = \frac{m}{\beta} = m k_B T. \tag{38}
$$

Tiene sentido: a mayor temperatura, mayor dispersión del momento. Como la media
es cero, la varianza es $\langle p_i^2 \rangle$:

$$
\langle p_i^2 \rangle = m k_B T. \tag{39}
$$

Se suele escribir así:

$$
\frac{\langle p_i^2 \rangle}{2m} = \frac{k_B T}{2}. \tag{40}
$$

Por (28), la energía media de la partícula es la suma de tres términos iguales:

$$
\langle H \rangle = \frac{\langle p_x^2 \rangle}{2m} + \frac{\langle p_y^2 \rangle}{2m} + \frac{\langle p_z^2 \rangle}{2m} = \frac{3}{2} k_B T. \tag{41}
$$

## El gas ideal

Ahora hay $N$ partículas en la caja. La caja es tan grande que no interactúan.
El hamiltoniano es

$$
H = \sum_{i=1}^{N} \frac{p_i^2}{2m} = \sum_{i=1}^{N} \frac{p_{x_i}^2 + p_{y_i}^2 + p_{z_i}^2}{2m}. \tag{42}
$$

Para practicar, empecemos con $N = 2$. La exponencial de una suma es un
producto, así que la integral se separa:

$$
\begin{aligned}
Z_2 &= \int e^{-\beta H}\,d^3\vec{r}_1\,d^3\vec{r}_2\,d^3\vec{p}_1\,d^3\vec{p}_2 \\
&= \int e^{-\beta H_1}\,d^3\vec{r}_1\,d^3\vec{p}_1 \int e^{-\beta H_2}\,d^3\vec{r}_2\,d^3\vec{p}_2.
\end{aligned} \tag{43}
$$

Como las partículas no interactúan, la función de partición es el producto de
las funciones de cada una. Recuérdalo, porque algún día te puede salvar la vida:

$$
\text{Si la energía es una suma, } P \text{ y } Z \text{ son productos.} \tag{44}
$$

Para $N$ partículas usamos (31):

$$
Z_N = Z_1^N = V^N (2\pi m k_B T)^{3N/2}. \tag{45}
$$

¿Y la energía media? El hamiltoniano (42) es una suma y la media es lineal:

$$
\langle H \rangle = \sum_{i=1}^{N} \langle H_i \rangle = \sum_{i=1}^{N} \frac{3}{2} k_B T = \frac{3N}{2} k_B T. \tag{46}
$$

Cuando las partículas no interactúan, puedes hacer todas las cuentas para una
sola, como si las demás no existieran. Para Landi, este es el mayor triunfo del
formalismo de Gibbs.

## La energía interna a partir de la función de partición

Por definición, la energía media es

$$
\langle H \rangle = \int H(y)\,P(y)\,\mathcal{D}y = \frac{1}{Z} \int H(y)\,e^{-\beta H(y)}\,\mathcal{D}y. \tag{47}
$$

En termodinámica se llama **energía interna** y se escribe $U$:

$$
U = \langle H \rangle. \tag{48}
$$

Con (47) hay que calcular dos integrales: la de $Z$ y la de $H e^{-\beta H}$.
Las integrales son difíciles, pero hay un truco para usar solo una. Al derivar
$e^{-\beta H}$ respecto de $\beta$ baja un factor $-H$:

$$
\int H(y)\,e^{-\beta H(y)}\,\mathcal{D}y = -\frac{\partial}{\partial \beta} \int e^{-\beta H(y)}\,\mathcal{D}y = -\frac{\partial Z}{\partial \beta}.
$$

Entonces

$$
U = -\frac{1}{Z} \frac{\partial Z}{\partial \beta}, \tag{49}
$$

que también se escribe

$$
U = -\frac{\partial}{\partial \beta} \ln Z. \tag{50}
$$

Comprobémoslo con el gas ideal. De (45),

$$
\ln Z_N = \ln\left[V^N (2\pi m)^{3N/2}\right] - \frac{3N}{2} \ln \beta.
$$

El primer término no depende de $\beta$, así que

$$
U = \frac{3N}{2} \frac{\partial}{\partial \beta} \ln \beta = \frac{3N}{2} \frac{1}{\beta} = \frac{3N}{2} k_B T,
$$

igual que en (46).

La ecuación (50) es muy útil, y Landi recomienda usarla siempre. Además, encaja
con (44). Si $Z_N = Z_1^N$, entonces

$$
U = -\frac{\partial}{\partial \beta} \ln Z_N = -N \frac{\partial}{\partial \beta} \ln Z_1 = N U_1.
$$

Si $Z$ es un producto, $U$ es una suma.

## Capacidad calorífica y calor específico

La **capacidad calorífica** mide cuánto cambia la energía interna cuando cambia
la temperatura:

$$
C = \frac{\partial U}{\partial T}. \tag{51}
$$

En esta derivada el volumen se mantiene fijo. Para el gas ideal, con (46),

$$
C = \frac{3N k_B}{2}. \tag{52}
$$

$C$ tiene las mismas unidades que $k_B$, J/K.

Tanto $U$ como $C$ son **cantidades extensivas**: crecen con el número de
partículas $N$. Muchas veces conviene usar los valores por partícula:

$$
u = \frac{U}{N}, \qquad c = \frac{C}{N}. \tag{53}
$$

La capacidad calorífica por partícula se llama **calor específico**:

$$
c = \frac{C}{N} = \frac{\partial u}{\partial T}. \tag{54}
$$

## Osciladores armónicos y la ley de Dulong y Petit

Más adelante estudiaremos el calor específico de los sólidos. Veremos que, con
cierta aproximación, un sólido de $N$ átomos se comporta como $3N$ osciladores
armónicos independientes:

$$
H = \sum_{i=1}^{3N} H_i = \sum_{i=1}^{3N} \left[\frac{p_i^2}{2m} + \frac{1}{2} m\omega^2 x_i^2\right]. \tag{55}
$$

Como son independientes, empezamos con uno solo:

$$
H_1 = \frac{p^2}{2m} + \frac{1}{2} m\omega^2 x^2. \tag{56}
$$

Su función de partición es el producto de dos integrales gaussianas:

$$
Z_1 = \int e^{-\beta p^2/2m}\,dp \int e^{-\beta m\omega^2 x^2/2}\,dx.
$$

Con (29),

$$
Z_1 = \sqrt{\frac{2\pi m}{\beta}} \sqrt{\frac{2\pi}{m\omega^2 \beta}}. \tag{57}
$$

La distribución de Gibbs del oscilador es

$$
P(x, p) = \frac{e^{-\beta H_1}}{Z_1} = \frac{1}{Z_1}\,e^{-\beta p^2/2m}\,e^{-\beta m\omega^2 x^2/2}, \tag{58}
$$

que otra vez es un producto:

$$
P(x, p) = P(x)\,P(p), \tag{59}
$$

con

$$
P(x) = \sqrt{\frac{m\omega^2 \beta}{2\pi}}\,e^{-\beta m\omega^2 x^2/2}, \tag{60}
$$

$$
P(p) = \sqrt{\frac{\beta}{2\pi m}}\,e^{-\beta p^2/2m}. \tag{61}
$$

La posición y el momento son normales, y la distribución de $p$ es la misma que
en el gas ideal, (37). Las varianzas son

$$
\begin{aligned}
\langle p^2 \rangle &= \frac{m}{\beta}, \\
\langle x^2 \rangle &= \frac{1}{m\omega^2 \beta}.
\end{aligned} \tag{62}
$$

Con ellas obtenemos la energía cinética media y la energía potencial media:

$$
\begin{aligned}
\frac{\langle p^2 \rangle}{2m} &= \frac{k_B T}{2}, \\
\frac{1}{2} m\omega^2 \langle x^2 \rangle &= \frac{k_B T}{2}.
\end{aligned} \tag{63}
$$

Son iguales. Este es un ejemplo de la **equipartición de la energía**. La
energía interna del oscilador es la suma de las dos,

$$
U_1 = \langle H_1 \rangle = \frac{\langle p^2 \rangle}{2m} + \frac{1}{2} m\omega^2 \langle x^2 \rangle, \tag{64}
$$

es decir,

$$
U_1 = k_B T. \tag{65}
$$

Volvamos a los $3N$ osciladores. Cada uno aporta $U_1$:

$$
U = 3N U_1 = 3N k_B T. \tag{66}
$$

La capacidad calorífica es

$$
C = \frac{\partial U}{\partial T} = 3N k_B, \tag{67}
$$

y el calor específico es

$$
c = \frac{C}{N} = 3 k_B. \tag{68}
$$

En este resultado no aparecen ni $m$ ni $\omega$. Según este modelo, el calor
específico de cualquier sólido es $3 k_B$ por átomo, sin importar el material.

### Comparación con los experimentos

Pierre Dulong y Alexis Petit notaron este resultado en 1819, mucho antes de la
teoría de Gibbs. El calor específico se suele medir por gramo y no por átomo.
Estos son algunos valores:

| Material | $c$ (J/g K) |
| -------- | ----------: |
| Cobre    |       0.386 |
| Plomo    |       0.128 |
| Plata    |        0.23 |
| Zinc     |        0.39 |
| Aluminio |        0.90 |

Para entender estos números, toma un gramo de cada material a 300 K y ponlo en
un balde de agua a 299 K. El plomo le pasa 0.128 J al agua, y el aluminio le
pasa 0.90 J. La masa y el cambio de temperatura son los mismos, pero la energía
no. Por eso la energía y la temperatura son conceptos distintos. Lo que las
conecta es la capacidad calorífica.

La idea de Dulong y Petit fue mirar el calor específico por átomo. Primero
pasamos de gramos a moles, multiplicando por la masa molar. Para el plomo, que
tiene 207.2 g/mol,

$$
0.128\ \text{J/g K} \times 207.2\ \text{g/mol} = 26.5\ \text{J/mol K}.
$$

Después dividimos entre la constante de los gases, $R = 8.314$ J/mol K, que es
$k_B$ multiplicada por el número de Avogadro. Así queda el calor específico por
átomo en unidades de $k_B$:

| Material | $c$ (J/mol K) | $c/k_B$ |
| -------- | ------------: | ------: |
| Cobre    |          24.5 |    2.95 |
| Plomo    |          26.5 |    3.19 |
| Plata    |          24.8 |    2.98 |
| Zinc     |          25.5 |    3.07 |
| Aluminio |          24.3 |    2.92 |

Ahora los números se parecen mucho, y todos están cerca de 3. Por eso Dulong y
Petit lo enunciaron como una ley: en un sólido, el calor específico por átomo es
siempre el mismo.

A comienzos del siglo XX, las técnicas criogénicas permitieron medir el calor
específico a temperaturas muy bajas, y la ley tuvo problemas. A 300 K el calor
específico es casi constante, como dice la ley. Pero al enfriar el sólido cae
rápido, y tiende a cero cuando $T \to 0$.

{{< svg src="calor-especifico.svg" alt="Calor específico del cobre entre 0 y 500 kelvin, en unidades de kB por átomo. Empieza en cero, sube con forma de S, vale cerca de 1.8 a 100 kelvin y 2.8 a 300 kelvin, y se acerca al valor 3 de Dulong y Petit." caption="Calor específico por átomo del cobre, dividido entre la constante de Boltzmann, según el modelo cuántico de Debye. El eje horizontal es la temperatura en kelvin." >}}

Este comportamiento solo se explica con una teoría cuántica, que veremos pronto.

## Un gas de partículas que interactúan

Supón que hay $N$ moléculas en una caja y que interactúan entre sí. El
hamiltoniano general es

$$
H = \sum_{i=1}^{N} \frac{p_i^2}{2m} + \sum_{i,\,j<i} V(\vec{r}_i, \vec{r}_j). \tag{69}
$$

El segundo término suma las interacciones de todos los pares de moléculas. Las
interacciones de tres cuerpos suelen ser muy pequeñas, y aquí no las incluimos.
La condición $j < i$ evita contar dos veces cada par. También puedes sumar sobre
todos los $i \neq j$ y dividir entre 2:

$$
H = \sum_{i=1}^{N} \frac{p_i^2}{2m} + \frac{1}{2} \sum_{i \neq j} V(\vec{r}_i, \vec{r}_j). \tag{70}
$$

El potencial $V$ puede describir, por ejemplo, las fuerzas de Van der Waals. En
general solo depende de la distancia $r_{ij} = |\vec{r}_i - \vec{r}_j|$ entre
las dos moléculas.

{{< svg src="potencial.svg" alt="Potencial V en función de la distancia r. Es muy grande a distancias cortas, cae rápido hasta un mínimo negativo y luego sube hacia cero a medida que r crece." caption="Forma típica del potencial entre dos moléculas." >}}

De lejos, las moléculas se atraen. Si se acercan demasiado, sus nubes de
electrones se tocan y la interacción se vuelve repulsiva.

La distribución de Gibbs es

$$
P(\vec{r}_1, \ldots, \vec{r}_N, \vec{p}_1, \ldots, \vec{p}_N) = \frac{e^{-\beta H}}{Z}.
$$

El potencial depende solo de las posiciones, y la energía cinética, solo de los
momentos. Por eso la densidad se separa, como antes, en un factor de posiciones
y otro de momentos. Aunque las partículas interactúen, sus momentos siguen
siendo independientes, con la misma distribución que en (35):

$$
P(\vec{p}_i) = \frac{e^{-\beta p_i^2/2m}}{(2\pi m k_B T)^{3/2}}. \tag{71}
$$

Es un resultado notable, y vale porque nuestra teoría es clásica. En la mecánica
cuántica deja de ser cierto.

La función de partición también se separa:

$$
\begin{aligned}
Z = {}&(2\pi m k_B T)^{3N/2} \\
&\times \int d^3\vec{r}_1 \ldots d^3\vec{r}_N\,\exp\left\{-\frac{\beta}{2} \sum_{i \neq j} V(\vec{r}_i, \vec{r}_j)\right\}.
\end{aligned} \tag{72}
$$

Si algún día logras calcular esta integral, avísale a Landi, porque es probable
que ganes un Nobel. Contiene toda la información sobre las moléculas que
interactúan. Eso incluye las **transiciones de fase**: de gas a líquido y de
líquido a sólido.

## La distribución de Maxwell-Boltzmann

Acabamos de ver que los momentos no dependen de las posiciones, aunque haya
interacciones. Para una sola partícula, la distribución es (35):

$$
P(p_x, p_y, p_z) = \frac{e^{-\beta (p_x^2 + p_y^2 + p_z^2)/2m}}{(2\pi m k_B T)^{3/2}}. \tag{73}
$$

Maxwell y Boltzmann llegaron a esta fórmula antes que Gibbs, con otros métodos.
Ellos preferían trabajar con las velocidades, $v_x = p_x/m$. Para cambiar de
variables multiplicamos por el jacobiano, como en el [capítulo
4]({{< relref "/apuntes/física-estadística/4-distribuciones-multivariadas" >}}):

$$
\left|\frac{\partial(p_x, p_y, p_z)}{\partial(v_x, v_y, v_z)}\right| = \begin{vmatrix} m & 0 & 0 \\ 0 & m & 0 \\ 0 & 0 & m \end{vmatrix} = m^3.
$$

Entonces

$$
P(v_x, v_y, v_z) = \left(\frac{m}{2\pi k_B T}\right)^{3/2} e^{-m\beta (v_x^2 + v_y^2 + v_z^2)/2}. \tag{74}
$$

Las componentes de la velocidad también son normales e independientes. Esto solo
vale en una teoría no relativista. Si $v_x$ fuera el 90 % de la velocidad de la
luz, $v_y$ y $v_z$ no podrían tomar cualquier valor, porque la rapidez total no
puede superar la de la luz. A velocidades bajas no hace falta preocuparse por
eso.

Es más interesante la distribución de la rapidez $v$. En coordenadas esféricas,

$$
\begin{aligned}
v_x &= v \sin\theta \cos\phi, \\
v_y &= v \sin\theta \sin\phi, \\
v_z &= v \cos\theta,
\end{aligned} \tag{75}
$$

y el jacobiano es $v^2 \sin\theta$. Por lo tanto,

$$
P(v, \theta, \phi) = \left(\frac{m}{2\pi k_B T}\right)^{3/2} v^2 \sin\theta\,e^{-m\beta v^2/2}. \tag{76}
$$

Otra vez es un producto, así que $v$, $\theta$ y $\phi$ son independientes:

$$
P(v, \theta, \phi) = P(v)\,P(\theta)\,P(\phi), \tag{77}
$$

con

$$
P(\theta) = \frac{\sin\theta}{2}, \qquad P(\phi) = \frac{1}{2\pi}.
$$

El ángulo $\phi$ es uniforme. En cambio, $\theta$ es más probable cerca de
$\pi/2$, porque la esfera tiene más superficie cerca del ecuador.

Lo que queda es la **distribución de Maxwell-Boltzmann** de la rapidez:

$$
P(v) = 4\pi \left(\frac{m}{2\pi k_B T}\right)^{3/2} v^2 \exp\left\{-\frac{m v^2}{2 k_B T}\right\}. \tag{78}
$$

El valor más probable está en el máximo de $P(v)$:

$$
v_{\text{más probable}} = \sqrt{\frac{2 k_B T}{m}}.
$$

Está cerca de la rapidez cuadrática media, pero no es igual. Esta última sale de
$\frac{1}{2} m \langle v^2 \rangle = \frac{3}{2} k_B T$:

$$
\sqrt{\langle v^2 \rangle} = \sqrt{\frac{3 k_B T}{m}}.
$$

{{< svg src="rapidez.svg" alt="Distribución de Maxwell-Boltzmann de la rapidez. Empieza en cero, sube hasta un máximo en la raíz de 2 kB T sobre m y baja con una cola larga. La rapidez cuadrática media, la raíz de 3 kB T sobre m, está un poco a la derecha del máximo." caption="La rapidez más probable y la rapidez cuadrática media en la distribución de Maxwell-Boltzmann." >}}

## La energía libre

Cuando $H$ es una suma de términos independientes, $Z$ es un producto y $\ln Z$
es una suma. Por eso conviene definir la **energía libre de Helmholtz**:

$$
F = -k_B T \ln Z. \tag{79}
$$

Las energías libres de sistemas independientes se suman:

$$
\text{si } H = H_1 + \ldots + H_N, \quad F = F_1 + \ldots + F_N. \tag{80}
$$

El nombre «energía libre» viene de la termodinámica. Más adelante veremos por
qué es «libre».

Para relacionar $F$ con $U$, pasamos la derivada de (50) de $\beta$ a $T$. Como
$\beta = 1/k_B T$,

$$
U = -\frac{\partial}{\partial \beta} \ln Z = k_B T^2 \frac{\partial}{\partial T} \ln Z,
$$

o bien

$$
U = -T^2 \frac{\partial}{\partial T} \left(\frac{F}{T}\right). \tag{81}
$$

En termodinámica, esta es la **relación de Gibbs-Helmholtz**. Si derivas otra
vez y simplificas, obtienes la capacidad calorífica:

$$
C = \frac{\partial U}{\partial T} = -T \frac{\partial^2 F}{\partial T^2}. \tag{82}
$$

## La presión de un gas ideal

La función de partición del gas ideal es (45):

$$
Z = V^N (2\pi m k_B T)^{3N/2}. \tag{83}
$$

Su energía libre es

$$
F = -N k_B T \ln\left[V (2\pi m k_B T)^{3/2}\right]. \tag{84}
$$

A esta fórmula todavía le falta algo. Las partículas de un gas son
indistinguibles, y por eso hay que dividir $Z$ entre $N!$. Lo veremos en el
capítulo 9. Ese factor no depende ni de $T$ ni de $V$, así que no cambia $U$,
$C$ ni la presión.

Si estudiaste termodinámica, quizá recuerdes que la presión sale de la energía
libre:

$$
p = -\frac{\partial F}{\partial V}. \tag{85}
$$

Primero veamos qué da. En (84), solo $\ln V$ depende del volumen:

$$
p = N k_B T \frac{\partial}{\partial V} \ln V = \frac{N k_B T}{V}.
$$

Es la **ley de los gases ideales**:

$$
pV = N k_B T. \tag{86}
$$

### De dónde sale la fórmula de la presión

Ahora demostremos (85) con la teoría de Gibbs. El gas está en un cilindro con un
pistón de área $A$.

{{< svg src="piston.svg" alt="Cilindro con gas cerrado por un pistón de área A. Una fuerza empuja el pistón hacia abajo una distancia delta x." caption="Al bajar el pistón una distancia Δx, el volumen del gas disminuye." >}}

Si empujas el pistón una distancia $\Delta x$, haces un trabajo igual a la
fuerza por la distancia. La fuerza es $pA$, y la energía del gas cambia en

$$
\Delta E = pA\,\Delta x. \tag{87}
$$

El volumen disminuye, así que $A\,\Delta x = -\Delta V$ y $\Delta E = -p\,\Delta
V$. Entonces

$$
\text{presión} = -\frac{\partial H}{\partial V}. \tag{88}
$$

Esta es la presión de un solo microestado. La que mides es la media sobre todos
los microestados:

$$
\begin{aligned}
p &= -\int \frac{\partial H}{\partial V}\,\frac{e^{-\beta H}}{Z}\,\mathcal{D}y \\
&= \frac{1}{\beta Z} \frac{\partial}{\partial V} \int e^{-\beta H}\,\mathcal{D}y \\
&= k_B T \frac{\partial}{\partial V} \ln Z.
\end{aligned}
$$

Como $F = -k_B T \ln Z$, esto es exactamente (85).

Al promediar $\partial H/\partial V$ aparece $\partial F/\partial V$, y no
$\partial U/\partial V$ a temperatura constante. Esto da una idea de por qué la
energía libre es «libre»: no toda la energía sirve para producir presión, porque
una parte se intercambia como calor. La parte disponible es la energía libre.

## La capacidad calorífica es la varianza de la energía

Hay otro resultado importante. Pasamos la derivada de (51) de $T$ a $\beta$:

$$
C = \frac{\partial U}{\partial T} = \frac{\partial \beta}{\partial T} \frac{\partial U}{\partial \beta} = -\frac{1}{k_B T^2} \frac{\partial U}{\partial \beta}. \tag{89}
$$

Ahora usamos (50). Si $Z'$ es la derivada de $Z$ respecto de $\beta$,

$$
C = \frac{1}{k_B T^2} \frac{\partial}{\partial \beta} \left(\frac{Z'}{Z}\right) = \frac{1}{k_B T^2} \left[\frac{Z''}{Z} - \left(\frac{Z'}{Z}\right)^2\right].
$$

Ya sabemos que $Z'/Z = -\langle H \rangle$. El otro término es

$$
\frac{Z''}{Z} = \frac{1}{Z} \frac{\partial^2}{\partial \beta^2} \int e^{-\beta H}\,\mathcal{D}y = \frac{1}{Z} \int H^2 e^{-\beta H}\,\mathcal{D}y = \langle H^2 \rangle.
$$

Por lo tanto,

$$
C = \frac{\partial U}{\partial T} = \frac{1}{k_B T^2} \left[\langle H^2 \rangle - \langle H \rangle^2\right]. \tag{90}
$$

La capacidad calorífica es proporcional a la **varianza** de la energía. Mide
cuánto fluctúa $H$ por el contacto con el baño.

Una varianza nunca es negativa, así que

$$
C = \frac{\partial U}{\partial T} \geq 0. \tag{91}
$$

Es decir, $U$ nunca disminuye cuando aumenta $T$. Un mismo sistema no puede
tener menos energía media cuando está más caliente. La ecuación (91) demuestra
esa idea intuitiva sobre la temperatura.

{{< svg src="energia.svg" alt="Dos gráficos de la energía interna U en función de la temperatura T. En el primero, marcado como posible, U siempre sube. En el segundo, marcado como imposible, U sube y después baja." caption="La energía interna nunca baja al aumentar la temperatura." >}}

Esto no significa que $U$ se duplique cuando duplicas $T$. Eso pasa si $U$ es
proporcional a $T$, como en los ejemplos de este capítulo. Pronto veremos
sistemas en los que $U$ es una función más complicada.

### El límite termodinámico

Si un sistema tiene muchas partes que no interactúan, su energía es una suma de
variables aleatorias independientes: $H = H_1 + \ldots + H_N$. Por el [teorema
del límite
central]({{< relref "/apuntes/física-estadística/3-función-característica" >}}),
$H$ es aproximadamente normal. Su media es $U$ y su varianza sale de (90):

$$
\text{Var}(H) = \langle H^2 \rangle - \langle H \rangle^2 = C k_B T^2. \tag{92}
$$

Entonces

$$
H \sim N(U, C k_B T^2). \tag{93}
$$

Como $U$ y $C$ son extensivas, escribimos $U = Nu$ y $C = Nc$. La desviación
estándar comparada con la media es

$$
\frac{\sqrt{\text{Var}(H)}}{\langle H \rangle} = \frac{\sqrt{N c k_B T^2}}{N u} = \frac{1}{\sqrt{N}}\,\frac{\sqrt{c k_B T^2}}{u}. \tag{94}
$$

Para el gas ideal, $u = \frac{3}{2} k_B T$ y $c = \frac{3}{2} k_B$, y el
cociente es $\sqrt{2/(3N)}$. Con 10 partículas, la energía fluctúa un 26 %. Con
1000, un 2.6 %. Con $10^{22}$, menos de una parte en cien mil millones.

{{< svg src="fluctuaciones.svg" alt="Distribución de la energía dividida entre su media para un gas ideal de 10, 100 y 1000 partículas. Las tres curvas están centradas cerca de 1. Con 10 partículas la curva es baja y ancha. Con 1000 es alta y muy angosta." caption="Distribución de la energía de un gas ideal. El eje horizontal es H/U." >}}

En el límite $N \to \infty$, que se llama **límite termodinámico**, las
fluctuaciones relativas desaparecen. Es la ley de los grandes números: la
energía de un sistema macroscópico tiene, en la práctica, un valor fijo.

Por último, compara esto con el capítulo 3. Las derivadas de $Z$ dan los
momentos de la energía, igual que las de la función característica. Y las
derivadas de $\ln Z = -\beta F$ dan sus cumulantes: la primera da la media, y la
segunda, la varianza. La energía libre cumple el papel de la función generatriz
de cumulantes.
