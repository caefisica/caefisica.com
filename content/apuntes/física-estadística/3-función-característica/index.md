---
title: "Función característica y sumas de variables aleatorias"
description:
  "La función característica, los momentos y los cumulantes, el teorema del
  límite central, la caminata aleatoria y la ecuación de difusión."
lead:
  "La función característica, los momentos y los cumulantes, el teorema del
  límite central, la caminata aleatoria y la ecuación de difusión."
date: 2026-12-10T09:00:00-05:00
draft: false
weight: 30
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 3 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-03" >}}).

Para acompañar la lectura, Landi recomienda el capítulo 7 de Ross, los capítulos
1 y 2 de Tomé y de Oliveira, y el capítulo 1 de _Stochastic Processes in Physics
and Chemistry_, de Van Kampen.

## Función característica

Sea $X$ una variable aleatoria, discreta o continua, con densidad $p(x)$. Su
**función característica** es

$$
G(s) = \langle e^{isX} \rangle = \int_{-\infty}^{\infty} e^{isx}\,p(x)\,dx. \tag{1}
$$

Es la transformada de Fourier de $p(x)$. Si hay varias variables, se escribe
$G_X(s)$ para indicar cuál es. La variable $s$ es auxiliar y no tiene un
significado especial.

La función característica sirve para varias cosas:

- Da todos los momentos $\langle X^n \rangle$ con solo derivar.
- Contiene la misma información que la densidad, y suele ser más fácil de usar.
- Simplifica mucho las sumas de variables independientes.

Como la transformada de Fourier es única, dos variables con la misma función
característica tienen la misma distribución. Para recuperar la densidad se usa
la transformada inversa:

$$
p(x) = \frac{1}{2\pi} \int_{-\infty}^{\infty} e^{-isx}\,G(s)\,ds. \tag{2}
$$

## Cómo obtener los momentos

Desarrollamos la exponencial en serie de Taylor:

$$
e^{isX} = 1 + isX + \frac{(is)^2}{2!} X^2 + \frac{(is)^3}{3!} X^3 + \ldots \tag{3}
$$

La media es lineal, así que podemos promediar cada término:

$$
G(s) = 1 + is \langle X \rangle + \frac{(is)^2}{2!} \langle X^2 \rangle + \ldots \tag{4}
$$

Los momentos aparecen en los coeficientes de la serie. Para despejarlos,
comparamos la serie de Taylor de $G(s)$,

$$
G(s) = \sum_{n=0}^{\infty} \frac{s^n}{n!}\,G^{(n)}(0), \tag{5}
$$

con (4) escrita como una suma:

$$
G(s) = \sum_{n=0}^{\infty} \frac{(is)^n}{n!}\,\langle X^n \rangle. \tag{6}
$$

Aquí $G^{(n)}(0)$ es la derivada $n$-ésima de $G$ evaluada en $s = 0$. Entonces

$$
\langle X^n \rangle = \frac{G^{(n)}(0)}{i^n}. \tag{7}
$$

Con la definición, cada momento exige una integral distinta. Con este método
calculas una sola integral, la de (1), y después derivas. Para usarlo, los
momentos tienen que existir.

## Ejemplo: Bernoulli

Para $X \sim \text{Bern}(p)$,

$$
P(X = 1) = p, \qquad P(X = 0) = q = 1 - p. \tag{8}
$$

La media de $e^{isX}$ tiene dos términos:

$$
G(s) = e^{is \cdot 0}\,q + e^{is \cdot 1}\,p = q + p\,e^{is}. \tag{9}
$$

Al desarrollar la exponencial queda

$$
G(s) = q + p + is\,p + \frac{(is)^2}{2!}\,p + \frac{(is)^3}{3!}\,p + \ldots
$$

Si comparas con (4), todos los momentos son iguales:

$$
\langle X^n \rangle = p, \qquad n = 1, 2, 3, \ldots \tag{10}
$$

Tiene sentido, porque $X$ solo vale 0 o 1 y por eso $X^n = X$.

## Ejemplo: normal estándar

