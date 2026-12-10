---
title: "Distribuciones multivariadas"
description:
  "La covarianza y la correlación, la normal multivariada, el cambio de varias
  variables, la distribución de Cauchy y la de Maxwell-Boltzmann."
lead:
  "La covarianza y la correlación, la normal multivariada, el cambio de varias
  variables, la distribución de Cauchy y la de Maxwell-Boltzmann."
date: 2026-12-10T09:30:00-05:00
draft: false
weight: 40
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 4 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-04" >}}).

Para acompañar la lectura, Landi recomienda el capítulo 1 de Tomé y de Oliveira,
y los capítulos 6 y 7 de Ross.

## Covarianza

La **covarianza** de dos variables aleatorias $X$ y $Y$ es

$$
\text{Cov}(X, Y) = \langle XY \rangle - \langle X \rangle \langle Y \rangle. \tag{1}
$$

Si $X$ y $Y$ son independientes, $\langle XY \rangle = \langle X \rangle \langle
Y \rangle$ y la covarianza es cero. Por eso sirve para medir cuánto se
relacionan dos variables.

Estas propiedades salen directamente de (1), y puedes comprobarlas. Aquí $c$ es
una constante:

$$
\text{Cov}(X, X) = \text{Var}(X) \tag{2a}
$$

$$
\text{Cov}(X, Y) = \text{Cov}(Y, X) \tag{2b}
$$

$$
\text{Cov}(X, c) = 0 \tag{2c}
$$

$$
\text{Cov}(cX, Y) = c\,\text{Cov}(X, Y) \tag{2d}
$$

$$
\text{Cov}(X, Y + Z) = \text{Cov}(X, Y) + \text{Cov}(X, Z) \tag{2e}
$$

Las dos últimas dicen que la covarianza es **bilineal**: si dejas fija una de
las variables, es lineal en la otra. Con dos sumas, aparecen todas las parejas:

$$
\begin{aligned}
\text{Cov}(X + Y, Z + W) = {} & \text{Cov}(X, Z) + \text{Cov}(Y, Z) \\
& {} + \text{Cov}(X, W) + \text{Cov}(Y, W).
\end{aligned}
\tag{3}
$$

En general,

$$
\text{Cov}\left(\sum_{i=1}^{n} a_i X_i, \sum_{j=1}^{m} b_j Y_j\right) = \sum_{i=1}^{n} \sum_{j=1}^{m} a_i b_j\,\text{Cov}(X_i, Y_j). \tag{4}
$$

### Varianza de una suma

La varianza de $X_1 + X_2$ es la covarianza de esa suma consigo misma. Al
desarrollarla con (3), el término $\text{Cov}(X_1, X_2)$ aparece dos veces:

$$
\text{Var}(X_1 + X_2) = \text{Var}(X_1) + \text{Var}(X_2) + 2\,\text{Cov}(X_1, X_2). \tag{5}
$$

Si las variables son independientes, la covarianza es cero y las varianzas se
suman, como ya sabíamos. Si no lo son, hay que incluir el último término. Con
$N$ variables,

$$
\text{Var}(X_1 + \ldots + X_N) = \sum_{i=1}^{N} \text{Var}(X_i) + 2 \sum_{i<j} \text{Cov}(X_i, X_j). \tag{6}
$$

La última suma cuenta cada pareja una sola vez, y por eso lleva un 2 adelante.

### Covarianza cero no implica independencia

Dos variables independientes siempre tienen covarianza cero. Lo contrario es
falso en general. Por ejemplo, sea $Z \sim N(0, 1)$ y definamos $X = Z$ y $Y =
Z^2$. Son muy dependientes: si conoces $X$, conoces $Y$ exactamente. Sin
embargo,

$$
\text{Cov}(X, Y) = \langle Z^3 \rangle - \langle Z \rangle \langle Z^2 \rangle = 0,
$$

porque los momentos impares de $Z$ son cero.

## Correlación

Si $X$ y $Y$ tienen unidades, la covarianza también las tiene. Para comparar
casos distintos conviene una cantidad sin unidades, la **correlación**:

$$
\text{Corr}(X, Y) = \frac{\text{Cov}(X, Y)}{\text{SD}(X)\,\text{SD}(Y)}, \tag{7}
$$

