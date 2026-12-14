---
title: "Ecuaciones de movimiento de Hamilton"
description:
  "La formulación hamiltoniana, los momentos canónicos, la transformada de
  Legendre, las ecuaciones canónicas y el espacio de fase."
lead:
  "La formulación hamiltoniana, los momentos canónicos, la transformada de
  Legendre, las ecuaciones canónicas y el espacio de fase."
date: 2026-12-14T00:00:00-05:00
draft: false
weight: 30
contributors: ["richard-avalos"]
types: ["física"]
---

## Dinámica hamiltoniana

Considerando un sistema con $n$ coordenadas generalizadas ($n$ grados de
libertad) $(q_1, \ldots, q_n)$ y lagrangiano $L(q_1, \ldots, q_n, \dot{q}_1,
\ldots, \dot{q}_n, t)$. Entonces tiene $n$ ecuaciones diferenciales ordinarias
de segundo orden en el tiempo, denominadas ecuaciones de Lagrange:

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{q}_i} - \frac{\partial L}{\partial q_i} = 0, \qquad i = 1, \ldots, n
$$

La teoría hamiltoniana fue desarrollada por Hamilton en el siglo XIX. Está
basada en la sustitución de las $n$ ecuaciones de movimiento dadas por la
ecuación de Lagrange por un conjunto duplicado ($2n$) de ecuaciones
diferenciales ordinarias de primer orden en el tiempo.

### Formulación hamiltoniana

Se introducen $2n$ coordenadas $(q_1, \ldots, q_n, p_1, \ldots, p_n)$ y se
construye una función $H(q_1, \ldots, q_n, p_1, \ldots, p_n, t)$. Las ecuaciones
de movimiento son ahora $2n$ ecuaciones diferenciales ordinarias de primer orden
denominadas **ecuaciones de Hamilton**.

#### Momento canónico

Sabemos que

$$
p_i = \frac{\partial L}{\partial \dot{q}_i}, \qquad i = 1, \ldots, n \tag{1}
$$

Sea la matriz hessiana $W = (w_{ij})$, donde

$$
w_{ij} = \frac{\partial^2 L}{\partial \dot{q}_i \partial \dot{q}_j}
$$

Suponemos que $\det W \neq 0$; esta hipótesis es para garantizar que las
ecuaciones $p_i = \partial L/\partial \dot{q}_i$ ($n$ ecuaciones) pueden ser
resueltas para las $n$ velocidades generalizadas $\dot{q}_i$ en función de $p_i$
y las variables $q_i$ y $t$. Entonces, por el teorema de la función implícita,
las ecuaciones (1) pueden ser resueltas para las velocidades generalizadas:

$$
\dot{q}_i = f_i(q, p, t)
$$

### Función de Hamilton

La función $H(q, p, t)$ se define como

$$
H(q, p, t) = \sum_{i=1}^n \dot{q}_i p_i - L(q, \dot{q}, t)
$$

donde, en el segundo miembro, debe sustituirse $\dot{q}_i$ por $f_i(q, p, t)$.
La transformación de $L(q, \dot{q}, t)$ en $H(q, p, t)$ es conocida como
transformación de Legendre.

## Transformadas de Legendre

Supóngase que se tiene la relación $F = F(u_1, \ldots, u_n) = F(u_i)$, $i = 1,
\ldots, n$, llamada relación fundamental.

Ahora tomando las variables

$$
v_i = \frac{\partial F(u_j)}{\partial u_i}
$$

como variables independientes sin perder nada de información contenida en la
relación fundamental, se quiere escribir $F = F(v_i)$. Una transformada de
Legendre da como resultado una nueva función en la que se sustituye una o más
variables independientes por la derivada de la función original respecto a esa
variable.

1. **Para funciones de una variable.** Función convexa: $\dfrac{d^2F(u)}{du^2}
   \geq 0$ (estrictamente convexa si $> 0$). Función cóncava:
   $\dfrac{d^2F(u)}{du^2} \leq 0$ (estrictamente cóncava si $< 0$).

