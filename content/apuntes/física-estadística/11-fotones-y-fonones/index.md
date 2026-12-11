---
title: "Fotones y fonones"
description:
  "La radiación de un cuerpo negro y las vibraciones de un cristal: la
  distribución de Planck, los modos normales, los fonones y la transformada
  rápida de Fourier."
lead:
  "La radiación de un cuerpo negro y las vibraciones de un cristal: la
  distribución de Planck, los modos normales, los fonones y la transformada
  rápida de Fourier."
date: 2026-12-10T12:00:00-05:00
draft: false
weight: 110
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 11 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-11" >}}).

La luz dentro de una caja caliente y las vibraciones de un cristal parecen
problemas muy distintos. Los dos se resuelven igual: cada onda posible se
comporta como un oscilador armónico cuántico. Los cuantos de la luz son los
**fotones** y los cuantos de las vibraciones son los **fonones**.

Landi recomienda el capítulo 6 de _Thermal Physics_ de Baierlein, los capítulos
10 y 11 de Salinas y los capítulos 5 (sección 63) y 6 de Landau. Para los
fonones, la mejor referencia son los capítulos 22 y 23 de Ashcroft y Mermin.

## Fotones en una caja

Un fotón queda descrito por completo con su vector de onda $\vec{k}$ y su
polarización $\alpha = 1, 2$. Puedes tomar 1 para la polarización en $x$ y 2
para la polarización en $y$, o usar polarizaciones circulares. El resultado es
el mismo. La **relación de dispersión** de los fotones es

$$
\omega_k = c\,|\vec{k}| \tag{1}
$$

y no depende de la polarización.

Imagina ahora muchos fotones en una caja. En cada estado $(\vec{k}, \alpha)$
puede haber $n(\vec{k}, \alpha)$ fotones, y cada uno tiene energía $h\nu =
\hbar\omega$. La energía total es

$$
E = \sum_{\vec{k}, \alpha} \hbar\omega_k\, n(\vec{k}, \alpha). \tag{2}
$$

Los valores de $n(\vec{k}, \alpha)$ dependen de cómo prepares el campo
electromagnético. Hoy existen experimentos en los que la cavidad, es decir, la
caja, contiene un solo fotón con un solo vector de onda. En ese caso

$$
n(\vec{k}, \alpha) =
\begin{cases}
1 & \text{si } \vec{k} = \vec{k}_0 \text{ y } \alpha = \alpha_0, \\
0 & \text{en los demás casos.}
\end{cases}
$$

Aquí interesan las configuraciones **térmicas**. Las paredes de la cavidad están
en equilibrio a una temperatura $T$. La agitación de sus átomos crea y destruye
fotones todo el tiempo, así que cada $n(\vec{k}, \alpha)$ es una variable
aleatoria.

¿Cuánto vale el promedio $\langle n(\vec{k}, \alpha) \rangle$? El problema es
idéntico al del oscilador armónico cuántico. Si mides la energía desde el estado
fundamental, un oscilador tiene $E_1 = \hbar\omega n$, con $n = 0, 1, 2,
\ldots$, y entonces

$$
Z_1 = \sum_{n=0}^{\infty} e^{-\beta\hbar\omega n} = \frac{1}{1 - e^{-\beta\hbar\omega}}, \tag{3}
$$

$$
\langle n \rangle = \frac{1}{e^{\beta\hbar\omega} - 1}. \tag{4}
$$

Por lo tanto, la ocupación media de cada estado es

$$
\langle n(\vec{k}, \alpha) \rangle = \frac{1}{e^{\beta\hbar\omega_k} - 1}. \tag{5}
$$

Con esto puedes escribir todas las cantidades termodinámicas. La energía interna
es

$$
\boxed{U = \sum_{\vec{k}, \alpha} \frac{\hbar\omega_k}{e^{\beta\hbar\omega_k} - 1}} \tag{6}
$$

y el número medio de fotones es

$$
\boxed{N = \sum_{\vec{k}, \alpha} \frac{1}{e^{\beta\hbar\omega_k} - 1}} \tag{7}
$$

La función de partición es el producto de las funciones de partición de cada
estado:

$$
\boxed{Z = \prod_{\vec{k}, \alpha} \frac{1}{1 - e^{-\beta\hbar\omega_k}}} \tag{8}
$$

La energía libre $F = -k_B T \ln Z$ es entonces una suma:

$$
\boxed{F = k_B T \sum_{\vec{k}, \alpha} \ln\left(1 - e^{-\beta\hbar\omega_k}\right)} \tag{9}
$$

De $F$ obtienes la entropía,

$$
S = \frac{U - F}{T}, \tag{10}
$$

e incluso la presión:

$$
P = -\frac{\partial F}{\partial V}. \tag{11}
$$

Es la **presión de radiación**. La luz también empuja las paredes.

## La densidad de estados de la radiación

Todas las cantidades anteriores son sumas de la forma $\sum_{\vec{k}, \alpha}
f(\omega_k)$, donde $f$ es alguna función. Conviene convertirlas en integrales:

$$
\sum_{\vec{k}, \alpha} f(\omega_k) \to \int_0^\infty d\omega\, g(\omega) f(\omega). \tag{12}
$$

La función $g(\omega)$ es la **densidad de estados**. La calculas como en el
[gas ideal]({{< relref "/apuntes/física-estadística/9-gas-ideal" >}}). Primero,
$\omega_k$ no depende de la polarización, así que la suma sobre $\alpha$ solo da
un factor 2:

$$
\sum_{\vec{k}, \alpha} f(\omega_k) = 2 \sum_{\vec{k}} f(\omega_k). \tag{13}
$$

Segundo, los fotones están en una caja de lado $L$, y eso cuantiza las
componentes de $\vec{k}$:

$$
k_i = \frac{2\pi n_i}{L}, \qquad n_i = 0, \pm 1, \pm 2, \ldots \tag{14}
$$

La separación entre valores vecinos es $\Delta k_i = 2\pi/L$. Multiplica y
divide por ella en cada dirección:

$$
2 \sum_{\vec{k}} f(\omega_k) = 2 \left(\frac{L}{2\pi}\right)^3 \sum_{\vec{k}} \Delta k_x\, \Delta k_y\, \Delta k_z\, f(\omega_k).
$$

Esto es una suma de Riemann. Con $V = L^3$,

$$
2 \sum_{\vec{k}} f(\omega_k) = \frac{2V}{(2\pi)^3} \int d^3k\, f(\omega_k).
$$

Como $\omega_k$ solo depende de $k = |\vec{k}|$, usa coordenadas esféricas. La
integral sobre los ángulos da $4\pi$:

$$
2 \sum_{\vec{k}} f(\omega_k) = \frac{2V}{(2\pi)^3}\, 4\pi \int_0^\infty dk\, k^2 f(\omega_k).
$$

Por último, cambia de $k$ a $\omega = ck$, con $k^2\, dk = \omega^2\,
d\omega/c^3$:

$$
2 \sum_{\vec{k}} f(\omega_k) = \frac{V}{\pi^2 c^3} \int_0^\infty d\omega\, \omega^2 f(\omega).
$$

La densidad de estados de la radiación es

$$
\boxed{g(\omega) = \frac{V}{\pi^2 c^3}\, \omega^2} \tag{15}
$$

## La distribución de Planck

Ya puedes calcular cualquier suma sobre $\vec{k}$. Empieza con la energía
interna (6):

$$
U = \int_0^\infty d\omega\, g(\omega)\, \frac{\hbar\omega}{e^{\beta\hbar\omega} - 1}, \tag{16}
$$

es decir,

$$
U = \frac{V}{\pi^2 c^3} \int_0^\infty d\omega\, \frac{\hbar\omega^3}{e^{\beta\hbar\omega} - 1}. \tag{17}
$$

Antes de resolver la integral, mira el integrando. Escribe

$$
U = V \int_0^\infty d\omega\, \rho(\omega), \tag{18}
$$

donde

$$
\boxed{\rho(\omega) = \frac{\hbar\omega^3}{\pi^2 c^3}\, \frac{1}{e^{\beta\hbar\omega} - 1}} \tag{19}
$$

Esta es la **distribución de Planck**. Da la energía por unidad de volumen y por
unidad de frecuencia, o sea, cómo se reparte la energía entre las frecuencias.
Max Planck la propuso en 1900, y con ella nació la mecánica cuántica.

Es más común graficarla en función de la longitud de onda $\lambda$. Como
$\omega = 2\pi c/\lambda$,

$$
d\omega = -\frac{2\pi c}{\lambda^2}\, d\lambda.
$$

El signo menos solo invierte los límites de la integral. La energía en un
intervalo no depende de la variable que uses, así que

$$
\rho(\lambda) = \frac{2\pi c}{\lambda^2}\, \rho(\omega)
= \frac{2\pi c}{\lambda^2}\, \frac{\hbar}{\pi^2 c^3} \left(\frac{2\pi c}{\lambda}\right)^3 \frac{1}{e^{2\pi\beta\hbar c/\lambda} - 1}.
$$

Al ordenar los factores queda

$$
\boxed{\rho(\lambda) = \frac{16\pi^2 \hbar c}{\lambda^5}\, \frac{1}{e^{2\pi\beta\hbar c/\lambda} - 1}} \tag{20}
$$

{{< svg src="planck.svg" alt="Gráfico de la densidad de energía contra la longitud de onda, de 0 a 3 micrómetros. Las curvas de 3000, 4000 y 5000 kelvin tienen un máximo cada vez más alto y más cercano a la luz visible. La curva clásica de 5000 kelvin crece sin límite hacia longitudes de onda cortas." caption="Distribución de Planck para tres temperaturas, dividida entre el máximo de la curva de 5000 K. La teoría clásica falla en las longitudes de onda cortas." >}}

Todo cuerpo con $T \neq 0$ emite radiación en un espectro continuo. Al subir la
temperatura, el máximo crece y se mueve hacia longitudes de onda más cortas:

- Tu cuerpo, a unos 310 K, emite sobre todo en el infrarrojo.
- El filamento de un foco se calienta lo suficiente para emitir algo de luz
  visible.
- El Sol es mucho más caliente y emite gran parte de su energía en el visible.

Fuera de la atmósfera, el espectro del Sol se parece mucho al de un cuerpo negro
a 5250 °C. Al nivel del mar llega menos luz, y faltan las longitudes de onda que
absorben el ozono, el agua y el dióxido de carbono.

## Las cantidades termodinámicas de la radiación

### Energía interna

En la integral (17) usa la variable $x = \beta\hbar\omega$:

$$
U = \frac{V}{\pi^2 c^3}\, \frac{\hbar}{(\beta\hbar)^4} \int_0^\infty dx\, \frac{x^3}{e^x - 1}.
$$

Esta integral está en las tablas:

$$
\int_0^\infty dx\, \frac{x^3}{e^x - 1} = \frac{\pi^4}{15}. \tag{20'}
$$

Entonces

$$
U = \frac{\pi^2 k_B^4}{15 \hbar^3 c^3}\, V T^4.
$$

Por razones históricas se define la **constante de Stefan-Boltzmann**,

$$
\sigma = \frac{\pi^2 k_B^4}{60 \hbar^3 c^2} = 5.67 \times 10^{-8}\ \frac{\text{J}}{\text{m}^2\,\text{s}\,\text{K}^4}, \tag{21}
$$

y la energía queda así:

$$
\boxed{U = \frac{4\sigma}{c}\, V T^4} \tag{22}
$$

La energía crece con $T^4$. Si duplicas la temperatura, se multiplica por 16.

### Número de fotones

La suma (7) se calcula igual:

$$
\begin{aligned}
N &= \frac{V}{\pi^2 c^3} \int_0^\infty d\omega\, \frac{\omega^2}{e^{\beta\hbar\omega} - 1} \\
&= \frac{V}{\pi^2 c^3}\, \frac{1}{(\beta\hbar)^3} \underbrace{\int_0^\infty dx\, \frac{x^2}{e^x - 1}}_{2.404}.
\end{aligned}
$$

Es decir,

$$
N = \frac{2.404\, k_B^3}{\pi^2 c^3 \hbar^3}\, V T^3. \tag{23}
$$

Con $V$ en metros cúbicos y $T$ en kelvin,

$$
\boxed{N = (2.029 \times 10^7)\, V T^3} \tag{24}
$$

A 300 K hay $5.48 \times 10^{14}$ fotones por metro cúbico. A 6000 K hay $4.38
\times 10^{18}$.

La energía media por fotón es

$$
\frac{U}{N} = \underbrace{\frac{\pi^4}{2.404 \times 15}}_{2.7}\, k_B T,
$$

o sea,

$$
\boxed{\frac{U}{N} = 2.7\, k_B T} \tag{25}
$$

### Capacidad calorífica

$$
C = \frac{\partial U}{\partial T} = \frac{16 \sigma V T^3}{c}. \tag{26}
$$

### Energía libre

Convierte la suma (9) en una integral y usa otra vez $x = \beta\hbar\omega$:

$$
\begin{aligned}
F &= k_B T\, \frac{V}{\pi^2 c^3} \int_0^\infty d\omega\, \omega^2 \ln(1 - e^{-\beta\hbar\omega}) \\
&= \frac{V}{\pi^2 c^3}\, \frac{k_B^4 T^4}{\hbar^3} \int_0^\infty dx\, x^2 \ln(1 - e^{-x}).
\end{aligned}
$$

Integra por partes, con $u = \ln(1 - e^{-x})$ y $dv = x^2\, dx$. El término de
borde $\frac{x^3}{3} \ln(1 - e^{-x})$ vale cero en los dos extremos, y queda la
integral (20'):

$$
\begin{aligned}
\int_0^\infty dx\, x^2 \ln(1 - e^{-x})
&= -\frac{1}{3} \int_0^\infty dx\, \frac{x^3\, e^{-x}}{1 - e^{-x}} \\
&= -\frac{1}{3} \int_0^\infty dx\, \frac{x^3}{e^x - 1} = -\frac{\pi^4}{45}.
\end{aligned}
$$

Entonces

$$
F = -\frac{\pi^2 k_B^4}{45 \hbar^3 c^3}\, V T^4,
$$

y con la constante de Stefan-Boltzmann

$$
\boxed{F = -\frac{4\sigma}{3c}\, V T^4} \tag{27}
$$

### Presión de radiación

$$
\boxed{P = -\frac{\partial F}{\partial V} = \frac{4\sigma}{3c}\, T^4 = \frac{U}{3V}} \tag{28}
$$

La presión depende de la temperatura, pero no del volumen. Si agrandas la caja a
temperatura constante, las paredes crean más fotones.

## El equilibrio minimiza la energía libre

Landi abre aquí un paréntesis con una interpretación importante de los estados
térmicos. Toma un sistema con probabilidades $P_n$ cualesquiera, sean de
equilibrio o no. Siempre puedes definir su energía media

$$
U = \sum_n E_n P_n \tag{29}
$$

y su entropía

$$
S = -k_B \sum_n P_n \ln P_n. \tag{30}
$$

También puedes definir su energía libre:

$$
F = U - TS = \sum_n E_n P_n + k_B T \sum_n P_n \ln P_n. \tag{31}
$$

Esta definición vale aunque las $P_n$ no sean las probabilidades de Gibbs. Lo
interesante es que **el estado de equilibrio es justo el que minimiza $F$**.

Para demostrarlo, busca las $P_n$ que cumplen

$$
\frac{\partial F}{\partial P_n} = 0. \tag{32}
$$

Hay una restricción: las probabilidades deben sumar 1. Para incluirla, agrega un
multiplicador de Lagrange $\alpha$:

$$
F = \sum_n (E_n + k_B T \ln P_n) P_n + \alpha \left(1 - \sum_n P_n\right). \tag{33}
$$

Al final eliges $\alpha$ para que $\sum_n P_n = 1$. La derivada es

$$
\frac{\partial F}{\partial P_n} = E_n + k_B T \ln P_n + k_B T - \alpha = 0,
$$

y al despejar $P_n$ obtienes

$$
\begin{aligned}
\ln P_n &= -\beta E_n - 1 + \beta\alpha, \\
P_n &= e^{-\beta E_n} \underbrace{e^{\beta\alpha - 1}}_{1/Z}.
\end{aligned}
$$

La constante $1/Z$ sale de la normalización. El resultado son las probabilidades
de Gibbs:

$$
\boxed{P_n = \frac{e^{-\beta E_n}}{Z}, \qquad Z = \sum_n e^{-\beta E_n}} \tag{34}
$$

A $T = 0$ el sistema va a su estado fundamental, el de menor energía $U$. A $T
\neq 0$ lo que se minimiza es la **energía libre** $F = U - TS$.

## Vibraciones en un sólido

Ahora pasa a las vibraciones de los átomos de un sólido. Se parecen mucho a la
radiación electromagnética.

La energía potencial entre dos átomos suele ser atractiva, salvo cuando se
acercan tanto que sus nubes electrónicas se repelen. La competencia entre los
dos efectos crea un mínimo en $x_0$, la separación de equilibrio.

{{< svg src="potencial.svg" alt="Potencial entre dos átomos contra su separación: sube muy rápido a distancias cortas, tiene un mínimo en x cero y luego se acerca lentamente a cero. Una parábola punteada coincide con él cerca del mínimo." caption="Cerca del mínimo, el potencial se parece a una parábola." >}}

Por la agitación térmica, los átomos no se quedan quietos: vibran alrededor de
su posición de equilibrio. Si la temperatura no es alta, las vibraciones son
pequeñas y puedes desarrollar $V(x)$ alrededor de $x_0$:

$$
\begin{aligned}
V(x) \simeq V(x_0) &+ \underbrace{V'(x_0)}_{0} (x - x_0) \\
&+ \frac{V''(x_0)}{2} (x - x_0)^2 + \ldots
\end{aligned} \tag{35}
$$

La primera derivada es cero porque $x_0$ es un mínimo. Por la misma razón, la
segunda derivada $g = V''(x_0)$ es positiva. Mide la curvatura del fondo del
potencial. Queda

$$
V(x) \simeq V(x_0) + \frac{g}{2} (x - x_0)^2. \tag{36}
$$

Esta es la **aproximación armónica**: cambias el fondo del potencial por una
parábola. Con ella el problema tiene solución exacta. Con el potencial completo
solo podrías resolverlo de forma numérica.

## La cadena armónica en una dimensión

Considera un cristal de una dimensión con $N$ átomos separados por una distancia
$a$, el **parámetro de red**.

{{< svg src="cadena.svg" alt="Fila de átomos unidos por resortes, en las posiciones x1, x2, x3, x4, x5 y así hasta xN. La distancia entre átomos vecinos es a." caption="Cadena de átomos. En la aproximación armónica, cada par de vecinos está unido por un resorte." >}}

Las posiciones de equilibrio son $x_n = an$. Son fijas: es donde estarían los
átomos si no se movieran. La posición real del átomo $n$ es $X_n$.

Supón que cada átomo interactúa solo con sus dos vecinos más cercanos. La
interacción entre $n$ y $n + 1$ es

$$
V(X_n - X_{n+1}) \simeq V(a) + \frac{g}{2} (X_n - X_{n+1} + a)^2.
$$

Es más cómodo usar el desplazamiento respecto del equilibrio, $q_n = X_n - x_n$:

$$
V(X_n - X_{n+1}) \simeq V(a) + \frac{g}{2} (q_n - q_{n+1})^2. \tag{37}
$$

El primer término es una constante y puedes ignorarlo. La energía potencial
total es

$$
\begin{aligned}
V = {} &\frac{g}{2} (q_1 - q_2)^2 + \frac{g}{2} (q_2 - q_3)^2 + \ldots \\
&+ \frac{g}{2} (q_{N-1} - q_N)^2.
\end{aligned} \tag{38}
$$

Falta un detalle: las **condiciones de borde periódicas**. Agrega una
interacción $\frac{g}{2} (q_N - q_1)^2$ entre el último átomo y el primero. Es
como decir que, si avanzas $N$ sitios, vuelves al punto de partida:

$$
q_{n+N} = q_n. \tag{39}
$$

{{< svg src="anillo.svg" alt="Doce átomos unidos en un anillo. El átomo N está al lado del átomo 1." caption="Con condiciones periódicas, la cadena se cierra en un anillo." >}}

La energía potencial se escribe entonces en una sola suma:

$$
\boxed{V = \frac{g}{2} \sum_{n=1}^{N} (q_n - q_{n+1})^2} \tag{40}
$$

### Las ecuaciones de movimiento

La segunda ley de Newton para el átomo $n$ es

$$
\boxed{m\ddot{q}_n = -\frac{\partial V}{\partial q_n}} \tag{41}
$$

La coordenada $q_n$ aparece solo en dos términos de $V$:

$$
\begin{aligned}
\frac{\partial V}{\partial q_n}
&= \frac{g}{2}\, \frac{\partial}{\partial q_n} \left[(q_{n-1} - q_n)^2 + (q_n - q_{n+1})^2\right] \\
&= g \left[-(q_{n-1} - q_n) + (q_n - q_{n+1})\right] \\
&= -g (q_{n-1} - 2q_n + q_{n+1}).
\end{aligned}
$$

Por lo tanto,

$$
\boxed{m\ddot{q}_n = g (q_{n-1} - 2q_n + q_{n+1})} \tag{42}
$$

Son ecuaciones **acopladas**. Con $N = 10^{23}$ átomos tendrías que resolver
$10^{23}$ ecuaciones a la vez. Parece imposible, pero la aproximación armónica
permite resolverlas de forma exacta.

También puedes obtener (42) con el lagrangiano del sistema,

$$
\boxed{\mathcal{L} = \sum_{n=1}^{N} \frac{m}{2} \dot{q}_n^2 - \frac{g}{2} \sum_{n=1}^{N} (q_n - q_{n+1})^2} \tag{43}
$$

y las ecuaciones de Euler-Lagrange,

$$
\frac{d}{dt} \left(\frac{\partial \mathcal{L}}{\partial \dot{q}_n}\right) - \frac{\partial \mathcal{L}}{\partial q_n} = 0. \tag{44}
$$

El primer término da $m\ddot{q}_n$ y el segundo da $g (q_{n-1} - 2q_n +
q_{n+1})$, así que llegas al mismo resultado.

## La solución: ondas planas

### De ecuaciones diferenciales a álgebra

Cuando las ecuaciones de movimiento son **lineales**, siempre puedes probar una
solución de la forma

$$
q_n(t) = A_n e^{-i\omega t}, \tag{45}
$$

donde $A_n$ y $\omega$ son constantes por determinar. Al derivar dos veces sale
un factor $(-i\omega)^2 = -\omega^2$. El factor $e^{-i\omega t}$ aparece en
todos los términos de (42) y se cancela:

$$
\boxed{-m\omega^2 A_n = g (A_{n-1} - 2A_n + A_{n+1})} \tag{46}
$$

Ya no hay derivadas: es una ecuación **algebraica**. El camino fue

$$
\boxed{\begin{aligned}
&\text{aproximación armónica} \\
&\to \ \text{ecuaciones diferenciales lineales} \\
&\to \ \text{ecuaciones algebraicas lineales}
\end{aligned}} \tag{47}
$$

Reescribe (46) como

$$
\frac{g}{m} (-A_{n-1} + 2A_n - A_{n+1}) = \omega^2 A_n \tag{48}
$$

y agrupa las amplitudes en un vector:

$$
\vec{A} = \begin{pmatrix} A_1 \\ A_2 \\ \vdots \\ A_N \end{pmatrix}. \tag{49}
$$

Define también una matriz $W$. Para $N = 5$ es

$$
W = \frac{g}{m}
\begin{pmatrix}
2 & -1 & 0 & 0 & -1 \\
-1 & 2 & -1 & 0 & 0 \\
0 & -1 & 2 & -1 & 0 \\
0 & 0 & -1 & 2 & -1 \\
-1 & 0 & 0 & -1 & 2
\end{pmatrix}. \tag{50}
$$

Los $-1$ solitarios de las esquinas vienen de las condiciones periódicas. Con
esto, (48) se convierte en

$$
\boxed{W \vec{A} = \omega^2 \vec{A}} \tag{51}
$$

Es un problema de autovalores: $\omega^2$ es un autovalor de $W$ y $\vec{A}$ es
su autovector. Resolver las ecuaciones de Newton se redujo a un problema de
álgebra lineal.

Podrías pedirle a una computadora los autovalores de $W$. Eso se hace con
moléculas, incluso con algunas tan grandes como el ADN. Pero en un cristal $N$
es enorme y necesitas otro método.

### La relación de dispersión

La matriz $W$ es **cíclica**: si tomas una fila y la rotas un lugar a la
derecha, obtienes la fila siguiente. Las matrices cíclicas siempre se
diagonalizan con una **transformada discreta de Fourier**. Para hacerlo, prueba
en (48) la solución

$$
A_n = B\, e^{ikx_n}, \qquad x_n = an. \tag{52}
$$

Al usar $x_n$ en vez de $n$, la constante $k$ tiene unidades de vector de onda.
Los vecinos solo agregan una fase:

$$
A_{n+1} = B\, e^{ikx_n} e^{ika}, \qquad A_{n-1} = B\, e^{ikx_n} e^{-ika}.
$$

Reemplaza en (48) y cancela $B\, e^{ikx_n}$:

$$
\omega^2 = \frac{g}{m} \left(2 - e^{ika} - e^{-ika}\right) = \frac{2g}{m} (1 - \cos ka).
$$

La solución propuesta funciona, y su frecuencia es

$$
\boxed{\omega_k = \sqrt{\frac{2g}{m} (1 - \cos ka)}} \tag{53}
$$

Es una **relación de dispersión**, porque relaciona la frecuencia $\omega$ con
el vector de onda $k$.

### Los valores permitidos de k

Las condiciones periódicas fijan los valores de $k$. Como $A_{n+N} = A_n$, debe
cumplirse $e^{ikaN} = 1$. Entonces $kaN$ es un múltiplo entero de $2\pi$:

$$
\boxed{k = \frac{2\pi\ell}{Na}, \qquad \ell = 0, \pm 1, \pm 2, \ldots} \tag{54}
$$

Es la misma cuantización que la de los fotones en (14), porque $Na = L$ es la
longitud de la cadena.

Aquí aparece una aparente contradicción. Cada $k$ define un autovector, y (54)
da infinitos valores de $k$. Pero $W$ es una matriz de $N \times N$ y solo tiene
$N$ autovectores independientes.

La respuesta es que, si sumas $2\pi/a$ a $k$, obtienes el mismo estado:

$$
e^{i(k + 2\pi/a) x_n} = e^{ikx_n} \underbrace{e^{2\pi i n}}_{1}.
$$

Basta con tomar los $k$ de un intervalo de longitud $2\pi/a$. El intervalo más
usado es

$$
k \in \left[-\frac{\pi}{a}, \frac{\pi}{a}\right], \tag{55}
$$

que en materia condensada se llama **primera zona de Brillouin**. Los valores
permitidos son entonces

$$
\boxed{k = \frac{2\pi\ell}{Na}, \qquad \ell = -\frac{N}{2} + 1, \ldots, \frac{N}{2}} \tag{56}
$$

Son exactamente $N$ valores (aquí $N$ es par), uno para cada autovector.

Falta la constante $B$, que sale de normalizar los autovectores:

$$
1 = \sum_{n=1}^{N} |A_{k,n}|^2 = N |B|^2.
$$

Lo usual es tomar $B$ real, es decir, $B = 1/\sqrt{N}$. Los autovectores de la
matriz cíclica $W$ son

$$
\boxed{\vec{A}_k = \frac{1}{\sqrt{N}}
\begin{pmatrix} e^{ika} \\ e^{2ika} \\ \vdots \\ e^{iNka} \end{pmatrix}, \qquad
A_{k,n} = \frac{1}{\sqrt{N}}\, e^{ikx_n}}
$$

Este resultado es muy importante. Vale para matrices de cualquier tamaño,
siempre que sean cíclicas, y las matrices cíclicas aparecen en todas las áreas
de la física.

### La solución general

Una solución posible de las ecuaciones de Newton (42) es

$$
\boxed{q_n(t) = e^{i(kx_n - \omega_k t)}}
$$

Es una **onda plana**: las vibraciones se propagan por la materia como ondas. La
solución general es una combinación de ondas planas,

$$
\boxed{q_n(t) = \sum_k c_k\, e^{i(kx_n - \omega_k t)}} \tag{57}
$$

donde los coeficientes $c_k$ dependen de las condiciones iniciales. El
desplazamiento físico es la parte real.

## La velocidad del sonido

Mira con más detalle la relación de dispersión:

$$
\omega_k = \sqrt{\frac{2g}{m} (1 - \cos ka)}. \tag{58}
$$

{{< svg src="dispersion.svg" alt="Frecuencia contra k, desde menos pi sobre a hasta pi sobre a. Vale cero en k igual a cero, crece casi en línea recta hacia ambos lados y se aplana en los bordes. Dos rectas punteadas muestran la aproximación c por el valor absoluto de k." caption="Relación de dispersión de la cadena. Cerca de k = 0 coincide con la recta punteada." >}}

Si la longitud de onda es grande, $ka \ll 1$ y puedes usar $\cos ka \simeq 1 -
(ka)^2/2$. Entonces

$$
\boxed{\omega_k \simeq c|k|, \qquad c = \sqrt{\frac{ga^2}{m}}} \tag{59}
$$

Tiene la misma forma que la relación de los fotones. Pero ahora $c$ no es la
velocidad de la luz, sino la **velocidad del sonido** en la cadena.

### Velocidad de fase y velocidad de grupo

Supón que los coeficientes $c_k$ de la solución general (57) se concentran
alrededor de un valor $k_0$. Cerca de él,

$$
\omega_k \simeq \omega_{k_0} + \omega'_{k_0} (k - k_0).
$$

El exponente de (57) se separa en dos partes:

$$
\begin{aligned}
kx_n - \omega_k t \simeq {} &k_0 x_n - \omega_{k_0} t \\
&+ (k - k_0)(x_n - \omega'_{k_0} t),
\end{aligned}
$$

y la solución queda así:

$$
\begin{aligned}
q_n(t) \simeq {} &e^{i(k_0 x_n - \omega_{k_0} t)} \\
&\times \sum_k c_k\, e^{i(k - k_0)(x_n - \omega'_{k_0} t)}.
\end{aligned} \tag{60}
$$

El primer factor es una onda plana perfecta. Avanza con la **velocidad de fase**
$\omega_{k_0}/k_0$. La suma describe el paquete completo, que avanza con la
**velocidad de grupo**:

$$
\boxed{v_k = \frac{\partial \omega_k}{\partial k}} \tag{61}
$$

{{< svg src="paquete.svg" alt="Paquete de ondas: una oscilación rápida dentro de una envolvente punteada con forma de campana. Una flecha indica que la envolvente avanza con velocidad v sub k." caption="Las crestas avanzan con la velocidad de fase. La envolvente avanza con la velocidad de grupo." >}}

Para la cadena conviene usar $1 - \cos ka = 2 \sin^2(ka/2)$:

$$
\omega_k = \sqrt{\frac{4g}{m}} \left|\sin\left(\frac{ka}{2}\right)\right|. \tag{62}
$$

Al derivar, para $k > 0$,

$$
v_k = c \cos\left(\frac{ka}{2}\right). \tag{63}
$$

Para $k < 0$ cambia el signo, porque la onda va en la otra dirección.

La velocidad del sonido depende entonces de $k$. Si $ka \ll 1$, es $c$. En el
otro extremo, cuando $k$ llega a $\pm\pi/a$, la velocidad de grupo es cero: la
vibración es una onda estacionaria. Lo ves en el autovector de $k = \pi/a$:

$$
A_{\pi/a,\, n} = \frac{1}{\sqrt{N}}\, e^{i\pi n} = \frac{1}{\sqrt{N}} (-1)^n.
$$

En el borde de la zona de Brillouin, cada átomo se mueve en sentido opuesto al
de sus vecinos.

{{< svg src="borde.svg" alt="Seis átomos en fila con flechas que alternan entre derecha e izquierda. Debajo se alternan los valores más uno y menos uno." caption="Vibración en el borde de la zona de Brillouin: los vecinos se mueven en sentidos opuestos." >}}

## Fonones

Define unas variables nuevas a partir de la solución general (57):

$$
Q_k = c_k\, e^{-i\omega_k t}. \tag{64}
$$

Con ellas,

$$
q_n = \sum_k Q_k\, e^{ikx_n}. \tag{65}
$$

Las variables $q_n$ y $Q_k$ son transformadas de Fourier una de la otra. Cada
$Q_k$ cumple

$$
\ddot{Q}_k = -\omega_k^2 Q_k, \tag{66}
$$

que es la ecuación de un oscilador armónico de frecuencia $\omega_k$.

Esto se llama **descomposición en modos normales**. Empezaste con $N$ variables
$q_n$ que interactúan entre sí. Con un cambio de coordenadas llegaste a
variables $Q_k$ independientes unas de otras. Las $Q_k$ son los **modos
normales** del sistema.

Ahora es fácil pasar a la mecánica cuántica. Cada modo es un oscilador armónico
y tiene energías $\hbar\omega_k (n_k + 1/2)$, con $n_k = 0, 1, 2, \ldots$ La
energía total es

$$
E = \sum_k \hbar\omega_k \left(n_k + \frac{1}{2}\right). \tag{67}
$$

Las vibraciones también están cuantizadas. Si $n_{k_0} = 3$ para algún $k_0$, el
sistema tiene tres cuantos de vibración con momento $\hbar k_0$. Estos cuantos
se comportan como partículas, igual que los fotones, y se llaman **fonones**:

$$
\boxed{\text{fonón = cuanto de vibración}} \tag{68}
$$

Los fonones no son partículas de verdad, pero en la práctica se comportan como
si lo fueran. Por eso se llaman **cuasipartículas**, o también **excitaciones**.
La materia condensada describe así lo que ocurre dentro de un sólido: con
cuasipartículas que interactúan entre sí y con partículas reales, como los
electrones. Estas son las más importantes:

| Nombre   | Qué es                                |
| -------- | ------------------------------------- |
| Electrón | Partícula real                        |
| Fotón    | Onda electromagnética                 |
| Fonón    | Onda elástica                         |
| Plasmón  | Onda colectiva de electrones          |
| Magnón   | Onda de magnetización                 |
| Polarón  | Electrón más una deformación elástica |
| Excitón  | Onda de polarización                  |

### Los fonones de un cristal real

En tres dimensiones hay varias curvas $\omega(k)$, llamadas **ramas**. Siempre
hay tres **ramas acústicas**, que empiezan en cero y cumplen $\omega_k \simeq
c|k|$ cuando $k$ es pequeño. Cada una tiene su propia velocidad del sonido.

Si la celda del cristal tiene más de un átomo, aparecen además **ramas
ópticas**. Tienen frecuencias altas y son casi planas, así que contribuyen poco
al calor específico a temperaturas bajas.

{{< svg src="ramas.svg" alt="Esquema de la frecuencia contra k. Tres curvas acústicas salen de cero y crecen. Tres curvas ópticas punteadas, casi planas, están en frecuencias altas." caption="Esquema de las ramas de un cristal con dos átomos por celda." >}}

Estas curvas se miden en el laboratorio. El plomo y el aluminio tienen un átomo
por celda y solo muestran ramas acústicas. El silicio y el germanio tienen dos,
y muestran también las ópticas. En el aluminio, el silicio y el germanio, las
curvas calculadas coinciden muy bien con los puntos experimentales.

## De la cadena a una teoría de campos

Vuelve a la ecuación de movimiento:

$$
m\ddot{q}_n = g (q_{n-1} - 2q_n + q_{n+1}). \tag{69}
$$

Supón ahora que $a$ es tan pequeño que no te interesa el detalle de cada átomo.
Es el **límite continuo**. Define un **campo de desplazamiento**

$$
\phi(x_n) = \frac{q_n}{\sqrt{a}}. \tag{70}
$$

El lado derecho de (69) se convierte en una segunda derivada:

$$
\begin{aligned}
q_{n-1} - 2q_n + q_{n+1}
&= \sqrt{a} \left[\phi(x_{n-1}) - 2\phi(x_n) + \phi(x_{n+1})\right] \\
&\simeq \sqrt{a}\, a^2\, \frac{\partial^2 \phi}{\partial x^2}.
\end{aligned}
$$

El factor $\sqrt{a}$ aparece en ambos lados y se cancela:

$$
m\, \frac{\partial^2 \phi}{\partial t^2} = g a^2\, \frac{\partial^2 \phi}{\partial x^2}.
$$

Aquí reconoces la velocidad del sonido (59), $c^2 = ga^2/m$. El resultado es una
**ecuación de onda**:

$$
\boxed{\frac{\partial^2 \phi}{\partial t^2} = c^2\, \frac{\partial^2 \phi}{\partial x^2}} \tag{71}
$$

En el límite continuo, las variables $q_n$ se reemplazan por un campo $\phi(x,
t)$, que da el desplazamiento en la posición $x$ y el tiempo $t$. Esta es la
**teoría de la elasticidad**.

La onda plana $e^{i(kx - \omega t)}$ es solución de (71) solo si $\omega =
c|k|$. El límite continuo borra la física de $k$ grande y conserva solo los
fenómenos de longitud de onda larga, es decir, de baja energía.

Los fonones también aparecen en esta descripción. Son las excitaciones
elementales del campo de desplazamiento, como los fotones lo son del campo
electromagnético y los electrones del campo de Dirac. Esa es la idea de la
**teoría cuántica de campos**: las partículas y las cuasipartículas son
excitaciones elementales de campos cuánticos.

## La transformada rápida de Fourier

Los autovectores de la matriz cíclica (50) son la base de uno de los algoritmos
más usados en computación. Antes tomaste $k$ entre $-\pi/a$ y $\pi/a$. Ahora
toma $k$ entre $0$ y $2\pi/a$, con $\ell = 0, 1, \ldots, N - 1$. Entonces

$$
kx_n = \frac{2\pi\ell}{Na}\, na = \frac{2\pi n\ell}{N}.
$$

Define

$$
\boxed{\omega = e^{2\pi i/N}} \tag{72}
$$

Esta $\omega$ es un número complejo y no una frecuencia. Los autovectores quedan
así:

$$
\vec{A}_\ell = \frac{1}{\sqrt{N}}
\begin{pmatrix} \omega^\ell \\ \omega^{2\ell} \\ \vdots \\ \omega^{N\ell} \end{pmatrix}. \tag{73}
$$

Si numeras también los átomos desde cero, $n = 0, 1, \ldots, N - 1$, las
componentes son

$$
A_{\ell n} = \frac{1}{\sqrt{N}}\, \omega^{\ell n}. \tag{74}
$$

La matriz que tiene estos autovectores como columnas, sin el factor
$1/\sqrt{N}$, es la **matriz de Fourier**:

$$
F_N =
\begin{pmatrix}
1 & 1 & 1 & \cdots \\
1 & \omega & \omega^2 & \cdots \\
1 & \omega^2 & \omega^4 & \cdots \\
\vdots & \vdots & \vdots & \ddots \\
1 & \omega^{N-1} & \omega^{2(N-1)} & \cdots
\end{pmatrix}. \tag{75}
$$

En forma compacta (el manuscrito salta los números 76 y 77),

$$
\boxed{(F_N)_{\ell n} = \omega^{\ell n}, \qquad \ell, n = 0, \ldots, N - 1} \tag{78}
$$

Multiplicar un vector $\vec{y}$ por $F_N$ es calcular su **transformada discreta
de Fourier**:

$$
\vec{c} = F_N\, \vec{y}, \qquad c_\ell = \sum_{n=0}^{N-1} e^{2\pi i \ell n/N}\, y_n. \tag{79}
$$

Si $\vec{y}$ son datos en el espacio real, $\vec{c}$ son los mismos datos en el
espacio de frecuencias. Para volver usas la matriz conjugada, porque $F_N$ es
unitaria salvo por un factor $N$:

$$
F_N F_N^\dagger = F_N^\dagger F_N = N I, \tag{80}
$$

donde $I$ es la matriz identidad.

### La idea del algoritmo

Calcular $F_N\, \vec{y}$ de forma directa requiere $N^2$ multiplicaciones. En
1965, J. Cooley y J. Tukey mostraron que basta con un número del orden de $N \ln
N$. Es una mejora enorme. El método se llama **transformada rápida de Fourier**,
o FFT por sus siglas en inglés.

La clave es escribir $F_N$ en términos de $F_{N/2}$. Si $N = 2^L$, puedes
repetir el paso y llegar a matrices cada vez más pequeñas.

Sea $M = N/2$. Separa las componentes pares y las impares de $\vec{y}$, y
escribe $\omega_N$ para recordar el tamaño:

$$
\begin{aligned}
c_\ell &= \sum_{n=0}^{N-1} \omega_N^{\ell n}\, y_n \\
&= \sum_{n=0}^{M-1} \omega_N^{2\ell n}\, y_{2n} + \sum_{n=0}^{M-1} \omega_N^{\ell(2n+1)}\, y_{2n+1}.
\end{aligned}
$$

Como $\omega_N^2 = e^{4\pi i/N} = \omega_M$,

$$
c_\ell = \sum_{n=0}^{M-1} \omega_M^{\ell n}\, y_{2n} + \omega_N^\ell \sum_{n=0}^{M-1} \omega_M^{\ell n}\, y_{2n+1}.
$$

Las dos sumas son transformadas de tamaño $N/2$: una de las componentes pares y
otra de las impares. En forma de matrices,

$$
F_N =
\begin{pmatrix} I_M & D_M \\ I_M & -D_M \end{pmatrix}
\begin{pmatrix} F_M & 0 \\ 0 & F_M \end{pmatrix}
\Pi_N.
$$

La matriz $\Pi_N$ reordena los datos: primero los de índice par, $0, 2, 4,
\ldots$, y después los de índice impar, $1, 3, 5, \ldots$ La matriz $I_M$ es la
identidad y $D_M$ es diagonal:

$$
D_M = \text{diag}\left(1, \omega_{2M}, \omega_{2M}^2, \ldots, \omega_{2M}^{M-1}\right).
$$

Luego haces lo mismo con cada $F_M$. El orden de los datos pasa a ser $0, 4, 8,
\ldots$, después $2, 6, 10, \ldots$, después $1, 5, 9, \ldots$ y al final $3, 7,
11, \ldots$ Sigues hasta que no quede nada por dividir.

Con $N = 2^L$ hay $L$ pasos, y cada uno requiere $N/2$ multiplicaciones. El
total es $NL/2$ en vez de $N^2$. Por ejemplo, para $N = 1024 = 2^{10}$:

| Método  | Multiplicaciones               |
| ------- | ------------------------------ |
| Directo | $1024^2 \simeq 1\,000\,000$    |
| FFT     | $1024 \times 10/2 \simeq 5000$ |

La FFT es unas 200 veces más rápida, y la ventaja crece con $N$.
