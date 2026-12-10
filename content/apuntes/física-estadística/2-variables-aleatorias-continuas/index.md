---
title: "Variables aleatorias continuas"
description:
  "Densidad y función acumulada, las distribuciones uniforme, exponencial,
  normal y lognormal, la delta de Dirac, el cambio de variables y las
  distribuciones conjuntas."
lead:
  "Densidad y función acumulada, las distribuciones uniforme, exponencial,
  normal y lognormal, la delta de Dirac, el cambio de variables y las
  distribuciones conjuntas."
date: 2026-12-10T08:00:00-05:00
draft: false
weight: 20
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 2 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-02" >}}).

Para acompañar la lectura, Landi recomienda el capítulo 5 de Ross y el capítulo
1 de Reif, de Tomé y de Oliveira, y de Salinas.

## Densidad de probabilidad

La posición de una partícula o el tiempo que esperas un bus pueden tomar
cualquier valor de un intervalo. Si $X$ es una variable así, no sirve asignar
una probabilidad a cada valor. En su lugar se usa una **densidad de
probabilidad**, o PDF por sus siglas en inglés:

$$
p(x) \quad \text{o} \quad p_X(x). \tag{1}
$$

La probabilidad de que $X$ esté en el intervalo $[a, b]$ es el área bajo la
densidad:

$$
P(a \le X \le b) = \int_a^b p(x)\,dx. \tag{2}
$$

$X$ siempre tiene algún valor, así que el área total es 1. Esta es la condición
de normalización:

$$
\int_{-\infty}^{\infty} p(x)\,dx = 1. \tag{3}
$$

En un intervalo pequeño de ancho $\Delta x$ alrededor de $x$, la densidad casi
no cambia y la integral es el área de un rectángulo:

$$
P\left(x - \frac{\Delta x}{2} \le X \le x + \frac{\Delta x}{2}\right)
\simeq p(x)\,\Delta x. \tag{4}
$$

La probabilidad es $p(x)\,\Delta x$, que no tiene unidades. Por eso, si $x$ es
una longitud, $p(x)$ se mide en 1/longitud. La densidad nunca es negativa, pero
sí puede ser mayor que 1.

Las medias se calculan como en el caso discreto, con una integral en lugar de la
suma:

$$
\langle X \rangle = \int_{-\infty}^{\infty} x\,p(x)\,dx, \tag{5}
$$

$$
\langle f(X) \rangle = \int_{-\infty}^{\infty} f(x)\,p(x)\,dx. \tag{6}
$$

## Función acumulada

La **función de distribución acumulada**, o CDF, es la probabilidad de que $X$
no pase de $x$:

$$
F(x) = P(X \le x) = \int_{-\infty}^{x} p(y)\,dy. \tag{7}
$$

A diferencia de la densidad, $F(x)$ sí es una probabilidad y está entre 0 y 1.
Empieza en $F(-\infty) = 0$, nunca decrece y termina en $F(\infty) = 1$.

Por el teorema fundamental del cálculo, la densidad es la derivada de la
acumulada:

$$
p(x) = \frac{dF}{dx}. \tag{8}
$$

La probabilidad de un intervalo es una resta:

$$
P(a \le X \le b) = F(b) - F(a). \tag{9}
$$

{{< svg src="densidad-acumulada.svg" alt="Dos gráficos de la misma variable. Arriba, una densidad en forma de campana con el área entre a y b sombreada. Abajo, la función acumulada, que sube de 0 a 1, con la diferencia F(b) menos F(a) marcada en el eje vertical." caption="La probabilidad de que X esté entre a y b es un área en la densidad y una diferencia de alturas en la acumulada." >}}

## Distribución uniforme

En la distribución uniforme, la densidad es la misma en todo el intervalo $[a,
b]$:

$$
X \sim \text{Unif}(a, b): \qquad
p(x) = \begin{cases}
\dfrac{1}{b - a} & a \le x \le b \\
0 & \text{en otro caso}
\end{cases} \tag{10}
$$

La más usada es $\text{Unif}(0, 1)$, la **uniforme estándar**. La acumulada
crece en línea recta dentro del intervalo:

$$
P(X \le x) = \int_a^x \frac{dy}{b - a} = \frac{x - a}{b - a},
\qquad x \in [a, b]. \tag{11}
$$