Para $Z \sim N(0, 1)$,

$$
G_Z(s) = \frac{1}{\sqrt{2\pi}} \int_{-\infty}^{\infty} e^{isz - z^2/2}\,dz.
$$

Completamos cuadrados en el exponente:

$$
isz - \frac{z^2}{2} = -\frac{1}{2}(z - is)^2 - \frac{s^2}{2}.
$$

El último término no depende de $z$ y sale de la integral. Con el cambio $y =
z - is$,

$$
G_Z(s) = e^{-s^2/2}\,\frac{1}{\sqrt{2\pi}} \int_{-\infty}^{\infty} e^{-y^2/2}\,dy.
$$

Lo que multiplica a la exponencial es la normalización de la normal, que vale 1.
El cambio de variable desplaza el camino de integración en el plano complejo,
pero el resultado de la integral no cambia. Queda

$$
G_Z(s) = e^{-s^2/2}. \tag{11}
$$

Para hallar los momentos, desarrollamos esta exponencial:

$$
e^{-s^2/2} = 1 - \frac{s^2}{2} + \frac{s^4}{2!\,2^2} - \frac{s^6}{3!\,2^3} + \ldots
$$

No hay potencias impares de $s$, así que los momentos impares son cero:

$$
\langle Z \rangle = \langle Z^3 \rangle = \langle Z^5 \rangle = \ldots = 0. \tag{12}
$$

Los pares salen de comparar cada coeficiente con (4):

$$
\begin{aligned}
\langle Z^2 \rangle &= 1, \\
\langle Z^4 \rangle &= \frac{4!}{2!\,2^2} = 3, \\
\langle Z^6 \rangle &= \frac{6!}{3!\,2^3} = 15.
\end{aligned}
$$

En general,

$$
\langle Z^{2n} \rangle = \frac{(2n)!}{2^n\,n!}. \tag{13}
$$

Aunque parezca raro, este número también cuenta las maneras de agrupar $2n$
personas en $n$ parejas.

## Ejemplo: normal con media y varianza cualesquiera

Una variable $X \sim N(\mu, \sigma^2)$ se obtiene de la normal estándar como
$X = \mu + \sigma Z$. Por lo tanto,

$$
G_X(s) = \langle e^{is(\mu + \sigma Z)} \rangle = e^{is\mu}\,\langle e^{is\sigma Z} \rangle.
$$

El último factor es la función característica de $Z$, pero evaluada en $s\sigma$
en lugar de $s$. Por (11), vale $e^{-s^2\sigma^2/2}$. Entonces

$$
G_X(s) = \exp\left(is\mu - \frac{s^2 \sigma^2}{2}\right). \tag{14}
$$

## Sumas de variables independientes

Sean $X_1, \ldots, X_n$ variables independientes, que pueden tener
distribuciones distintas, y sea

$$
Y = X_1 + \ldots + X_n. \tag{15}
$$

Es el caso de la caminata aleatoria, donde cada $X_i$ es un paso. La media y la
varianza de $Y$ son fáciles, porque se suman:

$$
\begin{aligned}
\langle Y \rangle &= \langle X_1 \rangle + \ldots + \langle X_n \rangle, \\
\text{Var}(Y) &= \text{Var}(X_1) + \ldots + \text{Var}(X_n).
\end{aligned}
\tag{16}
$$

Hallar la densidad de $Y$ es mucho más difícil. En cambio, su función
característica sale en pocas líneas:

$$
\begin{aligned}
G_Y(s) &= \langle e^{is(X_1 + \ldots + X_n)} \rangle \\
&= \langle e^{isX_1} \cdots e^{isX_n} \rangle \\
&= \langle e^{isX_1} \rangle \cdots \langle e^{isX_n} \rangle.
\end{aligned}
$$

En el último paso usamos que las variables son independientes. Es decir,

$$
G_Y(s) = G_{X_1}(s) \cdots G_{X_n}(s). \tag{17}
$$

**La función característica de la suma es el producto de las funciones
características.** Si además todas las variables tienen la misma distribución,

