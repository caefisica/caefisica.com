---
title: "Entropía y flujo de calor"
description:
  "La entropía de una distribución de probabilidad, la tercera ley, el mínimo de
  la energía libre y por qué el calor fluye de lo caliente a lo frío."
lead:
  "La entropía de una distribución de probabilidad, la tercera ley, el mínimo de
  la energía libre y por qué el calor fluye de lo caliente a lo frío."
date: 2026-12-10T11:00:00-05:00
draft: false
weight: 85
label: "8a"
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 8a de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-08a" >}}).

Este texto complementa el [capítulo
8]({{< relref "/apuntes/física-estadística/8-leyes-de-la-termodinámica" >}}).
Allí la entropía apareció al estudiar el calor. Aquí el camino es el inverso:
empezamos con la definición de entropía y de ella sacamos el calor. Por eso
algunos resultados se repiten. La última sección es nueva y demuestra que el
calor fluye de lo caliente a lo frío.

## La entropía de una distribución

La **entropía** de una distribución de probabilidad $P_n$ se define como

$$
S = -k_B \sum_n P_n \ln P_n. \tag{1}
$$

En termodinámica se llama entropía de Gibbs. En teoría de la probabilidad se
llama entropía de Shannon y se define sin la constante $k_B$.

La entropía mide el **desorden** de la distribución. Para verlo, fíjate en que
$S$ es una suma de términos de la forma $-p \ln p$, con $p$ entre 0 y 1. Esta
función vale cero en $p = 0$ y en $p = 1$, y es positiva entre los dos.

Supongamos que el resultado es seguro: $P_m = 1$ para un estado $m$ y $P_n = 0$
para los demás. Todos los términos son cero, así que

$$
S = 0 \quad \text{si el resultado es seguro.} \tag{2}
$$

En el otro extremo, la entropía es máxima cuando todas las probabilidades son
iguales. Si hay $\Omega$ estados,

$$
P_n = \frac{1}{\Omega}. \tag{3}
$$

Esta es la configuración de **máximo desorden**. Su entropía es

$$
S = -k_B \sum_n \frac{1}{\Omega} \ln\frac{1}{\Omega}
= -k_B\, \Omega\, \frac{1}{\Omega} \ln\frac{1}{\Omega},
$$

porque la suma tiene $\Omega$ términos iguales. Entonces

$$
\boxed{S = k_B \ln \Omega} \tag{4}
$$

El caso más simple tiene dos estados, con probabilidades $p$ y $1 - p$. La
entropía es cero en los extremos, donde sabemos qué va a pasar. El máximo está
en $p = 1/2$, donde no tenemos ninguna pista.

{{< svg src="dos-estados.svg" alt="Entropía de dos estados en función de p. Vale cero en p igual a 0 y en p igual a 1. Su máximo es el logaritmo natural de 2, en p igual a 0.5." caption="Entropía de una distribución con dos estados, dividida entre la constante de Boltzmann. El eje horizontal es la probabilidad p de uno de ellos." >}}

**Ejercicio.** Demuestra que la distribución (3) es la que maximiza $S$. El
cálculo se parece mucho al que haremos en la ecuación (23).

## La entropía de un estado térmico

La definición (1) sirve para cualquier distribución de probabilidad. Pero en un
estado térmico la entropía tiene un significado especial. Tomemos la
distribución de Gibbs:

$$
P_n = \frac{e^{-\beta E_n}}{Z}. \tag{5}
$$

Su logaritmo es $\ln P_n = -\beta E_n - \ln Z$. Si lo reemplazamos en (1),

$$
S = k_B \beta \underbrace{\sum_n E_n P_n}_{U} + k_B \ln Z \underbrace{\sum_n P_n}_{1}.
$$

Recordemos las definiciones de la energía interna y de la energía libre:

$$
U = \sum_n E_n P_n, \tag{6}
$$

$$
F = -k_B T \ln Z. \tag{7}
$$

Con ellas obtenemos

$$
\boxed{S = \frac{U - F}{T}} \tag{8}
$$

La entropía de un estado térmico es la diferencia entre la energía interna y la
energía libre, dividida entre la temperatura.

Hay otra forma de escribirla. Sabemos que

$$
U = -\frac{\partial}{\partial \beta} \ln Z = k_B T^2 \frac{\partial}{\partial T} \ln Z. \tag{9}
$$

Entonces

$$
S = k_B T \frac{\partial}{\partial T} \ln Z + k_B \ln Z
= k_B \frac{\partial}{\partial T} (T \ln Z).
$$