2. **Para funciones de varias variables.** La matriz hessiana $\mathbf{M}$ de
   una función de $n$ variables $F = F(u_1, \ldots, u_n)$ es la matriz cuadrada
   simétrica $n \times n$ formada por las segundas derivadas de $F$, cuyos
   elementos vienen dados por $M_{ij} = \dfrac{\partial^2 F}{\partial u_i
   \partial u_j}$:

   $$
   \mathbf{M} = \begin{pmatrix} \dfrac{\partial^2 F}{\partial u_1^2} & \dfrac{\partial^2 F}{\partial u_1 \partial u_2} & \cdots & \dfrac{\partial^2 F}{\partial u_1 \partial u_n} \\ \dfrac{\partial^2 F}{\partial u_2 \partial u_1} & \dfrac{\partial^2 F}{\partial u_2^2} & \cdots & \dfrac{\partial^2 F}{\partial u_2 \partial u_n} \\ \vdots & \vdots & \ddots & \vdots \\ \dfrac{\partial^2 F}{\partial u_n \partial u_1} & \dfrac{\partial^2 F}{\partial u_n \partial u_2} & \cdots & \dfrac{\partial^2 F}{\partial u_n^2} \end{pmatrix}
   $$

   Se llaman **menores principales dominantes** $D_k$ a los $n$ determinantes

   $$
   D_1 = \frac{\partial^2 F}{\partial u_1^2}, \qquad D_2 = \begin{vmatrix} \dfrac{\partial^2 F}{\partial u_1^2} & \dfrac{\partial^2 F}{\partial u_1 \partial u_2} \\ \dfrac{\partial^2 F}{\partial u_2 \partial u_1} & \dfrac{\partial^2 F}{\partial u_2^2} \end{vmatrix}, \qquad D_3 = \begin{vmatrix} \dfrac{\partial^2 F}{\partial u_1^2} & \dfrac{\partial^2 F}{\partial u_1 \partial u_2} & \dfrac{\partial^2 F}{\partial u_1 \partial u_3} \\ \dfrac{\partial^2 F}{\partial u_2 \partial u_1} & \dfrac{\partial^2 F}{\partial u_2^2} & \dfrac{\partial^2 F}{\partial u_2 \partial u_3} \\ \dfrac{\partial^2 F}{\partial u_3 \partial u_1} & \dfrac{\partial^2 F}{\partial u_3 \partial u_2} & \dfrac{\partial^2 F}{\partial u_3^2} \end{vmatrix}, \ldots
   $$

   y **menores principales** a todos los determinantes que se forman al
   conservar las mismas filas y columnas de $\mathbf{M}$, no solo las primeras.
   Si $\mathbf{M}$ cumple la condición en todo el dominio, $F$ es:

   | $F(u_i)$              | $\mathbf{M}$          | Valores propios de $\mathbf{M}$ | Criterio                                                            |
   | --------------------- | --------------------- | ------------------------------- | ------------------------------------------------------------------- |
   | Estrictamente convexa | Definida positiva     | $> 0$                           | $D_k > 0$ para todo $k$                                             |
   | Convexa               | Semidefinida positiva | $\geq 0$                        | todos los menores principales $\geq 0$                              |
   | Cóncava               | Semidefinida negativa | $\leq 0$                        | menores principales de orden impar $\leq 0$ y de orden par $\geq 0$ |
   | Estrictamente cóncava | Definida negativa     | $< 0$                           | $D_k < 0$ para $k$ impar y $D_k > 0$ para $k$ par                   |

   Para las filas semidefinidas no basta con los menores dominantes $D_k$: hay
   que revisar todos los menores principales, o los valores propios. Si la
   función no es convexa ni cóncava, se dice que es indefinida.

**Ejemplo.** Determinar si la función $F : \mathbb{R}^2 \to \mathbb{R}$, $F(u_1,
u_2) = u_1^4 + u_2^2$, es cóncava o convexa.

**Solución.** Hallamos la matriz hessiana:

$$
\mathbf{M} = \begin{pmatrix} \dfrac{\partial^2 F}{\partial u_1^2} & \dfrac{\partial^2 F}{\partial u_1 \partial u_2} \\ \dfrac{\partial^2 F}{\partial u_2 \partial u_1} & \dfrac{\partial^2 F}{\partial u_2^2} \end{pmatrix} = \begin{pmatrix} 12u_1^2 & 0 \\ 0 & 2 \end{pmatrix}
$$

Hallando los menores principales:

$$
12u_1^2 \geq 0, \qquad 2 > 0, \qquad \begin{vmatrix} 12u_1^2 & 0 \\ 0 & 2 \end{vmatrix} = 24u_1^2 \geq 0
$$

Todos los menores principales son no negativos, así que $\mathbf{M}$ es
semidefinida positiva y, según la tabla, $F(u_1, u_2)$ es convexa.

### Transformada de Legendre para una variable independiente

Dada una función $F(u)$, la transformada de Legendre proporciona una forma más
conveniente de almacenar la información en la función cuando se cumple:

1. La función es suave (tiene derivadas continuas).
2. La función $F(u)$ es (estrictamente) convexa.

{{< svg src="transformada-legendre.typ" alt="Gráfica de una función convexa F de u y su recta tangente en el punto C, de pendiente v; la tangente corta el eje vertical en A, a la altura menos G, y el tramo vertical de B a C mide F más G" caption="Interpretación geométrica de la transformada de Legendre." >}}

De la figura:

$$
\tan\sigma = v = \frac{F + G}{u} = \frac{dF(u)}{du}
$$

donde

$$
G(v) = uv - F(u)
$$

esta es la transformada de Legendre para una variable independiente. La función
$G(v)$ es la transformada de Legendre de $F(u)$.

**Ejemplo.** Sea $F(u) = au^2 + bu + c$, donde $a$, $b$ y $c$ son constantes;
encontrar su transformada de Legendre.

**Solución.** Sabemos que

$$
G(v) = uv - F(u) = uv - (au^2 + bu + c)
$$

entonces

$$
v = \frac{dF(u)}{du} = 2au + b \quad \rightarrow \quad u(v) = \frac{1}{2a}(v - b)
$$

quedando así

$$
\begin{aligned}
G(v) &= \frac{1}{2a}(v - b)v - \left[ a\left( \frac{1}{2a}(v - b) \right)^2 + b\left( \frac{1}{2a}(v - b) \right) + c \right] \\
G(v) &= \frac{1}{4a}(v - b)^2 - c
\end{aligned}
$$

### Transformada de Legendre para más de una variable independiente

Usando el desarrollo anterior para cada variable y luego generalizando:

$$
G(v_j) = \sum_{i=1}^n u_i v_i - F(u_j), \qquad j = 1, \ldots, n
$$

donde $G(v_j)$ es la transformada de Legendre para $n$ variables independientes
$u_j$, con

$$
v_j = \frac{\partial F(u_i)}{\partial u_j}
$$

**Ejemplo.** Encuentre la transformada de Legendre $G(v_1, v_2, v_3)$ de la
función $F(u_1, u_2, u_3) = u_1^2 + cu_3\sin u_2$, donde $c$ es una constante.

**Solución.** Tenemos $n = 3$ variables independientes:

$$
G(v_1, v_2, v_3) = u_1v_1 + u_2v_2 + u_3v_3 - (u_1^2 + cu_3\sin u_2)
$$

Luego

$$
\begin{aligned}
v_1 &= \frac{\partial F}{\partial u_1} = 2u_1 \quad \rightarrow \quad u_1 = \frac{v_1}{2} \\
v_2 &= \frac{\partial F}{\partial u_2} = cu_3\cos u_2 \quad \rightarrow \quad u_3 = \frac{v_2}{c}\sec u_2 \\
v_3 &= \frac{\partial F}{\partial u_3} = c\sin u_2 \quad \rightarrow \quad u_2 = \arcsin\frac{v_3}{c}
\end{aligned}
$$

Entonces

$$
u_3 = \frac{v_2}{c} \sec\arcsin\frac{v_3}{c} = \frac{v_2}{\sqrt{c^2 - v_3^2}}
$$