$$
G_Y(s) = [G_X(s)]^n. \tag{18}
$$

### Ejemplo: binomial

Ya vimos que la suma de variables de Bernoulli independientes es binomial:

$$
Y = X_1 + \ldots + X_n \sim \text{Bin}(n, p), \qquad X_i \sim \text{Bern}(p). \tag{19}
$$

Con (9) y (18) obtenemos de inmediato

$$
G_Y(s) = (q + p\,e^{is})^n. \tag{20}
$$

También se puede partir de la definición y usar el teorema del binomio:

$$
\begin{aligned}
G_Y(s) &= \sum_{k=0}^{n} e^{isk} \binom{n}{k} p^k q^{n-k} \\
&= \sum_{k=0}^{n} \binom{n}{k} (p\,e^{is})^k q^{n-k} \\
&= (q + p\,e^{is})^n.
\end{aligned}
$$

### La suma de normales es normal

Sean $X_i \sim N(\mu_i, \sigma_i^2)$ independientes, cada una con su media y su
varianza. Al multiplicar las funciones (14), los exponentes se suman:

$$
G_Y(s) = \exp\left[is(\mu_1 + \ldots + \mu_n) - \frac{s^2}{2}(\sigma_1^2 + \ldots + \sigma_n^2)\right]. \tag{21}
$$

Tiene la misma forma que (14),

$$
G_Y(s) = \exp\left(is\mu - \frac{s^2 \sigma^2}{2}\right), \tag{22}
$$

con

$$
\begin{aligned}
\mu &= \mu_1 + \ldots + \mu_n, \\
\sigma^2 &= \sigma_1^2 + \ldots + \sigma_n^2.
\end{aligned}
\tag{23}
$$

Como la función característica determina la distribución, $Y \sim N(\mu,
\sigma^2)$.

## De la función característica a la densidad

Para volver a una densidad continua hay que calcular la integral (2), y muchas
veces se necesita el teorema de los residuos. Con variables discretas es más
simple.

### Ejemplo: una delta

Si $p(x) = \delta(x - x_0)$, la variable siempre vale $x_0$ y

$$
G(s) = \int_{-\infty}^{\infty} e^{isx}\,\delta(x - x_0)\,dx = e^{isx_0}. \tag{24}
$$

La transformada inversa da

$$
p(x) = \frac{1}{2\pi} \int_{-\infty}^{\infty} e^{-is(x - x_0)}\,ds = \delta(x - x_0),
$$

que es la [representación integral de la
delta]({{< relref "/apuntes/física-estadística/2-variables-aleatorias-continuas#representación-integral" >}}).

### Ejemplo: de vuelta a la binomial

Partimos de (20) y la desarrollamos con el teorema del binomio:

$$
e^{-isx}\,(q + p\,e^{is})^n = \sum_{k=0}^{n} \binom{n}{k} p^k q^{n-k}\,e^{is(k - x)}.
$$

Al integrar en $s$ y dividir entre $2\pi$, cada exponencial se convierte en una
delta:

$$
p(x) = \sum_{k=0}^{n} \binom{n}{k} p^k q^{n-k}\,\delta(x - k). \tag{25}
$$

La transformada inversa de una variable discreta da su distribución escrita como
una suma de deltas.

## Demostración del cambio de variables

En el capítulo anterior quedó pendiente demostrar la [fórmula
general]({{< relref "/apuntes/física-estadística/2-variables-aleatorias-continuas#fórmula-general" >}})
para $Y = f(X)$:

$$
p_Y(y) = \int_{-\infty}^{\infty} \delta(y - f(x))\,p_X(x)\,dx. \tag{26}
$$

Empezamos con la función característica de $Y$:

$$
G_Y(s) = \langle e^{isf(X)} \rangle = \int_{-\infty}^{\infty} e^{isf(x)}\,p_X(x)\,dx.
$$

La densidad de $Y$ es su transformada inversa. Reemplazamos $G_Y$ e
intercambiamos las integrales:

$$
\begin{aligned}
p_Y(y) &= \frac{1}{2\pi} \int_{-\infty}^{\infty} e^{-isy}\,G_Y(s)\,ds \\
&= \int_{-\infty}^{\infty} p_X(x) \left[\frac{1}{2\pi} \int_{-\infty}^{\infty} e^{-is(y - f(x))}\,ds\right] dx.
\end{aligned}
$$

El corchete es $\delta(y - f(x))$, y con eso queda demostrada (26).

## Cumulantes

El logaritmo de la función característica se llama **función generadora de
cumulantes**:

$$
C(s) = \ln G(s) = \ln \langle e^{isX} \rangle. \tag{27}
$$

También se puede desarrollar en serie. Si tomas el logaritmo de (4) y agrupas
las potencias de $s$, los primeros términos son

$$
\begin{aligned}
C(s) = {} & is\,\langle X \rangle + \frac{(is)^2}{2!} \left[\langle X^2 \rangle - \langle X \rangle^2\right] \\
& {} + \frac{(is)^3}{3!} \left[\langle X^3 \rangle - 3 \langle X^2 \rangle \langle X \rangle + 2 \langle X \rangle^3\right] + \ldots
\end{aligned}
\tag{28}
$$

Cada coeficiente es una combinación de momentos que se llama **cumulante**. Los
cuatro primeros son

$$
\begin{aligned}
\kappa_1 &= \langle X \rangle, \\
\kappa_2 &= \langle X^2 \rangle - \langle X \rangle^2 = \text{Var}(X), \\
\kappa_3 &= \langle X^3 \rangle - 3 \langle X^2 \rangle \langle X \rangle + 2 \langle X \rangle^3, \\
\kappa_4 &= \langle X^4 \rangle - 4 \langle X \rangle \langle X^3 \rangle - 3 \langle X^2 \rangle^2 \\
&\quad {} + 12 \langle X \rangle^2 \langle X^2 \rangle - 6 \langle X \rangle^4.
\end{aligned}
\tag{29}
$$

Los dos primeros ya los conoces: son la media y la varianza.

### Los cumulantes se suman

Sea $Y = X_1 + \ldots + X_n$, con variables independientes. El logaritmo
convierte el producto (17) en una suma:

$$
C_Y(s) = C_{X_1}(s) + \ldots + C_{X_n}(s). \tag{30}
$$

Escribimos cada función con sus cumulantes,

$$
C_X(s) = \sum_{j=1}^{\infty} \frac{(is)^j}{j!}\,\kappa_j(X), \tag{31}
$$

y comparamos las potencias de $s$:

$$
\kappa_j(Y) = \kappa_j(X_1) + \ldots + \kappa_j(X_n). \tag{32}
$$

Ya sabíamos que la media y la varianza se suman. Ahora vemos que lo mismo pasa
con los cumulantes de cualquier orden. En física, una cantidad que se suma de
esta manera se llama **extensiva**.

Además, si $c$ es una constante, $C_{cX}(s) = C_X(cs)$ y por lo tanto