Al comparar con (7), vemos que

$$
\boxed{S = -\frac{\partial F}{\partial T}} \tag{10}
$$

Esta fórmula se parece a la de la magnetización:

$$
M = -\frac{\partial F}{\partial B}.
$$

El campo $B$ es el estímulo y la magnetización $M$ es la respuesta. Con $T$ y
$S$ pasa algo similar: la temperatura es el estímulo y el desorden es la
respuesta. La comparación tiene un límite, porque el campo y la temperatura son
cantidades de naturaleza distinta.

## La entropía y la capacidad calorífica

La capacidad calorífica se define como

$$
C = \frac{\partial U}{\partial T}. \tag{11}
$$

De (8) sale $U = F + TS$. Al derivar,

$$
C = \frac{\partial F}{\partial T} + S + T \frac{\partial S}{\partial T}.
$$

Pero $\partial F/\partial T = -S$, así que los dos primeros términos se cancelan
y queda

$$
C = T \frac{\partial S}{\partial T}. \tag{12}
$$

Así se mide la entropía en un laboratorio. Se mide $C$ a distintas temperaturas
y se integra $C/T$:

$$
S = \int \frac{C}{T}\, dT + \text{constante}. \tag{13}
$$

Con este método, la entropía se conoce salvo una constante.

Como $S = -\partial F/\partial T$, también podemos escribir (12) con la segunda
derivada de $F$. En resumen, hay tres fórmulas equivalentes para la capacidad
calorífica:

$$
C = \frac{\partial U}{\partial T} = T \frac{\partial S}{\partial T} = -T \frac{\partial^2 F}{\partial T^2}. \tag{14}
$$

## El límite de temperatura cero

¿Qué pasa con $P_n$, $U$, $S$ y $C$ cuando $T \to 0$? La respuesta depende de la
**degeneración** del estado fundamental, es decir, de cuántos estados tienen la
energía mínima $E_0$. Digamos que son $g$ y numerémoslos con $i = 1, \ldots, g$.
Las energías quedan ordenadas así:

$$
E_0 = E_{0,i} < E_1 \leq E_2 \leq E_3 \leq \cdots \tag{15}
$$

Comparemos la probabilidad de un estado fundamental con la de un estado
excitado, con $n \neq 0$:

$$
\frac{P_{0,i}}{P_n} = e^{\beta (E_n - E_0)}.
$$

Como $E_n > E_0$, el exponente es positivo. Cuando $T \to 0$, $\beta$ crece sin
límite y el cociente se vuelve enorme:

$$
P_{0,i} \gg P_n. \tag{16}
$$

Los estados excitados se vacían:

$$
\lim_{T \to 0} P_n = 0 \qquad (n \neq 0). \tag{17}
$$

La distribución de Gibbs solo depende de la energía, así que los $g$ estados
fundamentales tienen la misma probabilidad. Como deben sumar 1,

$$
\lim_{T \to 0} P_{0,i} = \frac{1}{g}. \tag{18}
$$

La energía interna tiende entonces a la energía del estado fundamental:

$$
\lim_{T \to 0} U = E_0. \tag{19}
$$

En la entropía solo quedan los $g$ estados fundamentales:

$$
S = -k_B \sum_{i=1}^{g} \frac{1}{g} \ln\frac{1}{g}.
$$

Es decir,

$$
\boxed{\lim_{T \to 0} S = k_B \ln g} \tag{20}
$$

### La tercera ley

Este resultado es la base de la **tercera ley de la termodinámica**: la entropía
de un sistema físico tiende a una constante finita cuando $T \to 0$.

También se puede decir con la capacidad calorífica. El cambio de entropía entre
$0$ y $T$ es la integral de $C/T$. Si $C$ tendiera a un valor distinto de cero,
esa integral sería infinita. Por eso la capacidad calorífica de un sistema
físico tiende a cero cuando $T \to 0$.

Casi siempre, la degeneración $g$ es un número pequeño, como 2 o 17. En ese
caso, la entropía por partícula tiende a cero cuando el número de partículas $N$
es grande:

$$
\frac{S}{N} = \frac{k_B}{N} \ln g \to 0.
$$

Por eso los libros antiguos enuncian la tercera ley así: la entropía por
partícula tiende a cero cuando $T \to 0$.

Pero hay materiales, como los **vidrios de espín**, donde la degeneración crece
con el tamaño del sistema como $g \sim \lambda^N$, con $\lambda$ constante.
Entonces