Para $\text{Unif}(0, 1)$ y dos números $0 \le c \le d \le 1$,

$$
P(c \le X \le d) = d - c. \tag{12}
$$

Vale la pena recordarlo: en una distribución uniforme,

$$
\text{probabilidad} \propto \text{longitud del intervalo}. \tag{13}
$$

La media es el punto medio del intervalo:

$$
\langle X \rangle = \int_a^b \frac{x}{b - a}\,dx
= \frac{1}{2}\,\frac{b^2 - a^2}{b - a} = \frac{a + b}{2}. \tag{14}
$$

El segundo momento es

$$
\langle X^2 \rangle = \int_a^b \frac{x^2}{b - a}\,dx
= \frac{1}{3}\,\frac{b^3 - a^3}{b - a} = \frac{a^2 + ab + b^2}{3}, \tag{15}
$$

y la varianza,

$$
\text{Var}(X) = \frac{a^2 + ab + b^2}{3} - \frac{a^2 + 2ab + b^2}{4}
= \frac{(b - a)^2}{12}. \tag{16}
$$

## Distribución exponencial

La distribución exponencial de parámetro $\lambda > 0$ solo toma valores
positivos:

$$
X \sim \text{Expo}(\lambda): \qquad p(x) = \lambda e^{-\lambda x},
\quad x > 0. \tag{17}
$$

Está normalizada, porque $\int_0^\infty e^{-\lambda x}\,dx = 1/\lambda$. Su
acumulada es