Calculando $G(v_1, v_2, v_3)$:

$$
G(v_1, v_2, v_3) = \frac{v_1^2}{4} + v_2 \arcsin\frac{v_3}{c}
$$

## Ecuaciones canónicas de Hamilton

Consideremos una función de dos variables $f(x, y)$:

$$
df = \frac{\partial f}{\partial x} dx + \frac{\partial f}{\partial y} dy = u\,dx + v\,dy, \qquad \begin{cases} u = \dfrac{\partial f}{\partial x} \\ v = \dfrac{\partial f}{\partial y} \end{cases}
$$

Queremos cambiar las variables $x$, $y$ por las variables $u$, $y$ de manera que
las cantidades se expresen en función de $du$ y $dy$. Sea $g = g(u, y)$ definida
por $g = f - ux$, entonces

$$
\begin{aligned}
dg &= df - u\,dx - x\,du = u\,dx + v\,dy - u\,dx - x\,du \\
dg &= v\,dy - x\,du
\end{aligned}
$$

con $x = -\dfrac{\partial g}{\partial u}$ y $v = \dfrac{\partial g}{\partial
y}$.

Aplicando esta teoría a la hamiltoniana, calculando $dH$:

$$
dH = \sum_{i=1}^n (d\dot{q}_i p_i + \dot{q}_i dp_i) - \left\{ \sum_{i=1}^n \left( \frac{\partial L}{\partial q_i} dq_i + \frac{\partial L}{\partial \dot{q}_i} d\dot{q}_i \right) + \frac{\partial L}{\partial t} dt \right\}
$$

donde los términos en $d\dot{q}_i$ se cancelan porque $\dfrac{\partial
L}{\partial \dot{q}_i} = p_i$. De las ecuaciones de Lagrange:

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{q}_i} - \frac{\partial L}{\partial q_i} = 0 \quad \rightarrow \quad \dot{p}_i = \frac{\partial L}{\partial q_i}
$$

por tanto

$$
dH = \sum_{i=1}^n (\dot{q}_i dp_i - \dot{p}_i dq_i) - \frac{\partial L}{\partial t} dt
$$

pero

$$
dH = \sum_{i=1}^n \left( \frac{\partial H}{\partial q_i} dq_i + \frac{\partial H}{\partial p_i} dp_i \right) + \frac{\partial H}{\partial t} dt
$$

Las ecuaciones de Hamilton o ecuaciones canónicas de Hamilton son

$$
\boxed{\dot{q}_i = \frac{\partial H}{\partial p_i}, \qquad \dot{p}_i = -\frac{\partial H}{\partial q_i}, \qquad i = 1, \ldots, n}
$$

también

$$
\frac{\partial H}{\partial t} = -\frac{\partial L}{\partial t}
$$

## Espacio de configuración y espacio de fase

### Espacio de configuración

El espacio de configuración no caracteriza el estado del sistema. Para
caracterizar la evolución de un sistema mecánico no es suficiente con
especificar la posición de las partículas, sino también su velocidad.

{{< svg src="espacio-configuracion.typ" alt="Varias trayectorias en el plano de coordenadas q_1 y q_2 que pasan por un mismo punto con velocidades distintas" caption="En el espacio de configuración las trayectorias se pueden cortar." >}}

### Espacio de fase

La formulación hamiltoniana, en lugar del espacio de configuración, introduce el
llamado **espacio de fase**. El espacio de fase es un espacio de dimensión $2n$
en el cual las trayectorias no se cortan, siempre que $H$ no dependa
explícitamente del tiempo. Un punto en el espacio de fase especifica
completamente el estado de un sistema mecánico.

{{< svg src="espacio-fase.typ" alt="Tres trayectorias abiertas en el plano de fase de coordenadas q y p que no se cortan entre sí; un punto marca un estado sobre una de ellas" caption="En el espacio de fase las trayectorias no se cortan (si H no depende de t)." >}}

Considerando que $L = T - V$, donde $V$ no depende de las velocidades y $T$ es
función puramente cuadrática de las velocidades:

$$
p_i = \frac{\partial L}{\partial \dot{q}_i} = \frac{\partial T}{\partial \dot{q}_i} \quad \rightarrow \quad H = \sum_i p_i \dot{q}_i - L = \sum_i \dot{q}_i \frac{\partial T}{\partial \dot{q}_i} - (T - V)
$$

Sabemos que por el teorema de Euler de las funciones homogéneas $\sum_i
\dot{q}_i \dfrac{\partial T}{\partial \dot{q}_i} = 2T$. Por tanto

$$
H = 2T - T + V = T + V = E
$$

la cual es la energía total del sistema.

**Ejemplo.** Partícula en un potencial central:

$$
L = \frac{m}{2} (\dot{r}^2 + r^2\dot{\theta}^2 + r^2\sin^2\theta \, \dot{\varphi}^2) - V(r)
$$

Sus momentos canónicos:

$$
\begin{aligned}
p_r &= \frac{\partial L}{\partial \dot{r}} = m\dot{r} \quad \rightarrow \quad \dot{r} = \frac{p_r}{m} \\
p_\theta &= \frac{\partial L}{\partial \dot{\theta}} = mr^2\dot{\theta} \quad \rightarrow \quad \dot{\theta} = \frac{p_\theta}{mr^2} \\
p_\varphi &= \frac{\partial L}{\partial \dot{\varphi}} = mr^2\sin^2\theta \, \dot{\varphi} \quad \rightarrow \quad \dot{\varphi} = \frac{p_\varphi}{mr^2\sin^2\theta}
\end{aligned}
$$

Como $H = \sum p_i \dot{q}_i - L$, entonces

$$
\begin{aligned}
H &= \dot{r}p_r + \dot{\theta}p_\theta + \dot{\varphi}p_\varphi - L \\
H &= \frac{p_r^2}{2m} + \frac{p_\theta^2}{2mr^2} + \frac{p_\varphi^2}{2mr^2\sin^2\theta} + V(r)
\end{aligned}
$$

Notar que $H = H(r, \theta, \varphi, p_r, p_\theta, p_\varphi)$. Las ecuaciones
de Hamilton son:

$$
\dot{q}_i = \frac{\partial H}{\partial p_i} \rightarrow \begin{cases} \dot{r} = \dfrac{\partial H}{\partial p_r} = \dfrac{p_r}{m} \\ \dot{\theta} = \dfrac{\partial H}{\partial p_\theta} = \dfrac{p_\theta}{mr^2} \\ \dot{\varphi} = \dfrac{\partial H}{\partial p_\varphi} = \dfrac{p_\varphi}{mr^2\sin^2\theta} \end{cases}
$$

$$
\dot{p}_i = -\frac{\partial H}{\partial q_i} \rightarrow \begin{cases} \dot{p}_r = -\dfrac{\partial H}{\partial r} = \dfrac{p_\theta^2}{mr^3} + \dfrac{p_\varphi^2}{mr^3\sin^2\theta} - \dfrac{dV}{dr} \\ \dot{p}_\theta = -\dfrac{\partial H}{\partial \theta} = \dfrac{p_\varphi^2 \cot\theta}{mr^2\sin^2\theta} \\ \dot{p}_\varphi = -\dfrac{\partial H}{\partial \varphi} = 0 \end{cases}
$$

**Teorema.** Si $H$ no depende explícitamente del tiempo, entonces $H$ es
constante de movimiento.

**Demostración.** Como $H = H(q, p, t)$:

$$
\frac{dH}{dt} = \sum_{i=1}^n \left( \frac{\partial H}{\partial q_i} \dot{q}_i + \frac{\partial H}{\partial p_i} \dot{p}_i \right) + \frac{\partial H}{\partial t}
$$

usando las ecuaciones de Hamilton:

$$
\frac{dH}{dt} = \sum_{i=1}^n \underbrace{\left( \frac{\partial H}{\partial q_i} \frac{\partial H}{\partial p_i} - \frac{\partial H}{\partial p_i} \frac{\partial H}{\partial q_i} \right)}_{0} + \frac{\partial H}{\partial t} = \frac{\partial H}{\partial t}
$$