$$
\frac{S}{N} = \frac{k_B}{N} \ln \lambda^N = k_B \ln \lambda,
$$

que no es cero. Lo más correcto es decir que la entropía tiende a una constante.
En muchos casos esa constante es cero, pero no siempre.

## El equilibrio minimiza la energía libre

A temperatura cero, el sistema va al estado fundamental, que es la configuración
de menor energía. A otras temperaturas esto ya no es cierto, porque hay
fluctuaciones térmicas. Vamos a demostrar que entonces el sistema tiende a la
configuración de menor **energía libre**.

De (8) obtenemos

$$
F = U - TS. \tag{21}
$$

La energía libre es una competencia entre dos términos. $U$ baja cuando el
sistema ocupa los estados de menor energía. $-TS$ baja cuando el sistema se
desordena. La temperatura decide cuánto pesa el desorden.

Con (1) y (6) podemos escribir

$$
F = \sum_n \left( E_n P_n + k_B T\, P_n \ln P_n \right). \tag{22}
$$

Esta fórmula se puede usar como definición general de la energía libre, válida
para cualquier distribución $P_n$. Queremos encontrar la distribución que la
hace mínima.

Tenemos que minimizar $F$ con respecto a cada $P_n$, pero con una condición: las
probabilidades deben sumar 1. Para incluirla usamos un **multiplicador de
Lagrange** $\alpha$:

$$
\begin{aligned}
F' = {} & \sum_n \left( E_n P_n + k_B T\, P_n \ln P_n \right) \\
& {} + \alpha \left( \sum_n P_n - 1 \right).
\end{aligned} \tag{23}
$$

La derivada con respecto a $\alpha$ nos devuelve la condición:

$$
\frac{\partial F'}{\partial \alpha} = \sum_n P_n - 1 = 0.
$$

La derivada con respecto a $P_n$ es

$$
\frac{\partial F'}{\partial P_n} = E_n + k_B T \ln P_n + k_B T + \alpha = 0.
$$

Despejamos el logaritmo,

$$
\ln P_n = -\frac{E_n}{k_B T} - \frac{\alpha}{k_B T} - 1,
$$

y obtenemos

$$
P_n = e^{-\beta E_n}\, e^{-\beta \alpha - 1}.
$$

El segundo factor es el mismo para todos los estados. Elegimos $\alpha$ para que
las probabilidades sumen 1, es decir, $e^{-\beta \alpha - 1} = 1/Z$. El
resultado es la distribución de Gibbs:

$$
P_n = \frac{e^{-\beta E_n}}{Z}.
$$

Es un mínimo, porque la segunda derivada de $F'$ con respecto a $P_n$ es $k_B
T/P_n$, que siempre es positiva. La conclusión es que **el equilibrio térmico es
la configuración que minimiza la energía libre**.

Por ejemplo, tomemos dos niveles, con energías $0$ y $\varepsilon$, a la
temperatura en que $k_B T = \varepsilon$. Si $p$ es la probabilidad del nivel de
arriba, el mínimo de $F$ está en $p = 1/(e + 1) \approx 0.27$. Es justo el valor
que da la distribución de Gibbs.

{{< svg src="energia-libre.svg" alt="Energía libre de dos niveles en función de p. Empieza en 0, baja hasta un mínimo de menos 0.31 en p igual a 0.27 y sube hasta 1 en p igual a 1." caption="Energía libre de dos niveles cuando la energía térmica es igual a la separación ε, dividida entre ε. El eje horizontal es la probabilidad p del nivel de arriba." >}}

## Calor

Un sistema está en contacto con un baño a temperatura $T$. Sus probabilidades
son $P_n(T)$ y su energía interna es

$$
U(T) = \sum_n E_n P_n(T). \tag{24}
$$

Ahora lo sacamos de ese baño y lo ponemos en otro, a temperatura $T + \Delta T$.

{{< svg src="dos-banos.svg" alt="Dos cajas, una con un baño a temperatura T y otra con un baño a temperatura T más delta T. Una flecha lleva el sistema de la primera a la segunda." caption="El sistema pasa de un baño a otro con una temperatura un poco distinta." >}}

Al inicio, el sistema intercambia energía con su nuevo baño. Después de un
tiempo llega a un nuevo equilibrio, con probabilidades $P_n(T + \Delta T)$ y
energía interna

$$
U(T + \Delta T) = \sum_n E_n P_n(T + \Delta T). \tag{25}
$$

La diferencia de energía es el **calor** que intercambió con el nuevo baño:

$$
\Delta Q = U(T + \Delta T) - U(T). \tag{26}
$$

Si $\Delta T$ es pequeño, podemos usar la serie de Taylor

$$
f(x + \Delta x) \simeq f(x) + \frac{\partial f}{\partial x}\, \Delta x, \tag{27}
$$

y obtenemos

$$
\Delta Q = \frac{\partial U}{\partial T}\, \Delta T = C(T)\, \Delta T. \tag{28}
$$

De aquí viene el nombre de capacidad calorífica. Además, $C(T) \geq 0$, así que
$\Delta Q$ tiene el mismo signo que $\Delta T$:

- Si $\Delta T > 0$, entonces $\Delta Q > 0$ y entra calor al sistema.
- Si $\Delta T < 0$, entonces $\Delta Q < 0$ y sale calor del sistema.

Con (12) también podemos escribir $\Delta Q = T\, (\partial S/\partial T)\,
\Delta T$. Es decir,

$$
\boxed{\Delta Q = T\, \Delta S} \tag{29}
$$

Esta es una relación famosa de la termodinámica, entre el calor y el cambio de
entropía. En el capítulo 8 vimos que también vale cuando un agente hace trabajo
sobre el sistema, siempre que el proceso sea cuasiestático.

En un proceso **adiabático** no hay intercambio de calor. Según (29), si además
es cuasiestático, la entropía se mantiene constante.

## El teorema de Jarzynski y Wójcik

Todos sabemos que el calor fluye de lo caliente a lo frío. Ahora lo vamos a
**demostrar**, con solo dos ingredientes: la distribución de Gibbs y la
invariancia ante la inversión del tiempo.

El cálculo viene de un artículo de Christopher Jarzynski y Daniel Wójcik,
publicado en
[_Physical Review Letters_ **92**, 230602 (2004)](https://doi.org/10.1103/PhysRevLett.92.230602).
Aquí lo hacemos para sistemas clásicos. El artículo también trata el caso
cuántico, y el resultado final es el mismo.

### Dos sistemas en contacto

Tenemos dos sistemas cualesquiera, A y B. Cada uno está en equilibrio con su
propio baño, a temperaturas $T_A$ y $T_B$. Al inicio no hay ningún contacto
entre ellos. En $t = 0$ los separamos de sus baños y los juntamos. Desde ese
momento intercambian energía.

{{< svg src="contacto.svg" alt="Arriba, los sistemas A y B, cada uno dentro de su baño. Abajo, los dos sistemas sin baños y pegados uno al otro, con una flecha Q que va de A hacia B." caption="Cada sistema empieza en equilibrio con su baño. Después, los dos sistemas solo interactúan entre sí. El calor Q es positivo cuando entra a B." >}}

Llamemos $y_A$ al microestado de A y $y_B$ al de B. Para $t > 0$, la energía
total es

$$
H(y_A, y_B) = H_A(y_A) + H_B(y_B) + V(y_A, y_B), \tag{30}
$$

donde $V$ es la **energía de interacción**. Vamos a suponer que es pequeña:

$$
V \ll H_A, H_B. \tag{31}
$$

Esta es la aproximación de **acoplamiento débil**. Suele ser buena, porque $H_A$
y $H_B$ crecen con el volumen de los sistemas, mientras que $V$ crece con la
superficie de contacto. En un sistema grande, hay muchos menos átomos en la
superficie que en el interior.

Sea $y = (y_A, y_B)$, y sea $y_t$ el microestado en el instante $t$. En $t = 0$,
los sistemas venían de estar en equilibrio con sus baños. Por eso $y_0$ es una
variable aleatoria, con probabilidad

$$
P(y_0) = \frac{e^{-\beta_A H_A(y_{A,0})}}{Z_A}\, \frac{e^{-\beta_B H_B(y_{B,0})}}{Z_B}. \tag{32}
$$

Para $t > 0$ ya no hay baños, así que $y_t$ sigue las leyes de Newton. La
evolución es determinista, pero la condición inicial es aleatoria.

### El calor es una variable aleatoria

Dejamos pasar un tiempo $\tau$ y medimos cuánto cambió la energía de cada
sistema:

$$
\begin{aligned}
\Delta E_A &= H_A(y_{A,\tau}) - H_A(y_{A,0}), \\
\Delta E_B &= H_B(y_{B,\tau}) - H_B(y_{B,0}).
\end{aligned} \tag{33}
$$

La energía total se conserva y la interacción es débil. Entonces

$$
\Delta E_A \simeq -\Delta E_B, \tag{34}
$$

es decir, toda la energía que sale de A entra a B. Esto nos permite definir el
calor que intercambiaron:

$$
\hat{Q}(y_0) = \Delta E_B \simeq -\Delta E_A. \tag{35}
$$

Con esta definición, $\hat{Q} > 0$ significa que entró energía a B.

Como $y_0$ es una variable aleatoria, el calor $\hat{Q}(y_0)$ también lo es. Por
eso lleva un sombrero. Podemos hablar entonces de la **distribución del calor**,
$P_\tau(Q)$, que es la densidad de probabilidad de que haya pasado un calor $Q$
de A a B después de un tiempo $\tau$. Con la fórmula para cambiar de variable
aleatoria,

$$
P_\tau(Q) = \int dy_0\, P(y_0)\, \delta\left[Q - \hat{Q}(y_0)\right]. \tag{36}
$$

### La película al revés

Aquí entra el ingrediente principal, la **invariancia ante la inversión del
tiempo**. Si filmas un movimiento que cumple las leyes de Newton y pasas la
película al revés, lo que ves también cumple las leyes de Newton. Con la
ecuación de Schrödinger pasa lo mismo.

Tomemos una partícula con posición $q_t$ y momento $p_t$, entre $t = 0$ y $t =
\tau$. Su trayectoria **invertida en el tiempo** es

$$
\bar{y}_t = (q_{\tau - t},\, -p_{\tau - t}). \tag{37}
$$

El momento cambia de signo porque es proporcional a $dq/dt$, y en la película al
revés las velocidades apuntan al otro lado. La trayectoria invertida también es
una solución de las ecuaciones de Newton.

{{< svg src="trayectoria.svg" alt="Plano con la posición q en el eje horizontal y el momento p en el vertical. La trayectoria original va de izquierda a derecha por encima del eje q. La invertida es su reflejo por debajo del eje y va de derecha a izquierda." caption="Una trayectoria y su inversa en el tiempo, que es la línea discontinua. La inversa empieza donde termina la original, con el momento opuesto." >}}

La energía de un sistema no cambia si invertimos todos los momentos. Por
ejemplo, la energía cinética depende de $p^2$. Como $\bar{y}_0$ es $y_\tau$ con
los momentos invertidos, y $\bar{y}_\tau$ es $y_0$ con los momentos invertidos,

$$
\begin{aligned}
H(y_\tau) &= H(\bar{y}_0), \\
H(y_0) &= H(\bar{y}_\tau).
\end{aligned} \tag{38}
$$

Lo mismo vale para $H_A$ y $H_B$ por separado. El calor en la trayectoria
invertida es entonces

$$
\begin{aligned}
\hat{Q}(\bar{y}_0) &= H_B(\bar{y}_{B,\tau}) - H_B(\bar{y}_{B,0}) \\
&= H_B(y_{B,0}) - H_B(y_{B,\tau}).
\end{aligned}
$$

Es decir,

$$
\hat{Q}(\bar{y}_0) = -\hat{Q}(y_0). \tag{39}
$$

Por cada trayectoria que intercambia un calor $\hat{Q}(y_0)$, hay otra que
intercambia el calor opuesto.

Pero las dos no son igual de probables. La probabilidad de empezar en
$\bar{y}_0$ es

$$
P(\bar{y}_0) = \frac{e^{-\beta_A H_A(\bar{y}_{A,0})}}{Z_A}\, \frac{e^{-\beta_B H_B(\bar{y}_{B,0})}}{Z_B}. \tag{40}
$$

Por (38), $H_A(\bar{y}_{A,0}) = H_A(y_{A,\tau})$, y lo mismo para B. Al dividir
(32) entre (40), las funciones de partición se cancelan y en el exponente quedan
los cambios de energía:

$$
\begin{aligned}
\frac{P(y_0)}{P(\bar{y}_0)} &= e^{\beta_A \left[H_A(y_{A,\tau}) - H_A(y_{A,0})\right]} \\
&\quad \times e^{\beta_B \left[H_B(y_{B,\tau}) - H_B(y_{B,0})\right]} \\
&= e^{\beta_A \Delta E_A + \beta_B \Delta E_B}.
\end{aligned}
$$

Con $\Delta E_B = \hat{Q}$ y $\Delta E_A = -\hat{Q}$,

$$
\frac{P(y_0)}{P(\bar{y}_0)} = e^{\Delta\beta\, \hat{Q}(y_0)}, \qquad \Delta\beta = \beta_B - \beta_A. \tag{41}
$$

### El resultado

Volvamos a la distribución del calor (36). Usamos (41) para cambiar $P(y_0)$ por
$P(\bar{y}_0)$, y (39) para cambiar $\hat{Q}(y_0)$ por $-\hat{Q}(\bar{y}_0)$. La
delta nos permite escribir $Q$ en lugar de $\hat{Q}$ en la exponencial, que sale
de la integral:

$$
\begin{aligned}
P_\tau(Q) &= \int dy_0\, P(y_0)\, \delta\left[Q - \hat{Q}(y_0)\right] \\
&= e^{\Delta\beta\, Q} \int dy_0\, P(\bar{y}_0)\, \delta\left[Q + \hat{Q}(\bar{y}_0)\right].
\end{aligned}
$$

Ahora cambiamos la variable de integración de $y_0$ a $\bar{y}_0$. Las leyes de
Newton conservan el volumen en el espacio de fases (es el teorema de Liouville),
e invertir los momentos también. Por eso $dy_0 = d\bar{y}_0$, y la última
integral es la definición de $P_\tau(-Q)$. Llegamos al **teorema de fluctuación
de Jarzynski y Wójcik**:

$$
\boxed{\frac{P_\tau(Q)}{P_\tau(-Q)} = e^{\Delta\beta\, Q}} \qquad \Delta\beta = \beta_B - \beta_A. \tag{42}
$$

El teorema compara la probabilidad de que pase un calor $Q$ de A a B con la de
que pase el mismo calor en sentido contrario. Vale para cualquier tiempo $\tau$.

Si A está más caliente que B, $T_A > T_B$ y $\Delta\beta > 0$. Entonces, si $Q$
es positivo,

$$
P_\tau(Q) > P_\tau(-Q).
$$

Es más probable que el calor fluya de lo caliente a lo frío.

{{< svg src="distribucion-calor.svg" alt="Distribución del calor en forma de campana, con el centro a la derecha del cero. La altura en 2 es mucho mayor que en menos 2. La parte con calor negativo está sombreada." caption="Una distribución gaussiana que cumple el teorema. En los puntos marcados, la razón entre las dos alturas es e², cerca de 7.4. En la zona sombreada, el calor va de lo frío a lo caliente." >}}

En un sistema macroscópico, $Q$ es enorme comparado con la energía térmica, y
$e^{\Delta\beta\, Q}$ es un número gigantesco. Por eso en la vida diaria siempre
vemos que el calor va de lo caliente a lo frío. Eso es la **segunda ley**. Para
observar violaciones hay que mirar sistemas microscópicos.

### La segunda ley en promedio

Con (42) podemos calcular otro promedio:

$$
\begin{aligned}
\left\langle e^{-\Delta\beta\, Q} \right\rangle &= \int dQ\, e^{-\Delta\beta\, Q}\, P_\tau(Q) \\
&= \int dQ\, e^{-\Delta\beta\, Q}\, e^{\Delta\beta\, Q}\, P_\tau(-Q) \\
&= \int dQ\, P_\tau(-Q) = 1.
\end{aligned}
$$

Es decir,

$$
\boxed{\left\langle e^{-\Delta\beta\, Q} \right\rangle = 1} \tag{43}
$$

Esta es una **igualdad de Jarzynski**, o igualdad fuera del equilibrio. En el
capítulo 8 vimos una parecida para el trabajo.

La exponencial es una función convexa, así que cumple la desigualdad de Jensen:

$$
\left\langle e^{-\Delta\beta\, Q} \right\rangle \geq e^{-\Delta\beta \langle Q \rangle}.
$$

El lado izquierdo es 1. Entonces $e^{-\Delta\beta \langle Q \rangle} \leq 1$, y
al tomar el logaritmo queda $\Delta\beta \langle Q \rangle \geq 0$. Si A está
más caliente que B, $\Delta\beta > 0$ y

$$
\boxed{\langle Q \rangle \geq 0} \tag{44}
$$

En palabras: **en promedio, el calor fluye de lo caliente a lo frío**. En un
sistema macroscópico, cada resultado $Q$ es casi igual al promedio $\langle Q
\rangle$, así que no hace falta distinguirlos.