$$
F(x) = \lambda \int_0^x e^{-\lambda x'}\,dx' = 1 - e^{-\lambda x}. \tag{18}
$$

Para la media sirve el [truco de la
derivada]({{< relref "/apuntes/física-estadística/1-variables-aleatorias#el-truco-de-la-derivada" >}}).
Derivar $e^{-\lambda x}$ respecto de $\lambda$ hace aparecer un factor $-x$, así
que

$$
\langle X \rangle = \lambda \int_0^\infty x\,e^{-\lambda x}\,dx
= -\lambda \frac{\partial}{\partial \lambda} \int_0^\infty e^{-\lambda x}\,dx
= -\lambda \frac{\partial}{\partial \lambda} \left(\frac{1}{\lambda}\right)
= \frac{1}{\lambda}. \tag{19}
$$

Con dos derivadas se obtiene el segundo momento:

$$
\langle X^2 \rangle
= \lambda \frac{\partial^2}{\partial \lambda^2} \left(\frac{1}{\lambda}\right)
= \frac{2}{\lambda^2}. \tag{20}
$$

La varianza es

$$
\text{Var}(X) = \frac{2}{\lambda^2} - \frac{1}{\lambda^2}
= \frac{1}{\lambda^2}. \tag{21}
$$

La desviación estándar es $1/\lambda$, igual que la media.

### La espera del bus

La exponencial está muy relacionada con la distribución de Poisson. Sea $N_t$ el
número de buses que pasan por un paradero durante un tiempo $t$. Es razonable
suponer que

$$
N_t \sim \text{Pois}(\lambda t), \tag{22}
$$

donde $\lambda$ es el promedio de buses por hora y $t$ se mide en horas.

Acabas de llegar al paradero. Sea $T$ el tiempo que falta para que pase el
primer bus. Vamos a demostrar que

$$
T \sim \text{Expo}(\lambda). \tag{23}
$$

Esperar más de un tiempo $t$ es lo mismo que no haber visto ningún bus hasta
$t$:

$$
P(T > t) = P(N_t = 0). \tag{24}
$$

La distribución de Poisson da la probabilidad de la derecha:

$$
P(N_t = k) = e^{-\lambda t}\,\frac{(\lambda t)^k}{k!}
\quad \Longrightarrow \quad
P(T > t) = e^{-\lambda t}. \tag{25}
$$

Entonces

$$
P(T \le t) = 1 - P(T > t) = 1 - e^{-\lambda t}, \tag{26}
$$

que es la acumulada (18) de $\text{Expo}(\lambda)$.

Si la cantidad de eventos sigue una distribución de Poisson, el tiempo hasta el
primer evento es exponencial. Por ejemplo, con $\lambda = 3$ buses por hora, la
espera media es de 20 minutos y la probabilidad de esperar más de media hora es
$e^{-1.5} \approx 0.22$.

### Falta de memoria

En el cálculo anterior no importó en qué momento llegaste al paradero. El último
bus pudo haber pasado hace un instante o hace 30 minutos. Esto ocurre porque la
exponencial **no tiene memoria**: si ya esperaste un tiempo $s$, la probabilidad
de esperar otro tiempo $t$ es la misma que al comienzo.

$$
P(T \ge t + s \mid T \ge s) = P(T \ge t). \tag{26'}
$$

Para demostrarlo, usamos la definición de probabilidad condicional. Si $T \ge
t + s$, también se cumple $T \ge s$, por lo que la probabilidad conjunta es solo
$P(T \ge t + s)$:

$$
P(T \ge t + s \mid T \ge s)
= \frac{P(T \ge t + s)}{P(T \ge s)}
= \frac{e^{-\lambda(t + s)}}{e^{-\lambda s}}
= e^{-\lambda t} = P(T \ge t).
$$

Solo dos distribuciones tienen esta propiedad: la exponencial y la geométrica,
que cuenta cuántos intentos hacen falta hasta el primer éxito.

## Números aleatorios en la computadora

Las simulaciones de Monte Carlo, que verás más adelante en el curso, necesitan
muchos números aleatorios. No programes tu propio generador: usa el de una
biblioteca conocida. Será más rápido y más confiable. Un mal generador produce
resultados físicos equivocados.

Las bibliotecas ya incluyen $\text{Unif}(0, 1)$ y la distribución normal. Para
obtener otra distribución, puedes transformar una uniforme. Si $F$ es la
acumulada que buscas,

$$
U \sim \text{Unif}(0, 1) \quad \Longrightarrow \quad
X = F^{-1}(U) \sim F.
$$

Es decir, se genera $U$ y se le aplica la función inversa de $F$. Para ver que
funciona, calculamos la acumulada de $X$:

$$
P(X \le x) = P(F^{-1}(U) \le x) = P(U \le F(x)) = F(x).
$$

En el último paso usamos que, para la uniforme estándar, la probabilidad es la
longitud del intervalo, que aquí va de 0 a $F(x)$.

### Ejemplo: generar una exponencial

Igualamos la acumulada (18) a $u$ y despejamos $x$:

$$
1 - e^{-\lambda x} = u \quad \Longrightarrow \quad
x = F^{-1}(u) = -\frac{1}{\lambda} \ln(1 - u).
$$

Basta con generar $U \sim \text{Unif}(0, 1)$ y calcular $-\ln(1 - U)/\lambda$.

{{< svg src="transformada-inversa.svg" alt="Gráfico de la función acumulada de la exponencial con λ = 1. Diez valores de u igualmente espaciados entre 0 y 1 se proyectan sobre la curva y bajan al eje x, donde quedan juntos cerca de 0 y cada vez más separados." caption="Diez valores de u igualmente espaciados. Al aplicarles la inversa, quedan más juntos donde la densidad exponencial es mayor." >}}

## Distribución normal

La distribución normal, o gaussiana, es la más importante de la física. La razón
es el **teorema del límite central**: la suma de muchas variables iid con
varianza finita es aproximadamente normal.

La más simple es la **normal estándar**:

$$
Z \sim N(0, 1): \qquad p(z) = \frac{e^{-z^2/2}}{\sqrt{2\pi}}. \tag{27}
$$

La normalización sale de la integral gaussiana con $a = 1/2$:

$$
\int_{-\infty}^{\infty} e^{-ax^2}\,dx = \sqrt{\frac{\pi}{a}}. \tag{28}
$$

La media es cero, porque se integra el producto de una función impar y una par:

$$
\langle Z \rangle
= \frac{1}{\sqrt{2\pi}} \int_{-\infty}^{\infty} z\,e^{-z^2/2}\,dz = 0. \tag{29}
$$

Para el segundo momento, derivamos (28) respecto de $a$:

$$
\int_{-\infty}^{\infty} z^2 e^{-az^2}\,dz
= -\frac{\partial}{\partial a} \sqrt{\frac{\pi}{a}}
= \frac{\sqrt{\pi}}{2\,a^{3/2}}.
$$

Con $a = 1/2$ queda

$$
\langle Z^2 \rangle
= \frac{1}{\sqrt{2\pi}}\,\frac{\sqrt{\pi}}{2}\,2^{3/2} = 1
\quad \Longrightarrow \quad \text{Var}(Z) = 1. \tag{30}
$$

Los dos números de $N(0, 1)$ son, entonces, la media y la varianza.

La acumulada no se puede escribir con funciones elementales. Se expresa con la
función error complementaria, $\text{erfc}$:

$$
F(z) = \frac{1}{\sqrt{2\pi}} \int_{-\infty}^{z} e^{-y^2/2}\,dy
= \frac{1}{2}\,\text{erfc}\left(-\frac{z}{\sqrt{2}}\right). \tag{31}
$$

### Normal con media y varianza cualesquiera

Para obtener una normal con otra media y otro ancho, se desplaza y se estira la
estándar:

$$
X = \mu + \sigma Z, \qquad Z \sim N(0, 1), \quad \sigma > 0. \tag{32}
$$

Por las propiedades de la media y de la varianza,

$$
X \sim N(\mu, \sigma^2): \qquad
\langle X \rangle = \mu, \qquad \text{Var}(X) = \sigma^2. \tag{33}
$$

Para hallar la densidad conviene empezar por la acumulada:

$$
F(x) = P(\mu + \sigma Z \le x)
= P\left(Z \le \frac{x - \mu}{\sigma}\right)
= \frac{1}{\sqrt{2\pi}} \int_{-\infty}^{(x - \mu)/\sigma} e^{-y^2/2}\,dy.
$$

Al derivar respecto de $x$, la regla de la cadena agrega un factor $1/\sigma$:

$$
p(x) = \frac{1}{\sqrt{2\pi\sigma^2}}\,
e^{-(x - \mu)^2/2\sigma^2}. \tag{34}
$$

Cerca del 68 % de la probabilidad está a menos de $\sigma$ de la media, y el 95
%, a menos de $2\sigma$.

## Delta de Dirac

La delta de Dirac es cero en todas partes menos en un punto y, aun así, su
integral es 1:

$$
\delta(x) = \begin{cases} 0 & x \ne 0 \\ \infty & x = 0 \end{cases}
\qquad \text{con} \qquad
\int_{-\infty}^{\infty} \delta(x)\,dx = 1. \tag{35}
$$

Se usa dentro de integrales. Si $f(x)$ es una función continua,

$$
\int_{-\infty}^{\infty} f(x)\,\delta(x - x_0)\,dx = f(x_0). \tag{36}
$$

La delta funciona como una ventana muy angosta que solo deja ver el valor de $f$
en $x_0$.

Como su integral es 1, también se puede leer como una densidad de probabilidad.
Describe una variable sin azar, que siempre vale lo mismo.

### La delta como límite

Puedes imaginar la delta como una distribución común que se vuelve cada vez más
angosta. Sirven, por ejemplo, estas tres cuando $\gamma \to 0$.

Una uniforme, $\text{Unif}(-\gamma/2, \gamma/2)$:

$$
\delta(x) \simeq \begin{cases}
\dfrac{1}{\gamma} & -\dfrac{\gamma}{2} \le x \le \dfrac{\gamma}{2} \\
0 & \text{en otro caso}
\end{cases} \tag{37}
$$

Una normal, $N(0, \gamma^2)$:

$$
\delta(x) \simeq \frac{1}{\sqrt{2\pi}\,\gamma}\,e^{-x^2/2\gamma^2}. \tag{38}
$$

Una distribución de Cauchy, que verás más adelante en el curso:

$$
\delta(x) \simeq \frac{1}{\pi}\,\frac{\gamma}{\gamma^2 + x^2}. \tag{39}
$$

{{< svg src="delta.svg" alt="Tres densidades normales centradas en 0 con γ = 0.5, 0.25 y 0.1. Al disminuir γ, la curva se vuelve más angosta y más alta." caption="Densidades normales con γ cada vez menor. El área bajo cada curva es 1." >}}

### Representación integral

Esta fórmula aparece muchas veces en física y vale la pena memorizarla:

$$
\delta(x) = \frac{1}{2\pi} \int_{-\infty}^{\infty} e^{ikx}\,dk. \tag{40}
$$

Primero, una idea de por qué es razonable. Si $x = 0$, se integra 1 en toda la
recta y el resultado es infinito. Si $x \ne 0$, el integrando está hecho de
senos y cosenos que oscilan sin parar y se cancelan.

Para demostrarla, agregamos un factor $e^{-\gamma|k|}$, con $\gamma > 0$, que
hace converger la integral. Separamos las partes $k > 0$ y $k < 0$:

$$
\begin{aligned}
\frac{1}{2\pi} \int_{-\infty}^{\infty} e^{ikx - \gamma|k|}\,dk
&= \frac{1}{2\pi} \int_0^{\infty} e^{(ix - \gamma)k}\,dk +
\frac{1}{2\pi} \int_{-\infty}^{0} e^{(ix + \gamma)k}\,dk \\
&= \frac{1}{2\pi} \left[\frac{1}{\gamma - ix} + \frac{1}{\gamma + ix}\right] \\
&= \frac{1}{\pi}\,\frac{\gamma}{\gamma^2 + x^2}.
\end{aligned} \tag{41}
$$

Este resultado es exacto. Cuando $\gamma \to 0$, el lado izquierdo se convierte
en la integral de (40) y el derecho, por (39), en $\delta(x)$.

### Delta de una función

Más adelante hará falta la delta de una función $f(x)$ que se anula en los
puntos $x_i$, con $f'(x_i) \ne 0$:

$$
\delta(f(x)) = \sum_i \frac{\delta(x - x_i)}{|f'(x_i)|}. \tag{41'}
$$

Veamos el caso de una sola raíz $x_0$. Multiplicamos por una función cualquiera
$g(x)$, integramos y cambiamos de variable a $y = f(x)$, con $dy = f'(x)\,dx$:

$$
\int_{-\infty}^{\infty} g(x)\,\delta(f(x))\,dx
= \int_{-\infty}^{\infty} g(x(y))\,\frac{\delta(y)}{|f'(x(y))|}\,dy
= \frac{g(x_0)}{|f'(x_0)|}.
$$

El valor absoluto aparece porque, si $f' < 0$, los límites de integración se
invierten. El lado derecho de (41') da el mismo resultado:

$$
\int_{-\infty}^{\infty} g(x)\,\frac{\delta(x - x_0)}{|f'(x_0)|}\,dx
= \frac{g(x_0)}{|f'(x_0)|}.
$$

Si hay varias raíces, se divide la integral en partes, una alrededor de cada
$x_i$, y se repite el cálculo.

### Variables discretas con densidad

Con la delta, una variable discreta también tiene densidad. Es una suma de picos
infinitamente angostos, uno en cada valor posible:

$$
p(x) = \sum_k P(X = k)\,\delta(x - k). \tag{42}
$$

La integral de cada pico es 1, así que la normalización es la misma del capítulo
anterior:

$$
\int_{-\infty}^{\infty} p(x)\,dx
= \sum_k P(X = k) \int_{-\infty}^{\infty} \delta(x - k)\,dx
= \sum_k P(X = k) = 1. \tag{43}
$$

De este modo, las mismas fórmulas sirven para variables discretas y continuas.
También puedes ensanchar un poco los picos para representar la incertidumbre de
un experimento.

Además, hay variables que son discretas en una parte y continuas en otra. La
energía de un electrón cerca de un protón es un ejemplo. Si $E < 0$, el electrón
está ligado y solo puede tener las energías del átomo de hidrógeno. Si $E > 0$,
solo está de paso y puede tener cualquier energía.

## Cambio de variables

Conoces la densidad $p_X(x)$ y quieres la de $Y = f(X)$. Por ejemplo, sabes cómo
se distribuye la velocidad de una partícula y te interesa su energía cinética.

Si solo necesitas la media de $Y$, basta con (6):

$$
\langle Y \rangle = \int f(x)\,p_X(x)\,dx.
$$

Para obtener toda la distribución $p_Y(y)$ hay dos fórmulas. La primera es fácil
de usar, pero exige que $f$ sea uno a uno, es decir, que cada valor de $y$ venga
de un solo $x$. La función $e^x$ cumple la condición; $x^2$, no. La segunda
fórmula vale siempre. Landi las demuestra en el capítulo siguiente, con la
función característica.

### Si la función es uno a uno

$$
p_Y(y) = p_X(x) \left|\frac{dx}{dy}\right|, \qquad x = f^{-1}(y). \tag{44}
$$

Puedes recordarla como $p_Y(y)\,|dy| = p_X(x)\,|dx|$: la probabilidad de un
intervalo pequeño es la misma en cualquiera de las dos variables.

Por ejemplo, sean $X \sim N(\mu, \sigma^2)$ y $Y = aX + b$, con $a \ne 0$.
Entonces $x = (y - b)/a$, $|dx/dy| = 1/|a|$ y

$$
\begin{aligned}
p_Y(y) &= \frac{1}{\sqrt{2\pi}\,|a|\sigma}
\exp\left[-\frac{1}{2\sigma^2}\left(\frac{y - b}{a} - \mu\right)^2\right] \\
&= \frac{1}{\sqrt{2\pi}\,|a|\sigma}
\exp\left[-\frac{(y - b - a\mu)^2}{2a^2\sigma^2}\right].
\end{aligned}
$$

Es otra gaussiana:

$$
X \sim N(\mu, \sigma^2) \quad \Longrightarrow \quad
aX + b \sim N(a\mu + b,\, a^2\sigma^2). \tag{45}
$$

En particular, cambiar el signo solo cambia la media:

$$
X \sim N(\mu, \sigma^2) \quad \Longrightarrow \quad
-X \sim N(-\mu, \sigma^2). \tag{46}
$$

### Fórmula general

$$
p_Y(y) = \int_{-\infty}^{\infty} \delta(y - f(x))\,p_X(x)\,dx. \tag{47}
$$

La delta selecciona todos los $x$ que producen el valor $y$. Para calcular la
integral se usa (41'):

$$
\delta(y - f(x)) = \sum_i \frac{\delta(x - x_i)}{|f'(x_i)|}, \tag{48}
$$

donde los $x_i$ son las soluciones de $f(x) = y$. Si $f$ es uno a uno, hay una
sola solución, $x_0 = f^{-1}(y)$, y queda

$$
p_Y(y) = \frac{p_X(x_0)}{|f'(x_0)|},
$$

que es la fórmula (44), porque $f'(x_0) = dy/dx$.

Si $f$ es la identidad, es decir, $Y = X$, la fórmula (47) dice que

$$
p_X(x) = \int_{-\infty}^{\infty} \delta(x - x')\,p_X(x')\,dx'
= \langle \delta(x - X) \rangle.
$$

La densidad es el promedio de una delta.

### Ejemplo: el cuadrado de una normal

Sean $Z \sim N(0, 1)$ y $X = Z^2$. La ecuación $z^2 = x$ tiene dos soluciones,
$z = \pm\sqrt{x}$, y la derivada de $z^2$ es $2z$. Por (48),

$$
\delta(x - z^2) = \frac{\delta(z - \sqrt{x})}{2\sqrt{x}} +
\frac{\delta(z + \sqrt{x})}{2\sqrt{x}}.
$$

La densidad normal vale lo mismo en ambos puntos, así que los dos términos
aportan igual:

$$
p_X(x) = 2 \cdot \frac{1}{2\sqrt{x}}\,\frac{e^{-x/2}}{\sqrt{2\pi}}
= \frac{e^{-x/2}}{\sqrt{2\pi x}}, \qquad x > 0. \tag{49}
$$

Esta es la distribución **chi cuadrado** con un grado de libertad, $\chi^2(1)$.
La suma $Z_1^2 + \dots + Z_n^2$ de $n$ normales estándar independientes sigue la
distribución $\chi^2(n)$, que verás más adelante.

## Distribución lognormal

Cuando se fabrican micropartículas o nanopartículas, cada una sale con un
diámetro distinto. Ese diámetro suele seguir una distribución **lognormal**.

El nombre significa que el logaritmo es normal: si $Y$ es lognormal, $X = \ln Y$
es normal. Para hallar la densidad de $Y$, partimos de $X \sim N(\mu, \sigma^2)$
y $Y = e^X$. La exponencial es uno a uno y $dy/dx = e^x = y$, así que (44) da

$$
p_Y(y) = \frac{p_X(\ln y)}{y}
= \frac{1}{\sqrt{2\pi}\,\sigma y}
\exp\left[-\frac{(\ln y - \mu)^2}{2\sigma^2}\right],
\qquad y > 0. \tag{50}
$$

{{< svg src="lognormal.svg" alt="Dos densidades lognormales con μ = 0. Con σ = 0.25 la curva es casi simétrica alrededor de 1. Con σ = 0.75 el pico está más a la izquierda y hay una cola larga hacia la derecha." caption="Densidad lognormal con μ = 0. Al aumentar σ, la cola de valores grandes se alarga." >}}

## Distribuciones conjuntas

Dos variables $X$ y $Y$ se describen a la vez con una **densidad conjunta**:

$$
p(x, y) \quad \text{o} \quad p_{X,Y}(x, y). \tag{51}
$$

Está normalizada sobre todo el plano:

$$
\int p(x, y)\,dx\,dy = 1. \tag{52}
$$

Si solo te interesa una de las variables, integras sobre la otra. El resultado
es la **densidad marginal**:

$$
\begin{aligned}
p_X(x) &= \int_{-\infty}^{\infty} p_{X,Y}(x, y)\,dy, \\
p_Y(y) &= \int_{-\infty}^{\infty} p_{X,Y}(x, y)\,dx.
\end{aligned} \tag{53}
$$

La conjunta determina las marginales, pero conocer las marginales no basta para
recuperar la conjunta.

La media de $X$ se puede calcular con cualquiera de las dos:

$$
\langle X \rangle = \int x\,p_{X,Y}(x, y)\,dx\,dy
= \int x \left[\int p_{X,Y}(x, y)\,dy\right] dx
= \int x\,p_X(x)\,dx.
$$

$X$ y $Y$ son **independientes** si, para todo $x$ y $y$,

$$
p_{X,Y}(x, y) = p_X(x)\,p_Y(y). \tag{54}
$$

Es la misma regla del caso discreto:

$$
\text{independencia} = \text{la probabilidad es un producto}. \tag{55}
$$

La **densidad condicional** también se define igual que antes:

$$
\begin{aligned}
p_{X,Y}(x, y) &= p_{X|Y}(x|y)\,p_Y(y) \\
&= p_{Y|X}(y|x)\,p_X(x).
\end{aligned} \tag{56}
$$

### Ejemplo: uniforme en un cuadrado

Se elige un punto al azar en el cuadrado $0 \le x \le 1$, $0 \le y \le 1$:

$$
p_{X,Y}(x, y) = \begin{cases}
1 & x, y \in [0, 1] \\
0 & \text{en otro caso}
\end{cases}
$$

La densidad vale 1 porque el área del cuadrado es 1. En dos dimensiones, la
probabilidad de una región es proporcional a su área. Aquí $X$ y $Y$ son
independientes y cada una es $\text{Unif}(0, 1)$.

### Ejemplo: uniforme en un disco

Ahora el punto se elige en el disco $x^2 + y^2 \le 1$, de área $\pi$:

$$
p_{X,Y}(x, y) = \begin{cases}
\dfrac{1}{\pi} & x^2 + y^2 \le 1 \\
0 & \text{en otro caso}
\end{cases}
$$

Esta vez $X$ y $Y$ no son independientes. Si $X = 0$, $Y$ puede estar entre $-1$
y $1$; si $X = 1$, solo puede ser $Y = 0$.

La marginal de $X$ es

$$
p_X(x) = \frac{1}{\pi} \int_{-\sqrt{1 - x^2}}^{\sqrt{1 - x^2}} dy
= \frac{2}{\pi} \sqrt{1 - x^2}, \qquad x \in [-1, 1].
$$

Es mayor en el centro, donde $Y$ tiene más valores posibles. Aunque el punto se
elige de manera uniforme en el disco, $X$ no es uniforme. Por simetría,
$p_Y(y) = \frac{2}{\pi}\sqrt{1 - y^2}$.

{{< svg src="disco.svg" alt="Arriba, un disco de radio 1 con un segmento vertical en x = 0.6 que marca los valores posibles de Y. Abajo, la densidad de X, una curva con su máximo en 0 que baja hasta cero en −1 y 1." caption="La densidad de X en cada punto es proporcional al largo del segmento vertical del disco." >}}

La densidad condicional sale de (56):

$$
p_{Y|X}(y|x) = \frac{p_{X,Y}(x, y)}{p_X(x)}
= \frac{1}{2\sqrt{1 - x^2}},
\qquad -\sqrt{1 - x^2} \le y \le \sqrt{1 - x^2}.
$$

No depende de $y$. Una vez que conoces $X = x$, la otra variable es uniforme en
el segmento que queda:

$$
Y \mid X = x \;\sim\; \text{Unif}\left(-\sqrt{1 - x^2},\, \sqrt{1 - x^2}\right).
$$