$$
\kappa_j(cX) = c^j\,\kappa_j(X). \tag{32'}
$$

### Cumulantes de la normal y de la delta

Para $X \sim N(\mu, \sigma^2)$, el logaritmo de (14) es

$$
C(s) = is\mu - \frac{s^2 \sigma^2}{2}. \tag{34}
$$

Es un polinomio de grado 2. La normal solo tiene dos cumulantes distintos de
cero, la media y la varianza. Todos los demás son cero.

En el límite $\sigma \to 0$ se obtiene la delta $\delta(x - \mu)$, con $C(s) =
is\mu$. Su único cumulante es la media.

¿Hay una distribución con exactamente 3, 4 o 5 cumulantes? No. Si $C(s)$ fuera
un polinomio de grado mayor que 2, la densidad tomaría valores negativos en
algún lugar. Este resultado se conoce como teorema de Marcinkiewicz. Solo hay
tres casos:

- La delta tiene a lo más un cumulante.
- La normal tiene cumulantes solo hasta el segundo.
- Cualquier otra distribución con todos sus cumulantes definidos tiene infinitos
  distintos de cero.

## Teorema del límite central

Ahora podemos ver por qué la normal es tan importante. Sean $X_1, \ldots, X_N$
variables independientes y sea $Y$ su promedio:

$$
Y = \frac{X_1 + \ldots + X_N}{N}. \tag{35}
$$

El **teorema del límite central** dice que, si $N$ es muy grande, $Y$ es
aproximadamente normal:

$$
Y \sim N(\mu, \sigma^2). \tag{36}
$$

Las variables $X_i$ no tienen que ser normales. Basta con que su varianza sea
finita y que ninguna domine la suma. Los parámetros son la media y la varianza
de $Y$:

$$
\mu = \frac{\langle X_1 \rangle + \ldots + \langle X_N \rangle}{N}, \tag{37}
$$

$$
\sigma^2 = \frac{\text{Var}(X_1) + \ldots + \text{Var}(X_N)}{N^2}. \tag{38}
$$

En la varianza aparece $N^2$ porque $\text{Var}(cX) = c^2\,\text{Var}(X)$.

Si una cantidad es la suma de muchos efectos independientes, su distribución es
aproximadamente gaussiana. Por eso en los experimentos de física se suele
suponer que los errores son gaussianos.

{{< svg src="limite-central.svg" alt="Densidades de la suma de 1, 4 y 30 variables exponenciales, desplazadas para tener media 0 y escaladas para tener varianza 1, junto a la normal estándar. Con N = 1 la curva empieza en un pico y solo decae. Con N = 4 ya tiene forma de campana inclinada. Con N = 30 ya está cerca de la normal." caption="Suma de N variables exponenciales, llevada a media 0 y varianza 1. La curva simétrica es la normal." >}}

### Demostración

Conviene empezar con una variable un poco distinta:

$$
R = \frac{X_1 + \ldots + X_N}{\sqrt{N}}, \qquad Y = \frac{R}{\sqrt{N}}. \tag{39}
$$

Para simplificar, suponemos que todas las $X_i$ tienen la misma distribución y
que sus cumulantes existen. Por (32) y (32'), los cumulantes de $R$ son

$$
\kappa_j(R) = N\,\frac{\kappa_j(X)}{N^{j/2}} = \frac{\kappa_j(X)}{N^{j/2 - 1}}. \tag{40}
$$

Los primeros son

$$
\begin{aligned}
\kappa_1(R) &= \sqrt{N}\,\kappa_1(X), \\
\kappa_2(R) &= \kappa_2(X), \\
\kappa_3(R) &= \frac{\kappa_3(X)}{\sqrt{N}}, \\
\kappa_4(R) &= \frac{\kappa_4(X)}{N}.
\end{aligned}
\tag{41}
$$

Cuando $N$ crece, todos los cumulantes desde el tercero tienden a cero. Solo
quedan la media y la varianza, y la distribución que tiene solo esos dos
cumulantes es la normal. Entonces $R$ es aproximadamente normal y también lo es
$Y = R/\sqrt{N}$.

### Ley de los grandes números

Si las $X_i$ tienen la misma distribución, (37) y (38) se reducen a

$$
\begin{aligned}
\langle Y \rangle &= \langle X \rangle, \\
\text{Var}(Y) &= \frac{\text{Var}(X)}{N}.
\end{aligned}
\tag{42}
$$

Cuando $N \to \infty$, la varianza también desaparece y solo queda la media:

$$
\lim_{N \to \infty} \frac{X_1 + \ldots + X_N}{N} = \langle X \rangle. \tag{43}
$$

Esta es la **ley de los grandes números**: el promedio de muchas variables
independientes tiende a la media. La distribución de $Y$ se convierte en una
delta.

Esto explica por qué en termodinámica medimos cantidades que parecen no tener
azar. La respuesta de un sistema es una variable aleatoria, pero el número de
partículas es tan grande que las fluctuaciones no se notan.

### Ejemplo: binomial y Poisson

Una variable binomial es la suma de $n$ variables de Bernoulli:

$$
Y = X_1 + \ldots + X_n \sim \text{Bin}(n, p). \tag{47}
$$

Por el teorema del límite central, cuando $n$ es grande $Y$ es aproximadamente
$N(\mu, \sigma^2)$, con

$$
\begin{aligned}
\mu &= np, \\
\sigma^2 &= np(1 - p).
\end{aligned}
\tag{48}
$$

También vimos que la binomial tiende a $\text{Pois}(\lambda)$ cuando $n \to
\infty$ y $p \to 0$ con $\lambda = np$ fijo. Por eso, si $\lambda$ es grande, la
distribución de Poisson se parece a una normal con $\mu = \lambda$ y $\sigma^2 =
\lambda$.

## Caminata aleatoria

Si $X_i$ es el paso que da un caminante en el instante $i$, su posición después
de $t$ pasos es

$$
Y_t = X_1 + X_2 + \ldots + X_t. \tag{49}
$$

Si los pasos son independientes, la media y la varianza se suman:

$$
\begin{aligned}
\langle Y_t \rangle &= \langle X_1 \rangle + \ldots + \langle X_t \rangle, \\
\text{Var}(Y_t) &= \text{Var}(X_1) + \ldots + \text{Var}(X_t).
\end{aligned}
\tag{50}
$$

Veamos un caso concreto. En cada instante el caminante puede ir a la derecha, ir
a la izquierda o quedarse quieto:

$$
\begin{aligned}
P(X_i = 1) &= p_+, \\
P(X_i = -1) &= p_-, \\
P(X_i = 0) &= p_0 = 1 - p_+ - p_-.
\end{aligned}
\tag{51}
$$

Los momentos de un paso son

$$
\begin{aligned}
\mu &= \langle X_i \rangle = p_+ - p_-, \\
\langle X_i^2 \rangle &= p_+ + p_-,
\end{aligned}
\tag{52}
$$

y su varianza es $\sigma^2 = (p_+ + p_-) - (p_+ - p_-)^2$. Después de $t$ pasos,

$$
\begin{aligned}
\langle Y_t \rangle &= \mu t, \\
\text{Var}(Y_t) &= \sigma^2 t.
\end{aligned}
\tag{53}
$$

### Distribución exacta

La función característica de un paso es

$$
G_{X_i}(s) = p_0 + p_+\,e^{is} + p_-\,e^{-is}, \tag{54}
$$

y por (18), la de $Y_t$ es

$$
G_{Y_t}(s) = \left(p_0 + p_+\,e^{is} + p_-\,e^{-is}\right)^t. \tag{55}
$$

Para obtener las probabilidades hay que desarrollar esta potencia. Con solo dos
pasos,

$$
\begin{aligned}
G_{Y_2}(s) = {} & p_0^2 + 2 p_+ p_- + p_+^2\,e^{2is} + p_-^2\,e^{-2is} \\
& {} + 2 p_0 p_+\,e^{is} + 2 p_0 p_-\,e^{-is}.
\end{aligned}
\tag{56}
$$

Por (24), cada término $e^{isk}$ corresponde a una delta en $k$:

$$
\frac{1}{2\pi} \int_{-\infty}^{\infty} e^{-isy}\,e^{isk}\,ds = \delta(y - k). \tag{57}
$$

La densidad después de dos pasos es, entonces,

$$
\begin{aligned}
p_{Y_2}(y) = {} & (p_0^2 + 2 p_+ p_-)\,\delta(y) \\
& {} + p_+^2\,\delta(y - 2) + p_-^2\,\delta(y + 2) \\
& {} + 2 p_0 p_+\,\delta(y - 1) + 2 p_0 p_-\,\delta(y + 1).
\end{aligned}
\tag{58}
$$

Cada coeficiente es una probabilidad. Por ejemplo, para terminar donde empezó,
el caminante se queda quieto dos veces, con probabilidad $p_0^2$, o da un paso a
cada lado, en cualquiera de los dos órdenes, con probabilidad $2 p_+ p_-$.

### Muchos pasos

Con más pasos, la expresión exacta se complica rápido. Pero si $t$ es grande, el
teorema del límite central dice que $Y_t$ es aproximadamente normal, y ya
conocemos su media y su varianza por (53):

$$
p_{Y_t}(y) = \frac{1}{\sqrt{2\pi\sigma^2 t}} \exp\left[-\frac{(y - \mu t)^2}{2\sigma^2 t}\right]. \tag{59}
$$

{{< svg src="caminata.svg" alt="Dos gráficos de barras con la probabilidad de cada posición y la curva normal de la misma media y varianza. Con 2 pasos las barras se apartan de la curva. Con 20 pasos las barras siguen la curva de cerca." caption="Probabilidad exacta de cada posición (barras) y aproximación normal (curva), con probabilidad 0.5 de ir a la derecha, 0.2 de ir a la izquierda y 0.3 de quedarse quieto." >}}

## Ecuación de difusión

La fórmula (59) también describe el límite continuo, en el que los pasos son muy
pequeños y ocurren en intervalos de tiempo muy cortos. En ese límite, la
densidad $p(y, t)$ cumple la **ecuación de difusión**:

$$
\frac{\partial p}{\partial t} = -\mu\,\frac{\partial p}{\partial y} +
\frac{\sigma^2}{2}\,\frac{\partial^2 p}{\partial y^2}. \tag{60}
$$

El primer término es la **deriva**, que desplaza la distribución. El segundo es
la **difusión**, que la ensancha.

{{< svg src="difusion.svg" alt="Tres densidades normales en los tiempos 1, 4 y 9. El centro se mueve a la derecha, de 1 a 4 y a 9, y la curva se vuelve más baja y más ancha." caption="Solución de la ecuación de difusión con μ = 1 y σ = 1. El centro avanza como t y el ancho crece como la raíz de t." >}}

Puedes comprobar que (59) es solución si la reemplazas en (60). Otra opción es
resolver la ecuación desde cero con la función característica. Escribimos

$$
p(y, t) = \frac{1}{2\pi} \int_{-\infty}^{\infty} e^{-isy}\,G(s, t)\,ds. \tag{61}
$$

La derivada en el tiempo solo actúa sobre $G$:

$$
\frac{\partial p}{\partial t} = \frac{1}{2\pi} \int_{-\infty}^{\infty} e^{-isy}\,\frac{\partial G}{\partial t}\,ds. \tag{62}
$$

Cada derivada en $y$ agrega un factor $-is$:

$$
\frac{\partial p}{\partial y} = \frac{1}{2\pi} \int_{-\infty}^{\infty} (-is)\,e^{-isy}\,G(s, t)\,ds, \tag{63}
$$

$$
\frac{\partial^2 p}{\partial y^2} = \frac{1}{2\pi} \int_{-\infty}^{\infty} (-s^2)\,e^{-isy}\,G(s, t)\,ds. \tag{64}
$$

Reemplazamos todo en (60). Como la transformada de Fourier es única, los
integrandos de ambos lados tienen que ser iguales:

$$
\frac{\partial G}{\partial t} = \left(is\mu - \frac{s^2 \sigma^2}{2}\right) G. \tag{65}
$$

La ecuación con derivadas en $y$ y en $t$ se convirtió en una que solo tiene
derivadas en $t$. Su solución es una exponencial:

$$
G(s, t) = G_0(s)\,\exp\left[\left(is\mu - \frac{s^2 \sigma^2}{2}\right) t\right]. \tag{66}
$$

La función $G_0(s)$ depende de la condición inicial. Si el caminante parte de
$y = 0$, entonces $p(y, 0) = \delta(y)$ y, por (24), $G_0(s) = 1$. Queda

$$
G(s, t) = \exp\left(is\mu t - \frac{s^2 \sigma^2 t}{2}\right). \tag{67}
$$

Es la función característica (14) de una normal con media $\mu t$ y varianza
$\sigma^2 t$. Por lo tanto, $p(y, t)$ es la densidad (59).