donde $\text{SD}(X) = \sqrt{\text{Var}(X)}$ es la desviación estándar. La
correlación siempre está entre $-1$ y 1:

$$
-1 \leq \text{Corr}(X, Y) \leq 1. \tag{8}
$$

Su signo se interpreta así:

- Si es positiva, cuando $X$ está por encima de su media, $Y$ también tiende a
  estar por encima de la suya.
- Si es negativa, cuando $X$ está por encima de su media, $Y$ tiende a estar por
  debajo de la suya.
- Si es cero, se dice que las variables no están correlacionadas.

### Demostración de la desigualdad

La desigualdad (8) equivale a

$$
[\text{Cov}(X, Y)]^2 \leq \text{Var}(X)\,\text{Var}(Y), \tag{9}
$$

que es una forma de la desigualdad de Cauchy-Schwarz. Para demostrarla,
definimos $Z = X - cY$, con $c$ constante. Como una varianza nunca es negativa,
(5) da

$$
\text{Var}(Z) = \text{Var}(X) + c^2\,\text{Var}(Y) - 2c\,\text{Cov}(X, Y) \geq 0.
$$

Esto vale para cualquier $c$. Elegimos $c = \text{Cov}(X, Y) / \text{Var}(Y)$ y
queda

$$
\text{Var}(X) - \frac{[\text{Cov}(X, Y)]^2}{\text{Var}(Y)} \geq 0,
$$

que es (9).

## Matriz de covarianza

Si tienes varias variables $x_1, \ldots, x_N$, puedes reunir todas sus
covarianzas en una matriz, la **matriz de covarianza**:

$$
\Theta_{ij} = \text{Cov}(x_i, x_j). \tag{10}
$$

Con $N = 2$ es

$$
\Theta = \begin{bmatrix}
\text{Cov}(x_1, x_1) & \text{Cov}(x_1, x_2) \\
\text{Cov}(x_2, x_1) & \text{Cov}(x_2, x_2)
\end{bmatrix}. \tag{11}
$$

En la diagonal están las varianzas. Si las variables son independientes, todo lo
que está fuera de la diagonal es cero. Además, por (2b), la matriz es simétrica:

$$
\Theta^T = \Theta. \tag{12}
$$

También se puede escribir con vectores. Reunimos las variables en un vector
columna:

$$
x = \begin{bmatrix} x_1 \\ \vdots \\ x_N \end{bmatrix}, \qquad
x^T = \begin{bmatrix} x_1 & \cdots & x_N \end{bmatrix}. \tag{13}
$$

El **producto interno** de $x$ consigo mismo es un número:

$$
x^T x = x_1^2 + \ldots + x_N^2. \tag{14}
$$

En el orden contrario se obtiene el **producto externo**, que es una matriz:

$$
x x^T = \begin{bmatrix}
x_1^2 & x_1 x_2 & \cdots & x_1 x_N \\
x_2 x_1 & x_2^2 & \cdots & x_2 x_N \\
\vdots & \vdots & \ddots & \vdots \\
x_N x_1 & x_N x_2 & \cdots & x_N^2
\end{bmatrix}. \tag{15}
$$

Sus elementos son

$$
(x x^T)_{ij} = x_i x_j. \tag{16}
$$

Para promediar una matriz se promedia cada elemento:

$$
\langle x x^T \rangle = \begin{bmatrix}
\langle x_1^2 \rangle & \langle x_1 x_2 \rangle & \cdots \\
\langle x_2 x_1 \rangle & \langle x_2^2 \rangle & \cdots \\
\vdots & \vdots & \ddots
\end{bmatrix}. \tag{17}
$$

Para llegar a la covarianza solo falta restar $\langle x_i \rangle \langle x_j
\rangle$ en cada lugar. Entonces

$$
\Theta = \langle x x^T \rangle - \langle x \rangle \langle x \rangle^T. \tag{18}
$$

Si la notación con vectores te confunde, piensa en cada elemento. La ecuación
(18) dice lo mismo que (10):

$$
\Theta_{ij} = \langle x_i x_j \rangle - \langle x_i \rangle \langle x_j \rangle. \tag{19}
$$

## Normal multivariada