Si $\dfrac{\partial H}{\partial t} = 0$, entonces $\dfrac{dH}{dt} = 0$ y $H =
\mathrm{cte}$.

Pueden suceder las siguientes condiciones:

1. $H = \mathrm{cte}$ pero $H \neq E$.
2. $H = E$ pero $H \neq \mathrm{cte}$.

**Ejemplo.** Considere una esferita de masa $m$ que puede deslizarse, sin
rozamiento, por un alambre que gira en un plano horizontal.

**Solución.** El lagrangiano

$$
L = T = \frac{m}{2} (\dot{r}^2 + r^2\dot{\theta}^2), \qquad \dot{\theta} = \omega
$$

La hamiltoniana: $p_r = \dfrac{\partial L}{\partial \dot{r}} = m\dot{r}$,
entonces

$$
H = \dot{r}p_r - L = \frac{p_r}{m} p_r - \frac{m}{2} \left( \frac{p_r^2}{m^2} + \omega^2 r^2 \right) = \frac{p_r^2}{2m} - \frac{m\omega^2}{2} r^2
$$

así:

- $\dfrac{\partial H}{\partial t} = 0 \quad \rightarrow \quad H = \mathrm{cte}$.
- $H \neq E = T$.

**Ejemplo.** Para la segunda condición, sea un oscilador cuya constante elástica
varía con el tiempo, $L = \dfrac{m}{2}\dot{x}^2 - \dfrac{1}{2}k(t)x^2$. Entonces
$p = m\dot{x}$ y

$$
H = \frac{p^2}{2m} + \frac{1}{2}k(t)x^2 = T + V = E
$$

pero $\dfrac{dH}{dt} = \dfrac{\partial H}{\partial t} =
\dfrac{1}{2}\dot{k}(t)x^2 \neq 0$, así que $H$ es la energía total y no es
constante.

## Problemas

1. Dada la lagrangiana $L = \dfrac{m\dot{q}^2}{2} - \dfrac{1}{2}kq^2 +
   \lambda\dot{q}q$:

   (a) Halle la hamiltoniana. (b) Halle las ecuaciones de Hamilton.

2. Una partícula de masa $m$ se mueve bajo la influencia de la gravedad a lo
   largo de una espiral (hélice) de radio $r$ y paso constante, descrita en
   coordenadas cilíndricas por $\rho = r$ y $z = k\varphi$, con el eje $z$
   vertical y $r$ y $k$ constantes. Halle las ecuaciones de movimiento de
   Hamilton.

3. Una partícula de masa $m$ se mueve en una dimensión bajo la influencia de la
   fuerza $F(x, t) = \dfrac{k}{x^2} e^{-t/\tau}$, donde $k$ y $\tau$ son
   constantes.

   (a) Encuentre la función de Hamilton o hamiltoniana. (b) Halle las ecuaciones
   de Hamilton. (c) ¿Es la hamiltoniana igual a la energía total?

4. Obtenga el hamiltoniano y las ecuaciones de movimiento de una partícula de
   masa $m$ que desliza sin rozamiento por el interior de un casquete de radio
   $R$ de forma esférica. ¿Qué constantes de movimiento posee el sistema?

5. Una cuenta (una pequeña esfera con un orificio central) de masa $m$ puede
   moverse libremente a lo largo de un aro de radio $R$ y masa despreciable. El
   aro, a su vez, gira con frecuencia angular $\omega$ constante alrededor de un
   eje vertical $z$ que pasa por un diámetro del aro. Sea $\theta$ el ángulo que
   el vector posición de la cuenta, medido desde el centro del aro, hace con la
   vertical descendente. La aceleración de la gravedad se denota por $\vec{g}$.

   (a) Calcule la lagrangiana $L(\theta, \dot{\theta})$ de la partícula. (b)
   Demuestre que la hamiltoniana puede ser escrita en la forma

   $$
   H(\theta, p) = \frac{p^2}{2mR^2} - \frac{mR^2\omega^2\sin^2\theta}{2} - mgR\cos\theta
   $$

   (c) Partiendo de las ecuaciones de Hamilton, obtenga las ecuaciones de
   movimiento del sistema. (d) Si $p$ es constante, demuestre que $\theta =
   \arccos\left( g/R\omega^2 \right)$. (e) ¿Es posible afirmar que la
   hamiltoniana del ítem (b) corresponde a la energía total del sistema?
   Justifique su respuesta.