Empezamos con dos normales estándar independientes, $z_1$ y $z_2$. Cada una
tiene varianza 1 y su covarianza es cero, así que su matriz de covarianza es la
identidad:

$$
\Theta(z) = \begin{bmatrix} 1 & 0 \\ 0 & 1 \end{bmatrix} = I_2. \tag{20}
$$

Se escribe $z \sim N(0, I_2)$: el vector $z$ tiene una distribución normal
multivariada con media cero y matriz de covarianza $I_2$.

Para obtener variables normales correlacionadas, mezclamos $z_1$ y $z_2$:

$$
\begin{aligned}
x_1 &= q_{11} z_1 + q_{12} z_2 + \mu_1, \\
x_2 &= q_{21} z_1 + q_{22} z_2 + \mu_2.
\end{aligned}
\tag{21}
$$

Los coeficientes $q_{ij}$ y $\mu_i$ son constantes. Como $z_1$ y $z_2$ aparecen
en las dos ecuaciones, $x_1$ y $x_2$ en general están correlacionadas:

$$
\begin{aligned}
\text{Cov}(x_1, x_2) &= q_{11} q_{21}\,\text{Cov}(z_1, z_1) + q_{12} q_{22}\,\text{Cov}(z_2, z_2) \\
&= q_{11} q_{21} + q_{12} q_{22}.
\end{aligned}
\tag{22}
$$

El caso extremo es $x_1 = x_2 = z_1$, donde la correlación es 1.

### Con matrices

La ecuación (21) se puede escribir para cualquier número de variables:

$$
x = Qz + \mu. \tag{23}
$$

Con dos variables,

$$
\mu = \begin{bmatrix} \mu_1 \\ \mu_2 \end{bmatrix}, \qquad
Q = \begin{bmatrix} q_{11} & q_{12} \\ q_{21} & q_{22} \end{bmatrix}. \tag{24}
$$

Como $\langle z \rangle = 0$, la media de $x$ es

$$
\langle x \rangle = Q \langle z \rangle + \mu = \mu. \tag{25}
$$

Para hallar la matriz de covarianza, calculamos primero

$$
\begin{aligned}
x x^T &= (Qz + \mu)(z^T Q^T + \mu^T) \\
&= Q z z^T Q^T + Q z \mu^T + \mu z^T Q^T + \mu \mu^T.
\end{aligned}
$$

Al promediar, los dos términos del medio desaparecen, porque $\langle z
\rangle = 0$. En el primero usamos que $\langle z z^T \rangle$ es la identidad:

$$
\langle x x^T \rangle = Q Q^T + \mu \mu^T. \tag{26}
$$

Según (18), falta restar $\langle x \rangle \langle x \rangle^T = \mu \mu^T$.
Queda

$$
\Theta(x) = Q Q^T. \tag{27}
$$

Podemos comprobarlo con dos variables:

$$
Q Q^T = \begin{bmatrix}
q_{11}^2 + q_{12}^2 & q_{11} q_{21} + q_{12} q_{22} \\
q_{21} q_{11} + q_{22} q_{12} & q_{21}^2 + q_{22}^2
\end{bmatrix}. \tag{28}
$$

Fuera de la diagonal está la covarianza que calculamos en (22). En la diagonal
están las varianzas de $x_1$ y $x_2$.

### Caso general

Una normal multivariada queda definida por su vector de medias $\mu$ y su matriz
de covarianza $\Theta$:

$$
x = \begin{bmatrix} x_1 \\ \vdots \\ x_N \end{bmatrix} \sim N(\mu, \Theta). \tag{29}
$$

El vector $\mu$ puede ser cualquiera. La matriz $\Theta$ tiene que ser simétrica
y sus valores propios no pueden ser negativos. La razón es que, para cualquier
vector constante $a$, el número $a^T \Theta a$ es la varianza de $a^T x$. Si
algún valor propio es cero, una de las variables se puede calcular a partir de
las otras y no hay una densidad. Por eso, desde aquí suponemos que todos son
mayores que cero. Una matriz simétrica así se llama **definida positiva**.

Toda matriz definida positiva se puede escribir como $Q Q^T$. Si se elige $Q$
triangular, es la **descomposición de Cholesky**. Se parece a sacar la raíz
cuadrada de un número positivo.