6. (a) Encuentre la transformación canónica generada por $F(q, Q) = \lambda q^2
   \cot Q$, donde $\lambda$ es una constante. (b) Si en la representación $(Q,
   P)$ la hamiltoniana es

   $$
   K(Q, P) = \left( \frac{2\lambda}{\mu} \cos^2 Q + \frac{\mu\Omega^2}{2\lambda} \sin^2 Q \right) P
   $$

   donde $\mu$ y $\Omega$ son constantes, encuentre la hamiltoniana $H(q, p)$ en
   la representación $(q, p)$. (c) Encuentre el valor de $\lambda$ tal que $K(Q,
   P)$ sea independiente de $Q$ y describa el movimiento en las representaciones
   $(Q, P)$ y $(q, p)$.

7. Considere un movimiento unidimensional de una partícula con coordenada
   generalizada $q$, cuya lagrangiana es dada por $L(q, \dot{q}) =
   \dfrac{1}{2}\left( \dfrac{\dot{q}^2}{q^4} - \dfrac{1}{q^2} \right)$.

   (a) Obtenga la hamiltoniana del sistema $H(q, p)$ en términos de la
   coordenada $q$ y $p$. (b) Utilizando la función generadora de primer tipo
   $F(q, Q) = -Q/q$, obtenga la transformación $Q = pq^2$ y $P = 1/q$, donde $Q$
   y $P$ representan respectivamente la coordenada y el momento transformados.
   Verifique que esa transformación es canónica. (c) Calcule la hamiltoniana
   transformada $K = K(Q, P)$ y resuelva las ecuaciones de Hamilton de
   movimiento para la coordenada $Q = Q(t)$ y el momento $P = P(t)$; considere
   las condiciones iniciales $Q(0) = 1$ y $P(0) = 0$. (d) De los resultados
   anteriores calcule la expresión para $q = q(t)$ y $p = p(t)$. Verifique
   explícitamente que esta solución satisface la ecuación de Hamilton para $H(q,
   p)$.

8. Considere una partícula descrita por la hamiltoniana $H = \dfrac{p^2}{2m} -
   kxe^{-\lambda t}$, donde $m$ es la masa y $k$ y $\lambda$ son constantes
   positivas.

   (a) Resuelva la ecuación de Hamilton-Jacobi $\dfrac{\partial S}{\partial t} +
   H\left( x, p = \dfrac{\partial S}{\partial x}, t \right) = 0$. (b) Obtenga la
   posición $x(t)$ y el momento lineal $p(t)$ de la partícula para las
   condiciones iniciales $x(0) = 0 = p(0)$. (c) Calcule la aceleración $a(t)$ y
   describa el movimiento de la partícula para $t > 0$ y $t \gg 1/\lambda$.

9. Un proyectil (partícula puntual de masa $m$) es disparado en el tiempo $t =
   0$ desde el origen de coordenadas con una velocidad inicial $v_0$ y un ángulo
   $\alpha$ con la horizontal, en presencia de un campo de fuerzas gravitatorio.
   Considere el movimiento en dos dimensiones (plano $xy$) y use el formalismo
   de Hamilton-Jacobi. La aceleración de la gravedad, de magnitud $g$, está en
   la dirección $y$, y en la dirección $x$ actúa una aceleración $a_x = g/2$.
   Halle:

   (a) Las ecuaciones de movimiento para cada coordenada: $y(t)$ y $x(t)$. (b)
   La ecuación de la trayectoria $y(x)$.

   Use las condiciones iniciales para obtener el valor de las constantes
   obtenidas por el método.