### Densidad

Como las $z_i$ son independientes, su densidad conjunta es el producto de las
densidades:

$$
p_z(z) = \frac{1}{\sqrt{(2\pi)^N}} \exp\left(-\frac{1}{2} z^T z\right).
$$

Esta es la densidad de $N(0, I_N)$. La de $N(\mu, \Theta)$ es

$$
p_x(x) = \frac{1}{\sqrt{(2\pi)^N \det \Theta}} \exp\left[-\frac{1}{2} (x - \mu)^T\,\Theta^{-1} (x - \mu)\right]. \tag{29'}
$$

Si $\mu = 0$ y $\Theta = I_N$, se recupera la densidad de $z$. La
[demostración](#demostración-de-la-densidad-normal) está al final del capítulo.

### Ejemplo: dos variables

Llamamos $\sigma_1^2$ y $\sigma_2^2$ a las varianzas, y $\rho$ a la correlación:

$$
\rho = \frac{\text{Cov}(x_1, x_2)}{\sigma_1 \sigma_2}.
$$

Con esta notación,

$$
\Theta = \begin{bmatrix}
\sigma_1^2 & \rho \sigma_1 \sigma_2 \\
\rho \sigma_1 \sigma_2 & \sigma_2^2
\end{bmatrix}, \qquad
\det \Theta = \sigma_1^2 \sigma_2^2 (1 - \rho^2).
$$

En (29') aparece la inversa de $\Theta$. Para una matriz de $2 \times 2$,

$$
\begin{bmatrix} a & b \\ c & d \end{bmatrix}^{-1} = \frac{1}{ad - bc} \begin{bmatrix} d & -b \\ -c & a \end{bmatrix},
$$

y por lo tanto

$$
\Theta^{-1} = \frac{1}{\sigma_1^2 \sigma_2^2 (1 - \rho^2)} \begin{bmatrix}
\sigma_2^2 & -\rho \sigma_1 \sigma_2 \\
-\rho \sigma_1 \sigma_2 & \sigma_1^2
\end{bmatrix}.
$$

Sea $y = x - \mu$. Al multiplicar,

$$
y^T\,\Theta^{-1} y = \frac{1}{1 - \rho^2} \left(\frac{y_1^2}{\sigma_1^2} - \frac{2\rho y_1 y_2}{\sigma_1 \sigma_2} + \frac{y_2^2}{\sigma_2^2}\right).
$$

La densidad de la normal de dos variables es, entonces,

$$
p_x(x) = \frac{1}{2\pi \sigma_1 \sigma_2 \sqrt{1 - \rho^2}} \exp\left[-\frac{1}{2(1 - \rho^2)} \left(\frac{y_1^2}{\sigma_1^2} - \frac{2\rho y_1 y_2}{\sigma_1 \sigma_2} + \frac{y_2^2}{\sigma_2^2}\right)\right].
$$

{{< svg src="bivariada.svg" alt="Tres nubes de puntos de una normal de dos variables. Con correlación −0.8 la nube es alargada y baja hacia la derecha. Con correlación 0 es redonda. Con correlación 0.8 es alargada y sube hacia la derecha." caption="Muestras de una normal de dos variables con varianzas iguales a 1. En cada elipse la densidad es constante." >}}

Si $\rho = 0$, el término cruzado desaparece y la densidad es el producto de dos
normales. Es decir, si dos variables tienen una densidad normal conjunta y su
covarianza es cero, sí son independientes.

## Cambio de varias variables

En el capítulo anterior
[demostramos]({{< relref "/apuntes/física-estadística/3-función-característica#demostración-del-cambio-de-variables" >}})
la fórmula para hallar la densidad de $Y = f(X)$:

$$
p_Y(y) = \int_{-\infty}^{\infty} \delta(y - f(x))\,p_X(x)\,dx. \tag{30}
$$

Con más variables, la fórmula tiene la misma estructura. Si $Z = f(X, Y)$,

$$
p_Z(z) = \int \delta(z - f(x, y))\,p_{X,Y}(x, y)\,dx\,dy. \tag{31}
$$

Se demuestra igual que (30), con la función característica. Y si quieres pasar
de $X$ y $Y$ a dos variables nuevas, $Z = f(X, Y)$ y $W = g(X, Y)$, usas dos
deltas:

$$
p_{Z,W}(z, w) = \int \delta(z - f(x, y))\,\delta(w - g(x, y))\,p_{X,Y}(x, y)\,dx\,dy. \tag{32}
$$

Si integras (32) en $w$, obtienes (31).

## Distribución de Cauchy

Sean $X$ y $Y$ dos normales estándar independientes. Su cociente

$$
T = \frac{X}{Y} \tag{33}
$$

tiene la **distribución de Cauchy**, $T \sim \text{Cauchy}(0, 1)$. Para hallar
su densidad usamos (31):

$$
p_T(t) = \int \delta\left(t - \frac{x}{y}\right) p_X(x)\,p_Y(y)\,dx\,dy. \tag{34}
$$

Primero integramos en $x$. Recuerda que

$$
\delta(ax) = \frac{\delta(x)}{|a|}, \tag{35}
$$

así que

$$
\delta\left(t - \frac{x}{y}\right) = \delta\left(\frac{ty - x}{y}\right) = |y|\,\delta(ty - x). \tag{36}
$$

La delta reemplaza $x$ por $ty$:

$$
\begin{aligned}
p_T(t) &= \int_{-\infty}^{\infty} |y|\,p_X(ty)\,p_Y(y)\,dy \\
&= \frac{1}{2\pi} \int_{-\infty}^{\infty} |y|\,e^{-y^2 (1 + t^2)/2}\,dy \\
&= \frac{1}{\pi} \int_{0}^{\infty} y\,e^{-y^2 (1 + t^2)/2}\,dy.
\end{aligned}
$$

Con el cambio $u = y^2/2$ queda la integral de $e^{-u(1 + t^2)}$, y el resultado
es

$$
p_T(t) = \frac{1}{\pi}\,\frac{1}{1 + t^2}. \tag{37}
$$

En general, la variable $a + bX/Y$, con $b > 0$, tiene la distribución
$\text{Cauchy}(a, b)$:

$$
p_T(t) = \frac{1}{\pi}\,\frac{b}{b^2 + (t - a)^2}. \tag{38}
$$

{{< svg src="cauchy.svg" alt="Densidades de Cauchy y normal estándar entre −6 y 6. Las dos son campanas centradas en 0. La normal es más alta en el centro y casi cero más allá de 3. La de Cauchy es más baja y sus colas todavía se ven en 6." caption="Densidad de Cauchy(0, 1) y normal estándar. Las colas de la primera decaen mucho más despacio." >}}

Landi dice que esta distribución la envió Satanás desde el infierno. Parece
inocente, y hasta se parece un poco a la normal, pero sus colas decaen demasiado
despacio. Por eso todos sus momentos son infinitos o no están definidos. Tampoco
cumple el teorema del límite central ni la [ley de los grandes
números]({{< relref "/apuntes/física-estadística/3-función-característica#ley-de-los-grandes-números" >}}).
El promedio

$$
\frac{T_1 + \ldots + T_N}{N} \tag{39}
$$

no tiende a ningún valor cuando $N \to \infty$. Sigue saltando, por más
variables que promedies. El primero en notarlo fue Poisson.

{{< svg src="promedio.svg" alt="Promedio de las primeras N muestras, con N hasta 5000. El de la normal se acerca a 0 y se queda ahí. El de la distribución de Cauchy da saltos grandes y no se estabiliza." caption="Promedio de las primeras N muestras en una simulación. El eje horizontal es N." >}}

### Por qué la media no está definida

La media de $\text{Cauchy}(0, 1)$ sería

$$
\langle T \rangle = \frac{1}{\pi} \int_{-\infty}^{\infty} \frac{t}{1 + t^2}\,dt. \tag{40}
$$

La función que se integra es impar, así que parece que el resultado es cero. Y
lo es si los dos límites crecen a la par:

$$
\lim_{a \to \infty} \frac{1}{\pi} \int_{-a}^{a} \frac{t}{1 + t^2}\,dt = 0. \tag{41}
$$

Este límite se llama **valor principal de Cauchy**. Pero también podríamos hacer
que el límite inferior crezca el doble de rápido:

$$
\lim_{a \to \infty} \frac{1}{\pi} \int_{-2a}^{a} \frac{t}{1 + t^2}\,dt = -\frac{\ln 2}{\pi}. \tag{42}
$$

El resultado depende de cómo se toma el límite. Por eso decimos que la media no
está definida.

## Cambio de variables con el jacobiano

Volvamos a (32). Si a cada par $(x, y)$ le corresponde un solo par $(z, w)$, y
al revés, podemos cambiar las variables de la integral:

$$
dx\,dy = \left|\frac{\partial(x, y)}{\partial(z, w)}\right| dz\,dw. \tag{43}
$$

Lo que está entre barras es el **jacobiano**, un determinante:

$$
\frac{\partial(x, y)}{\partial(z, w)} = \det \begin{bmatrix}
\frac{\partial x}{\partial z} & \frac{\partial x}{\partial w} \\
\frac{\partial y}{\partial z} & \frac{\partial y}{\partial w}
\end{bmatrix}. \tag{44}
$$

Las barras indican su valor absoluto, porque una densidad no puede ser negativa.
Después de usar las deltas queda

$$
p_{Z,W}(z, w) = p_{X,Y}(x, y) \left|\frac{\partial(x, y)}{\partial(z, w)}\right|. \tag{45}
$$

En el lado derecho hay que escribir $x$ y $y$ en función de $z$ y $w$.

### Ejemplo: algoritmo de Box-Muller

Una computadora genera con facilidad números uniformes entre 0 y 1. El algoritmo
de Box-Muller los convierte en números normales. Sean $U$ y $V$ dos variables
$\text{Unif}(0, 1)$ independientes, y definamos

$$
\begin{aligned}
X &= \sqrt{-2 \ln U}\,\cos(2\pi V), \\
Y &= \sqrt{-2 \ln U}\,\sin(2\pi V).
\end{aligned}
\tag{46}
$$

Vamos a ver que $X$ y $Y$ son normales estándar independientes. Primero
despejamos $u$ y $v$:

$$
\begin{aligned}
u &= e^{-(x^2 + y^2)/2}, \\
v &= \frac{1}{2\pi} \arctan\left(\frac{y}{x}\right).
\end{aligned}
$$

El arcotangente se toma en el cuadrante de $(x, y)$, de modo que $2\pi v$ sea el
ángulo de ese punto. Las derivadas de $u$ son

$$
\begin{aligned}
\frac{\partial u}{\partial x} &= -x\,e^{-(x^2 + y^2)/2}, \\
\frac{\partial u}{\partial y} &= -y\,e^{-(x^2 + y^2)/2}.
\end{aligned}
\tag{47}
$$

Para las de $v$ usamos que

$$
\frac{d}{dx} \arctan x = \frac{1}{1 + x^2}, \tag{48}
$$

y obtenemos

$$
\begin{aligned}
\frac{\partial v}{\partial x} &= -\frac{1}{2\pi}\,\frac{y}{x^2 + y^2}, \\
\frac{\partial v}{\partial y} &= \frac{1}{2\pi}\,\frac{x}{x^2 + y^2}.
\end{aligned}
\tag{49}
$$

El jacobiano es

$$
\frac{\partial u}{\partial x} \frac{\partial v}{\partial y} - \frac{\partial u}{\partial y} \frac{\partial v}{\partial x} = -\frac{1}{2\pi}\,\frac{x^2 + y^2}{x^2 + y^2}\,e^{-(x^2 + y^2)/2},
$$

y su valor absoluto,

$$
\left|\frac{\partial(u, v)}{\partial(x, y)}\right| = \frac{1}{2\pi}\,e^{-(x^2 + y^2)/2}. \tag{50}
$$

La densidad conjunta de $U$ y $V$ es 1. Por (45),

$$
p_{X,Y}(x, y) = \frac{1}{2\pi}\,e^{-(x^2 + y^2)/2}, \tag{51}
$$

que es un producto de dos densidades normales:

$$
p_{X,Y}(x, y) = \frac{e^{-x^2/2}}{\sqrt{2\pi}}\,\frac{e^{-y^2/2}}{\sqrt{2\pi}} = p_X(x)\,p_Y(y). \tag{52}
$$

Entonces, para obtener dos números normales independientes, genera dos números
uniformes y aplica (46). Si necesitas $N(\mu, \sigma^2)$, calcula $\sigma X +
\mu$.

## Distribución de Maxwell-Boltzmann

Más adelante en el curso veremos que, en equilibrio térmico, la probabilidad de
encontrar un sistema en un estado de energía $E$ es

$$
p = \frac{e^{-E/k_B T}}{Z}, \tag{53}
$$

donde $Z$ es una constante de normalización. Tomemos una partícula de un gas que
solo tiene energía cinética:

$$
E = \frac{1}{2} m v^2 = \frac{1}{2} m (v_x^2 + v_y^2 + v_z^2). \tag{54}
$$

Las tres componentes de la velocidad son variables aleatorias, y su densidad
conjunta es

$$
p(v_x, v_y, v_z) = \frac{1}{Z} \exp\left[-\frac{m}{2 k_B T} (v_x^2 + v_y^2 + v_z^2)\right]. \tag{55}
$$

La exponencial de una suma es un producto de exponenciales. Por eso las tres
componentes son independientes:

$$
p(v_x, v_y, v_z) = p(v_x)\,p(v_y)\,p(v_z). \tag{56}
$$

Las tres tienen la misma distribución, porque en el espacio no hay una dirección
preferida. Cada una es una normal con media 0 y varianza $k_B T / m$. Como ya
conocemos la normalización de la normal, no hace falta calcular $Z$ aparte:

$$
p(v_x, v_y, v_z) = \left(\frac{m}{2\pi k_B T}\right)^{3/2} \exp\left[-\frac{m}{2 k_B T} (v_x^2 + v_y^2 + v_z^2)\right]. \tag{57}
$$

### Energía cinética media

Como la media de $v_x$ es cero, $\langle v_x^2 \rangle$ es su varianza:

$$
\langle v_x^2 \rangle = \frac{k_B T}{m}. \tag{58}
$$

Se suele escribir así:

$$
\frac{1}{2} m \langle v_x^2 \rangle = \frac{1}{2} k_B T. \tag{59}
$$

Al sumar las tres componentes, la energía cinética media es

$$
\frac{1}{2} m \langle v^2 \rangle = \frac{3}{2} k_B T. \tag{60}
$$

Esta es la idea de la **equipartición**: a cada grado de libertad le corresponde
una energía $\frac{1}{2} k_B T$. Es un resultado limitado, que solo vale en
algunos casos simples.

### Distribución de la rapidez

¿Cuál es la distribución de la rapidez $v = \sqrt{v_x^2 + v_y^2 + v_z^2}$?
Pasamos a coordenadas esféricas:

$$
\begin{aligned}
v_x &= v \sin\theta \cos\phi, \\
v_y &= v \sin\theta \sin\phi, \\
v_z &= v \cos\theta.
\end{aligned}
\tag{61}
$$

{{< svg src="esfericas.svg" alt="Vector velocidad dibujado desde el origen de los ejes vx, vy y vz. El ángulo θ va del eje vz al vector. El ángulo φ va del eje vx a la proyección del vector en el plano horizontal." caption="La velocidad en coordenadas esféricas." >}}

El jacobiano es $v^2 \sin\theta$, como en la fórmula conocida

$$
dv_x\,dv_y\,dv_z = v^2 \sin\theta\,dv\,d\theta\,d\phi. \tag{62}
$$

Con (45) y (57) obtenemos

$$
p(v, \theta, \phi) = \left(\frac{m}{2\pi k_B T}\right)^{3/2} v^2 \sin\theta\,e^{-mv^2/2k_B T}. \tag{63}
$$

Esta densidad no depende de $\phi$, así que $\phi$ es uniforme. En cambio,
$\theta$ no lo es: el factor $\sin\theta$ hace más probables los ángulos
cercanos al ecuador, porque allí la esfera tiene más superficie.

Las tres variables son independientes, porque la densidad es un producto:

$$
p(v, \theta, \phi) = P(\phi)\,P(\theta)\,P(v), \tag{64}
$$

con

$$
\begin{aligned}
P(\phi) &= \frac{1}{2\pi}, \\
P(\theta) &= \frac{\sin\theta}{2}.
\end{aligned}
$$

Los factores numéricos están repartidos para que cada densidad quede
normalizada:

$$
\begin{aligned}
\int_0^{2\pi} P(\phi)\,d\phi &= 1, \\
\int_0^{\pi} P(\theta)\,d\theta &= 1, \\
\int_0^{\infty} P(v)\,dv &= 1.
\end{aligned}
\tag{65}
$$

Las dos primeras integrales son inmediatas. La tercera no es evidente, y vale la
pena que la compruebes. Lo que queda es la **distribución de Maxwell-Boltzmann**
de la rapidez:

$$
P(v) = 4\pi \left(\frac{m}{2\pi k_B T}\right)^{3/2} v^2\,e^{-mv^2/2k_B T}. \tag{66}
$$

Si mides la rapidez de las moléculas de un gas, esta es la distribución que
encuentras. Se puede medir con un espectrómetro de tiempo de vuelo.

{{< svg src="maxwell.svg" alt="Distribución de la rapidez del nitrógeno a 100, 300 y 1000 kelvin. Cada curva empieza en cero, sube hasta un máximo y baja con una cola larga. Los máximos están cerca de 240, 420 y 770 metros por segundo. A mayor temperatura, la curva es más baja y más ancha." caption="Distribución de la rapidez de las moléculas de nitrógeno (N₂). El eje horizontal está en m/s y el vertical en milésimas de s/m." >}}

## Demostración de la densidad normal

Falta demostrar (29'). Partimos de $N$ normales estándar independientes $z_1,
\ldots, z_N$ y definimos

$$
x = Qz + \mu. \tag{67}
$$

La densidad conjunta de las $z_i$ es

$$
p_z(z) = \frac{1}{\sqrt{(2\pi)^N}} \exp\left[-\frac{1}{2} (z_1^2 + \ldots + z_N^2)\right], \tag{68}
$$

o, con vectores,

$$
p_z(z) = \frac{1}{\sqrt{(2\pi)^N}} \exp\left(-\frac{1}{2} z^T z\right), \tag{69}
$$

donde

$$
z^T z = z_1^2 + \ldots + z_N^2. \tag{70}
$$

Para pasar a $x$ usamos (45). La relación (67) es lineal, así que las derivadas
son los elementos de $Q$:

$$
\frac{\partial x_i}{\partial z_j} = Q_{ij}, \tag{71}
$$

y el jacobiano es su determinante:

$$
\left|\frac{\partial(x_1, \ldots, x_N)}{\partial(z_1, \ldots, z_N)}\right| = |\det Q|. \tag{72}
$$

Ahora lo escribimos en función de $\Theta = Q Q^T$. Para dos matrices cuadradas
$A$ y $B$,

$$
\begin{aligned}
\det(AB) &= \det(A) \det(B), \\
\det(A^T) &= \det(A),
\end{aligned}
\tag{73}
$$

y por lo tanto

$$
\det \Theta = (\det Q)^2, \qquad |\det Q| = \sqrt{\det \Theta}. \tag{74}
$$

En (45) aparece el jacobiano de $z$ respecto de $x$, que es el inverso de (72):

$$
p_x(x) = \frac{p_z(z)}{|\det Q|} = \frac{1}{\sqrt{(2\pi)^N \det \Theta}}\,e^{-z^T z/2}. \tag{75}
$$

Solo falta escribir $z^T z$ en función de $x$. De (67),

$$
z = Q^{-1} (x - \mu), \tag{76}
$$

y entonces

$$
\begin{aligned}
z^T z &= (x - \mu)^T (Q^{-1})^T Q^{-1} (x - \mu) \\
&= (x - \mu)^T (Q Q^T)^{-1} (x - \mu) \\
&= (x - \mu)^T\,\Theta^{-1} (x - \mu).
\end{aligned}
$$

Al reemplazarlo en (75) queda la densidad de $N(\mu, \Theta)$:

$$
p_x(x) = \frac{1}{\sqrt{(2\pi)^N \det \Theta}} \exp\left[-\frac{1}{2} (x - \mu)^T\,\Theta^{-1} (x - \mu)\right]. \tag{77}
$$
