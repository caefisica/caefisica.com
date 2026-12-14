---
title: "Principios fundamentales"
description:
  "La mecánica de una partícula y de un sistema de partículas, las ligaduras,
  las coordenadas generalizadas y las ecuaciones de Lagrange."
lead:
  "La mecánica de una partícula y de un sistema de partículas, las ligaduras,
  las coordenadas generalizadas y las ecuaciones de Lagrange."
date: 2026-12-14T00:00:00-05:00
draft: false
weight: 10
contributors: ["richard-avalos"]
types: ["física"]
---

## Mecánica de una partícula

Newton definió la cantidad de movimiento $\vec{p} = m\vec{v}$ y su interacción
(variación de $\vec{p}$) como

$$
\vec{F} = \frac{d\vec{p}}{dt} = \dot{\vec{p}}
$$

Como $m$ y $t$ son invariantes entonces

$$
\vec{F}_{ext} = \frac{d(m\vec{v})}{dt} = m\frac{d\vec{v}}{dt} = m\vec{a}
$$

### Conservación de la cantidad de movimiento

Si consideramos $\dfrac{d\vec{p}}{dt} = 0$, entonces $\vec{p} = \mathrm{cte}$.
Llegamos a que

$$
\vec{F}_{ext} = 0 \quad \Rightarrow \quad \frac{d\vec{p}}{dt} = 0, \quad \vec{p} = \mathrm{cte}
$$

### Conservación del momento angular

Sea el momento angular o momento cinético definido como

$$
\vec{L} = \vec{r} \times \vec{p}
$$

Y el torque (pseudo vector) $\vec{N} = \vec{r} \times \vec{F}$, tendremos que

$$
\begin{aligned}
\vec{N} &= \vec{r} \times \frac{d\vec{p}}{dt} = \vec{r} \times \frac{d(m\vec{v})}{dt} = m\vec{r} \times \frac{d\vec{v}}{dt} \\
\vec{N} &= \vec{r} \times \frac{d(m\vec{v})}{dt} + \vec{0} = \vec{r} \times \frac{d(m\vec{v})}{dt} + \vec{v} \times m\vec{v} \\
\vec{N} &= \frac{d(\vec{r} \times m\vec{v})}{dt} = \frac{d(\vec{r} \times \vec{p})}{dt} = \frac{d\vec{L}}{dt} \\
\vec{N}_{ext} &= \frac{d\vec{L}}{dt}
\end{aligned}
$$

Si $\vec{N}_{ext} = 0$ entonces $\dfrac{d\vec{L}}{dt} = 0$ y $\vec{L} =
\mathrm{cte}$.

### Trabajo

Denotamos el trabajo como

$$
\begin{aligned}
W_{12} &= \int \vec{F} \cdot d\vec{s} = \int \frac{d\vec{p}}{dt} \cdot \vec{v} \, dt \\
W_{12} &= \int_1^2 \frac{d(m\vec{v})}{dt} \cdot \vec{v} \, dt = \frac{m}{2} \int_1^2 \frac{d(v^2)}{dt} \, dt \\
W_{12} &= \left. \frac{1}{2}mv^2 \right|_1^2 = T_2 - T_1
\end{aligned}
$$

donde la expresión $W_{12} = T_2 - T_1$ se conoce como el **teorema del trabajo
y la energía**.

Para las fuerzas conservativas

$$
\vec{F} = -\nabla V(\vec{r}), \qquad \nabla \times \vec{F} = 0
$$

los potenciales conservativos $V(\vec{r})$ solo dependen de $\vec{r}$, entonces

$$
\begin{aligned}
W_{12} &= \int_1^2 \vec{F} \cdot d\vec{s} = -\int_1^2 \nabla V(\vec{r}) \cdot d\vec{s}, \qquad d\vec{s} = (dx, dy, dz) \\
W_{12} &= -\int_1^2 \left( \frac{\partial}{\partial x}, \frac{\partial}{\partial y}, \frac{\partial}{\partial z} \right) V(\vec{r}) \cdot (dx, dy, dz) \\
W_{12} &= -\int_1^2 dV(\vec{r}) = V_1(\vec{r}) - V_2(\vec{r})
\end{aligned}
$$

De modo que llegamos a

$$
W_{12} = T_2 - T_1 = V_1 - V_2 \quad \rightarrow \quad T_1 + V_1 = T_2 + V_2
$$

la cual se conoce como la **conservación de la energía**.

Si $\vec{F} = -\nabla V(\vec{r}, t)$, donde el potencial es no conservativo, es
decir disipa energía, entonces

$$
W_{12} = -\int_1^2 \frac{\partial V}{\partial s} \, ds \neq V_1 - V_2
$$

## Mecánica de un sistema de partículas

Actúan fuerzas externas denotadas por $\vec{F}^{(e)}$ y fuerzas internas
denotadas por $\vec{F}_{ij}$. De modo que la fuerza total que actúa sobre $i$:

$$
\sum_j \vec{F}_{ij} + F_i^{(e)} = \vec{F}_{tot} = \frac{d(m_i \vec{v}_i)}{dt} = \dot{\vec{p}}_i
$$

La fuerza total de todo el sistema será

$$
\sum_i \left( \sum_j \vec{F}_{ij} + F_i^{(e)} \right) = \underbrace{\sum_i \sum_{i \neq j} F_{ij}}_{0} + \sum_i \vec{F}_i^{(e)} = \sum_i \vec{F}_i^{(e)} = \frac{d^2}{dt^2} \left( \sum_i m_i \vec{r}_i \right)
$$

Notar que $\sum_i \vec{F}_i^{(e)} = \vec{F}^{(e)}$ es la fuerza total.

Pero tenemos que

$$
\vec{R} = \frac{\sum_i m_i \vec{r}_i}{M} \quad \Rightarrow \quad \sum_i m_i \vec{r}_i = \vec{R} M
$$

Entonces

$$
\sum_i \vec{F}_i^{(e)} = \frac{d^2}{dt^2} (\vec{R} M) = M \frac{d^2 \vec{R}}{dt^2}
$$

Por otro lado la cantidad de movimiento del sistema

$$
\vec{p}_T = \sum_i m_i \frac{d\vec{r}_i}{dt} = \frac{d}{dt} \left( \sum_i m_i \vec{r}_i \right) = \frac{d}{dt} (\vec{R} M) = M \frac{d\vec{R}}{dt}
$$

por lo que

$$
M \frac{d^2 \vec{R}}{dt^2} = \dot{\vec{p}} \quad \Rightarrow \quad \vec{F}^{(e)} = \dot{\vec{p}}
$$

Si $\vec{F}^{(e)} = 0$ entonces $\vec{p} = \mathrm{cte}$ y esto se conoce como
la **conservación de la cantidad de movimiento de un sistema de partículas**.

Por otra parte, sobre $i$ tenemos $\vec{r}_i \times \left( \sum_j \vec{F}_{ij} +
\vec{F}_i^{(e)} \right) = \dot{\vec{L}}_i$, y sobre todo el sistema

$$
\begin{aligned}
\sum_i \vec{r}_i \times \left( \sum_j \vec{F}_{ij} + \vec{F}_i^{(e)} \right) &= \sum_i \vec{r}_i \times \dot{\vec{p}}_i \\
\underbrace{\sum_i \sum_{i \neq j} \vec{r}_i \times \vec{F}_{ij}}_{0} + \underbrace{\sum_i \vec{r}_i \times \vec{F}_i^{(e)}}_{\vec{N}^{(e)}} &= \sum_i \frac{d}{dt} \underbrace{(\vec{r}_i \times \vec{p}_i)}_{\vec{L}_i}
\end{aligned}
$$

obtenemos que

$$
\vec{N}^{(e)} = \sum_i \frac{d\vec{L}_i}{dt} = \frac{d}{dt} \sum_i \vec{L}_i = \frac{d\vec{L}}{dt}
$$

si $\vec{N}^{(e)} = 0$ entonces $\vec{L} = \mathrm{cte}$, lo cual se conoce como
la **conservación del momento angular de un sistema de partículas**.

## Ligaduras

Son restricciones sobre las coordenadas de un sistema. Se expresan mediante
ecuaciones de ligadura, por ejemplo:

$$
z = 0, \qquad \tan\theta = \frac{b - y}{x} \quad \Rightarrow \quad y = b - x\tan\theta
$$

### Ligadura unilateral

Se expresan mediante una desigualdad. Ejemplo: un gas confinado en un
recipiente. Sea $f$ una función que expresa una variable, entonces la ligadura
será

$$
f(\vec{r}_1, \vec{r}_2, \ldots, \vec{r}_n, t) \geq 0, \qquad R - \|\vec{r}_i\| \geq 0
$$

### Ligadura bilateral

Se expresan mediante igualdades:

$$
f(\vec{r}_i, \dot{\vec{r}}_i, t) = 0, \quad \forall i
$$

### Ligaduras reónomas

Dependen explícitamente del tiempo; se denominan ligaduras dinámicas o
cinémáticas. Ejemplos:

- **Gas confinado en un recipiente elástico:** $R(t) \geq \|\vec{r}_i\|$.

- **Sistema dinámico:**

  $$
  z = 0, \qquad y = b - x\tan\theta, \qquad y = b - x\tan(\omega t)
  $$

### Ligadura esclerónoma

No dependen explícitamente del tiempo. También se denominan fijas o
estacionarias.

### Ligadura holónoma

Son ligaduras bilaterales que no dependen de las velocidades y dependen
exclusivamente de las coordenadas (esclerónomas) o del tiempo (reónomas):

$$
f_l^h(\vec{r}_i, t) = 0 \qquad \begin{cases} i = 1, 2, \ldots, N \\ l = 1, 2, \ldots, K \end{cases}
$$

también se les denomina ligaduras geométricas.

En un sistema holónomo todas las ligaduras deben ser holónomas. El número de
grados de libertad viene dado por

$$
S = 3N - K \qquad \begin{cases} N = \text{número de coordenadas} \\ K = \text{número de ecuaciones de ligadura} \end{cases}
$$

### Grados de libertad configuracionales

Es el número de coordenadas independientes que junto con las ecuaciones de
ligadura permiten especificar la configuración del sistema. Ejemplos:

- **Partícula moviéndose en un plano.** Ecuación del plano $f^h = s(x,y,z) =
  s(\vec{r}_1) = 0$. Entonces los grados de libertad son $S = 3(1) - 1 = 2$.

- **Dos planos intersectados.**

  $$
  f_1^h = s_1(x,y,z) = s_1(\vec{r}_1) = 0, \qquad f_2^h = s_2(x,y,z) = s_2(\vec{r}_1) = 0
  $$

  donde $\vec{r}$ describe los puntos comunes ($N = 1$) y tenemos $K = 2$
  ecuaciones de ligadura: $S = 3(1) - 2 = 1$.

### Ligaduras holónomas y no holónomas

$$
f(\vec{r}, t) \rightarrow \text{Holónoma}, \qquad f(\vec{r}, \vec{v}, t) \rightarrow \text{No holónoma}
$$

**Ejemplo.** Considerando un cilindro que rueda sin deslizar, $x$ y $\varphi$
son independientes:

$$
\dot{x} = \dot{\varphi} R \quad \rightarrow \quad \dot{x} - \dot{\varphi} R = 0
$$

Nos preguntamos si la ecuación de ligadura $\dot{x} - \dot{\varphi} R = 0$ tiene
la forma de una ligadura no holónoma $f(\vec{r}, \dot{\vec{r}}, t) = 0$. Podemos
escribir

$$
\frac{dx}{dt} - \frac{d\varphi}{dt} R = 0 \quad \Rightarrow \quad dx = R \, d\varphi
$$

Integrando:

$$
x = \varphi R + c
$$

la cual es una ecuación de ligadura holónoma.

#### Integrabilidad de constricciones

El matemático alemán Johann Friedrich Pfaff postuló una metodología de
integrabilidad de ecuaciones de ligadura o constricciones.

Toda restricción puede escribirse como

$$
\sum_{j=1}^n C_{ij} \, dq_j + C_i \, dt = 0
$$

conocida como forma diferencial o Pfaffiana.

Para saber si esta ligadura es holónoma o no holónoma, es necesario estudiar su
integrabilidad. La integrabilidad la tenemos si consideramos la existencia de
una función $\Phi$ que satisfaga:

$$
\sum_{j=1}^n \underbrace{\frac{\partial \Phi}{\partial q_j}}_{C_{ij}} dq_j + \underbrace{\frac{\partial \Phi}{\partial t}}_{C_i} dt = 0
$$

Notar:

$$
\frac{\partial \Phi}{\partial q_j} = C_{ij} \quad \Rightarrow \quad \frac{\partial}{\partial q_k} \frac{\partial \Phi}{\partial q_j} = \frac{\partial C_{ij}}{\partial q_k} \quad \Rightarrow \quad \frac{\partial^2 \Phi}{\partial q_k \partial q_j} = \frac{\partial C_{ij}}{\partial q_k}
$$

En general, se debe cumplir

$$
\frac{\partial^2 \Phi}{\partial q_j \partial q_k} = \frac{\partial C_{ij}}{\partial q_k} = \frac{\partial C_{ik}}{\partial q_j}, \qquad \frac{\partial^2 \Phi}{\partial t \partial q_j} = \frac{\partial C_i}{\partial q_j} = \frac{\partial C_{ij}}{\partial t}
$$

donde

$$
\begin{cases} \dfrac{\partial C_{ij}}{\partial q_k} = \dfrac{\partial C_{ik}}{\partial q_j} \\ \dfrac{\partial C_i}{\partial q_j} = \dfrac{\partial C_{ij}}{\partial t} \end{cases} \text{condiciones de integrabilidad}
$$

**Problema.** Sea la ecuación de ligadura

$$
x_1 x_2^2 \dot{x}_1 + x_1^2 x_2 \dot{x}_2 + \sin t = 0
$$

**Solución.** Se puede escribir como

$$
x_1 x_2^2 \frac{dx_1}{dt} + x_1^2 x_2 \frac{dx_2}{dt} + \sin t = 0
$$

Multiplicando por $dt$:

$$
x_1 x_2^2 \, dx_1 + x_1^2 x_2 \, dx_2 + \sin t \, dt = 0
$$

Como tenemos una ecuación de ligadura, $i = 1$:

$$
C_{11} dq_1 + C_{12} dq_2 + C_1 dt = 0
$$

de donde $C_{11} = x_1 x_2^2$, $C_{12} = x_1^2 x_2$, $C_1 = \sin t$, $q_1 = x_1$
y $q_2 = x_2$. Aplicando las condiciones de integrabilidad:

$$
\begin{aligned}
\frac{\partial C_{11}}{\partial q_2} &= 2x_1 x_2 = \frac{\partial C_{12}}{\partial q_1} \\
\frac{\partial C_1}{\partial q_1} &= 0 = \frac{\partial C_{11}}{\partial t} \\
\frac{\partial C_1}{\partial q_2} &= 0 = \frac{\partial C_{12}}{\partial t}
\end{aligned}
$$

Entonces la ecuación de ligadura es holónoma.

## Coordenadas generalizadas

Se denominan coordenadas generalizadas a un conjunto cualquiera de parámetros
$\{q_i, \; i = 1, 2, \ldots, N\}$ que sirven para determinar de manera unívoca
la configuración de un sistema. El número de coordenadas generalizadas es el
número de grados de libertad del sistema.

Sea $\vec{r}_v = x_v \hat{i} + y_v \hat{j} + z_v \hat{k}$ la posición de la
$v$-ésima partícula, las coordenadas de posición están dadas por

$$
x_v = x_v(q_1, q_2, \ldots, q_n, t) = x_v(q_i, t), \qquad y_v = y_v(q_i, t), \qquad z_v = z_v(q_i, t)
$$

En general:

$$
\vec{r}_v = \vec{r}_v(q_1, q_2, \ldots, q_n, t) \Rightarrow \vec{r}_i = \vec{r}_i(q_j, t)
$$

con $i = 1, 2, \ldots, N$ y $j = 1, 2, \ldots, n$. También se puede expresar
como $q_j = q_j(\vec{r}_i, t)$.

### Espacio de configuraciones

Es un espacio abstracto constituido por cualquier conjunto de $n$ coordenadas
generalizadas $q_i$. Algunas magnitudes físicas en coordenadas generalizadas:

- **Desplazamiento**

  $$
  d\vec{r}_i = \sum_{j=1}^n \frac{\partial \vec{r}_i}{\partial q_j} dq_j + \frac{\partial \vec{r}_i}{\partial t} dt
  $$

- **Velocidad**

  $$
  \dot{\vec{r}}_i = \frac{d\vec{r}_i}{dt} = \sum_{j=1}^n \frac{\partial \vec{r}_i}{\partial q_j} \frac{dq_j}{dt} + \frac{\partial \vec{r}_i}{\partial t} = \sum_{j=1}^n \frac{\partial \vec{r}_i}{\partial q_j} \dot{q}_j + \frac{\partial \vec{r}_i}{\partial t}
  $$

- **Aceleración**

  $$
  \begin{aligned}
  \ddot{\vec{r}}_i &= \frac{d}{dt} \dot{\vec{r}}_i = \frac{d}{dt} \left[ \sum_{j=1}^n \frac{\partial \vec{r}_i}{\partial q_j} \dot{q}_j + \frac{\partial \vec{r}_i}{\partial t} \right] \\
  &= \sum_{j=1}^n \frac{d}{dt} \left( \frac{\partial \vec{r}_i}{\partial q_j} \right) \dot{q}_j + \sum_{j=1}^n \frac{\partial \vec{r}_i}{\partial q_j} \ddot{q}_j + \frac{d}{dt} \frac{\partial \vec{r}_i}{\partial t}
  \end{aligned}
  $$

  donde

  $$
  \frac{d}{dt} \frac{\partial \vec{r}_i}{\partial q_j} = \sum_{k=1}^n \frac{\partial^2 \vec{r}_i}{\partial q_k \partial q_j} \dot{q}_k + \frac{\partial^2 \vec{r}_i}{\partial t \partial q_j}
  $$

  Reemplazando:

  $$
  \ddot{\vec{r}}_i = \sum_{j,k=1}^n \frac{\partial^2 \vec{r}_i}{\partial q_k \partial q_j} \dot{q}_k \dot{q}_j + \sum_{j=1}^n \left( \frac{\partial \vec{r}_i}{\partial q_j} \ddot{q}_j + \frac{\partial^2 \vec{r}_i}{\partial q_j \partial t} \dot{q}_j \right) + \frac{\partial^2 \vec{r}_i}{\partial t^2}
  $$

## Restricciones

- **Sistemas holónomos:** $f(\vec{r}_i, t) = 0 \leftrightarrow f(q_i, t) = 0$.
- **Sistemas no holónomos:** $f(\vec{r}_i, \vec{v}_i, t) = 0 \leftrightarrow
  f(q_i, \dot{q}_i, t) = 0$.

## Fuerza generalizada

Partiendo de la definición de trabajo $dW = \vec{F} \cdot d\vec{r}$, en forma
general:

$$
\begin{aligned}
dW &= \sum_{i=1}^N \vec{F}_i \cdot d\vec{r}_i \\
&= \sum_{i=1}^N \vec{F}_i \cdot \left( \sum_{j=1}^n \frac{\partial \vec{r}_i}{\partial q_j} dq_j + \frac{\partial \vec{r}_i}{\partial t} dt \right) \\
&= \sum_{j=1}^n \underbrace{\left( \sum_{i=1}^N \vec{F}_i \cdot \frac{\partial \vec{r}_i}{\partial q_j} \right)}_{Q_j} dq_j + \sum_{i=1}^N \vec{F}_i \cdot \frac{\partial \vec{r}_i}{\partial t} dt
\end{aligned}
$$

entonces

$$
dW = \sum_{j=1}^n Q_j \, dq_j + \sum_{i=1}^N \vec{F}_i \cdot \frac{\partial \vec{r}_i}{\partial t} dt
$$

donde

$$
Q_j = \sum_{i=1}^N \vec{F}_i \cdot \frac{\partial \vec{r}_i}{\partial q_j}, \qquad j = 1, 2, \ldots, n
$$

se le denomina **fuerza generalizada**. Notar que $Q_j$ no tiene necesariamente
dimensiones de fuerza:

- Si $q_j$ es una longitud, entonces $Q_j$ es una **fuerza**.
- Si $q_j$ es un ángulo, entonces $Q_j$ es un **torque**.
- Si $q_j$ es una superficie, entonces $Q_j$ es una **tensión**.
- Si $q_j$ es un volumen, entonces $Q_j$ es una **presión**.

Sin embargo, $Q_j \, dq_j$ siempre tendrá dimensiones de trabajo.

## Desplazamientos virtuales

Mecánica independiente del tiempo:

- $\delta \vec{r}$: siempre es tangente a la superficie.
- $d\vec{r}$: no siempre es tangente a la superficie.

El trabajo virtual de fuerzas de vínculo es nulo.

### Principio del trabajo virtual

**Caso 1 (estático):** $\sum_i \vec{F}_i = 0$. Sea $\vec{F}_i =
\vec{F}_i^{(a)} + \vec{f}_i$, donde $\vec{F}_i^{(a)}$ es la fuerza externa
aplicada y $\vec{f}_i$ es la fuerza de vínculo.

Para un vínculo ideal el trabajo de las fuerzas de vínculo es nulo. Sean $\delta
\vec{r}_1, \delta \vec{r}_2, \ldots, \delta \vec{r}_n$ los desplazamientos
virtuales. El trabajo de la fuerza de vínculo es nulo:

$$
\sum_{i=1}^N \vec{f}_i \cdot \delta \vec{r}_i = 0
$$

Por tanto, para un sistema en equilibrio:

$$
\sum_i \vec{F}_i = 0 \quad \Rightarrow \quad \sum_i \vec{F}_i \cdot \delta \vec{r}_i = 0
$$

Pero:

$$
\begin{aligned}
\sum_i (\vec{F}_i^{(a)} + \vec{f}_i) \cdot \delta \vec{r}_i &= 0 \\
\sum_i \vec{F}_i^{(a)} \cdot \delta \vec{r}_i + \sum_i \underbrace{\vec{f}_i \cdot \delta \vec{r}_i}_{0} &= 0 \\
\sum_i \vec{F}_i^{(a)} \cdot \delta \vec{r}_i &= 0
\end{aligned}
$$

**Caso 2 (dinámico):** $\dot{\vec{p}}_i = \vec{F}_i$. Como $\vec{F}_i =
\vec{F}_i^{(a)} + \vec{f}_i$:

$$
\dot{\vec{p}}_i - \vec{F}_i^{(a)} = \vec{f}_i
$$

Multiplicando por $\delta \vec{r}_i$:

$$
\sum_i (\dot{\vec{p}}_i - \vec{F}_i^{(a)}) \cdot \delta \vec{r}_i = \sum_i \underbrace{\vec{f}_i \cdot \delta \vec{r}_i}_{0} = 0
$$

El cual se conoce como el **principio de D'Alembert**.

**Nota.** Si $\theta = \mathrm{cte}$:

$$
d\vec{r} = \frac{\partial \vec{r}}{\partial r} dr + \frac{\partial \vec{r}}{\partial \theta} d\theta, \qquad \delta \vec{r} = \frac{\partial \vec{r}}{\partial r} \delta r + \frac{\partial \vec{r}}{\partial \theta} \delta\theta \qquad \text{(coinciden)}
$$

Si $\theta = f(t)$, entonces $d\theta = f'(t) dt = \omega(t) dt$ pero
$\delta\theta = 0$:

$$
d\vec{r} = \frac{\partial \vec{r}}{\partial r} dr + \frac{\partial \vec{r}}{\partial \theta} \omega(t) dt, \qquad \delta \vec{r} = \frac{\partial \vec{r}}{\partial r} dr \qquad \text{(no coinciden)}
$$

En general:

$$
d\vec{r}_i = \sum_{j=1}^n \frac{\partial \vec{r}_i}{\partial q_j} dq_j + \frac{\partial \vec{r}_i}{\partial t} dt, \qquad \delta \vec{r}_i = \sum_{j=1}^n \frac{\partial \vec{r}_i}{\partial q_j} \delta q_j
$$

**Problema. Máquina de Atwood.** Sean $\vec{r}_1 = x_1 \hat{x}$ y $\vec{r}_2 =
x_2 \hat{x}$. Se tiene el vínculo

$$
x_1 + x_2 = l \quad \Rightarrow \quad \ddot{x}_1 + \ddot{x}_2 = 0
$$

entonces $\vec{F}_1^{(a)} = m_1 g \hat{x}$ y $\vec{F}_2^{(a)} = m_2 g \hat{x}$.
Notar que:

$$
\delta x_1 + \delta x_2 = \delta l = 0 \quad \Rightarrow \quad \delta x_1 = -\delta x_2
$$

Por lo tanto:

$$
\sum_{i=1}^2 (\dot{\vec{p}}_i - \vec{F}_i^{(a)}) \cdot \delta \vec{r}_i = 0
$$

Desarrollando:

$$
(m_1 \ddot{x}_1 - m_1 g)\delta x_1 + (m_2 \ddot{x}_2 - m_2 g)\delta x_2 = 0
$$

Tenemos $\ddot{x}_2 = -\ddot{x}_1$ y $\delta x_2 = -\delta x_1$:

$$
(m_1 \ddot{x}_1 - m_1 g + m_2 \ddot{x}_1 + m_2 g) \underbrace{\delta x_1}_{\neq 0} = 0
$$

$$
(m_1 + m_2)\ddot{x}_1 = (m_1 - m_2)g \quad \Rightarrow \quad \boxed{\ddot{x}_1 = \frac{m_1 - m_2}{m_1 + m_2} g}
$$

## Ecuaciones de Lagrange

$$
d\vec{r}_i = \sum_{j=1}^n \frac{\partial \vec{r}_i}{\partial q_j} dq_j + \frac{\partial \vec{r}_i}{\partial t} dt, \qquad \dot{\vec{r}}_i = \sum_{j=1}^n \frac{\partial \vec{r}_i}{\partial q_j} \dot{q}_j + \frac{\partial \vec{r}_i}{\partial t}
$$

$$
\ddot{\vec{r}}_i = \sum_{j,k=1}^n \frac{\partial^2 \vec{r}_i}{\partial q_k \partial q_j} \dot{q}_k \dot{q}_j + \sum_{j=1}^n \left( \frac{\partial \vec{r}_i}{\partial q_j} \ddot{q}_j + \frac{\partial^2 \vec{r}_i}{\partial q_j \partial t} \dot{q}_j \right) + \frac{\partial^2 \vec{r}_i}{\partial t^2}, \qquad Q_j = \sum_{i=1}^n \vec{F}_i \cdot \frac{\partial \vec{r}_i}{\partial q_j}
$$

De la velocidad se obtiene la identidad importante:

$$
\boxed{\frac{\partial \dot{\vec{r}}_i}{\partial \dot{q}_k} = \frac{\partial \vec{r}_i}{\partial q_k}}
$$

Partiendo del principio de D'Alembert:

$$
\sum_{i=1}^n (m_i \dot{\vec{v}}_i - \vec{F}_i^{(a)}) \cdot \delta \vec{r}_i = 0 \quad \Rightarrow \quad \sum_i m_i \dot{\vec{v}}_i \cdot \delta \vec{r}_i = \sum_i \vec{F}_i^{(a)} \cdot \delta \vec{r}_i
$$

Pero $\delta \vec{r}_i = \sum_k \dfrac{\partial \vec{r}_i}{\partial q_k} \delta
q_k$. Analizando $\sum_i m_i \dot{\vec{v}}_i \cdot \delta \vec{r}_i$:

$$
\sum_i \sum_k m_i \dot{\vec{v}}_i \cdot \frac{\partial \vec{r}_i}{\partial q_k} \delta q_k = \sum_i \sum_k \vec{F}_i^{(a)} \cdot \frac{\partial \vec{r}_i}{\partial q_k} \delta q_k = \sum_k Q_k \delta q_k
$$

Por tanto:

$$
\sum_i \sum_k m_i \dot{\vec{v}}_i \cdot \frac{\partial \vec{r}_i}{\partial q_k} \delta q_k = \sum_k Q_k \delta q_k \tag{α}
$$

Analizando el término de la izquierda:

$$
m_i \dot{\vec{v}}_i \cdot \frac{\partial \vec{r}_i}{\partial q_k} = \frac{d}{dt} \left( m_i \vec{v}_i \cdot \frac{\partial \vec{r}_i}{\partial q_k} \right) - m_i \vec{v}_i \cdot \underbrace{\frac{d}{dt} \left( \frac{\partial \vec{r}_i}{\partial q_k} \right)}_{\partial \vec{v}_i / \partial q_k}
$$

Recordemos que $\dfrac{\partial \vec{r}_i}{\partial q_k} = \dfrac{\partial
\dot{\vec{r}}_i}{\partial \dot{q}_k}$, y que

$$
\frac{d}{dt} \frac{\partial \vec{r}_i}{\partial q_k} = \sum_l \frac{\partial}{\partial q_l} \frac{\partial \vec{r}_i}{\partial q_k} \dot{q}_l + \frac{\partial}{\partial t} \frac{\partial \vec{r}_i}{\partial q_k} = \frac{\partial}{\partial q_k} \left( \sum_l \frac{\partial \vec{r}_i}{\partial q_l} \dot{q}_l + \frac{\partial \vec{r}_i}{\partial t} \right) = \frac{\partial \vec{v}_i}{\partial q_k}
$$

entonces

$$
m_i \dot{\vec{v}}_i \cdot \frac{\partial \vec{r}_i}{\partial q_k} = \frac{d}{dt} \left( m_i \vec{v}_i \cdot \frac{\partial \vec{v}_i}{\partial \dot{q}_k} \right) - m_i \vec{v}_i \cdot \frac{\partial \vec{v}_i}{\partial q_k}
$$

donde

$$
m_i \vec{v}_i \cdot \frac{\partial \vec{v}_i}{\partial \dot{q}_k} = \frac{\partial}{\partial \dot{q}_k} \left( \frac{m_i}{2} v_i^2 \right), \qquad m_i \vec{v}_i \cdot \frac{\partial \vec{v}_i}{\partial q_k} = \frac{\partial}{\partial q_k} \left( \frac{m_i}{2} v_i^2 \right)
$$

En ($\alpha$):

$$
\sum_k \sum_i \left[ \frac{d}{dt} \frac{\partial}{\partial \dot{q}_k} \left( \frac{m_i}{2} v_i^2 \right) - \frac{\partial}{\partial q_k} \left( \frac{m_i}{2} v_i^2 \right) \right] \delta q_k = \sum_k Q_k \delta q_k
$$

$$
\sum_k \left[ \frac{d}{dt} \frac{\partial}{\partial \dot{q}_k} \left( \sum_i \frac{m_i}{2} v_i^2 \right) - \frac{\partial}{\partial q_k} \left( \sum_i \frac{m_i}{2} v_i^2 \right) - Q_k \right] \delta q_k = 0
$$

donde $T = \sum_i \dfrac{m_i}{2} v_i^2 = T(q, \dot{q}, t)$, entonces

$$
\sum_k \left[ \frac{d}{dt} \frac{\partial T}{\partial \dot{q}_k} - \frac{\partial T}{\partial q_k} - Q_k \right] \delta q_k = 0
$$

Como $\delta q_k$ es arbitrario:

$$
\frac{d}{dt} \frac{\partial T}{\partial \dot{q}_k} - \frac{\partial T}{\partial q_k} = Q_k, \qquad k = 1, 2, \ldots, n \tag{β}
$$

Si existe un potencial conservativo $V = V(\vec{r}_1, \ldots, \vec{r}_n)$,
entonces $\vec{F}_i = -\nabla_i V(\vec{r})$. Entonces

$$
\begin{aligned}
Q_k &= \sum_i \vec{F}_i \cdot \frac{\partial \vec{r}_i}{\partial q_k} = \sum_i \left( F_{ix} \frac{\partial x_i}{\partial q_k} + F_{iy} \frac{\partial y_i}{\partial q_k} + F_{iz} \frac{\partial z_i}{\partial q_k} \right) \\
&= \sum_i \left( -\frac{\partial V}{\partial x_i} \frac{\partial x_i}{\partial q_k} - \frac{\partial V}{\partial y_i} \frac{\partial y_i}{\partial q_k} - \frac{\partial V}{\partial z_i} \frac{\partial z_i}{\partial q_k} \right) = -\frac{\partial V}{\partial q_k}
\end{aligned}
$$

En ($\beta$):

$$
\frac{d}{dt} \frac{\partial T}{\partial \dot{q}_k} - \frac{\partial}{\partial q_k} (T - V) = 0
$$

Pero $V = V(q_k)$, de modo que $\dfrac{\partial V}{\partial \dot{q}_k} = 0$:

$$
\frac{d}{dt} \left( \frac{\partial T}{\partial \dot{q}_k} - \frac{\partial V}{\partial \dot{q}_k} \right) - \frac{\partial}{\partial q_k} (T - V) = 0 \quad \rightarrow \quad \frac{d}{dt} \frac{\partial (T - V)}{\partial \dot{q}_k} - \frac{\partial}{\partial q_k} (T - V) = 0
$$

Definimos el término $T - V$ como el lagrangiano $L$:

$$
L = T - V
$$

quedando así las ecuaciones de Lagrange:

$$
\boxed{\frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \frac{\partial L}{\partial q_k} = 0} \qquad \text{donde } L = L(q, \dot{q}, t)
$$

**Problema.** Calcular la ecuación de movimiento del péndulo.

Tenemos $T = \dfrac{1}{2}m(\dot{x}^2 + \dot{y}^2)$ y $V = -mgl\cos\theta$,
entonces el lagrangiano será

$$
L = T - V = \frac{1}{2}m(\dot{x}^2 + \dot{y}^2) - mgl\cos\theta
$$

Pero

$$
x = l\sin\theta \rightarrow \dot{x} = l\cos\theta \, \dot{\theta}, \qquad y = -l\cos\theta \rightarrow \dot{y} = l\sin\theta \, \dot{\theta}
$$

Reemplazando:

$$
L = \frac{1}{2}m l^2 \dot{\theta}^2 - mgl\cos\theta
$$

Usando Lagrange, $q \rightarrow \theta$:

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{\theta}} - \frac{\partial L}{\partial \theta} = \frac{d}{dt} (ml^2 \dot{\theta}) + mgl \sin\theta = ml^2 \ddot{\theta} + mgl \sin\theta = 0
$$

$$
\ddot{\theta} + \frac{g}{l} \sin\theta = 0
$$

### Condiciones de validez de las ecuaciones de Lagrange

- Todos los vínculos deben ser holónomos: $f_l(\vec{r}_1, \ldots, \vec{r}_n,
  t) = 0$, $l = 1, \ldots, p$.
- Los vínculos deben ser ideales: $\sum_{i=1}^n \vec{f}_i \cdot \delta
  \vec{r}_i = 0$.
- Como los vínculos son holónomos podemos introducir coordenadas generalizadas
  $q_1, \ldots, q_n$, donde $n = 3N - p$ y $\vec{r}_i = \vec{r}_i(q_1, \ldots,
  q_n, t)$.
- Las fuerzas aplicadas deben ser conservativas: $\vec{F}_i = -\nabla_i V$, $V =
  V(\vec{r}_1, \ldots, \vec{r}_n)$.

**Problema. Péndulo con soporte libre.** La energía cinética será

$$
T = \frac{M}{2} \dot{x}^2 + \frac{m}{2} (\dot{X}^2 + \dot{Y}^2)
$$

La energía potencial será $V = -mgY$. Notar que

$$
X = x + l\sin\theta \rightarrow \dot{X} = \dot{x} + l\dot{\theta}\cos\theta, \qquad Y = l\cos\theta \rightarrow \dot{Y} = -l\dot{\theta}\sin\theta
$$

así tenemos $\dot{X}^2 + \dot{Y}^2 = \dot{x}^2 + l^2\dot{\theta}^2 +
2l\dot{x}\dot{\theta}\cos\theta$. Reemplazando:

$$
T = \frac{M}{2} \dot{x}^2 + \frac{m}{2} (\dot{x}^2 + l^2\dot{\theta}^2 + 2l\dot{x}\dot{\theta}\cos\theta), \qquad V = -mgl\cos\theta
$$

El lagrangiano será (se toma respecto a un sistema inercial):

$$
L = T - V = \frac{m + M}{2} \dot{x}^2 + \frac{ml^2\dot{\theta}^2}{2} + ml\dot{x}\dot{\theta}\cos\theta + mgl\cos\theta
$$

Se tienen dos coordenadas, $x \rightarrow q_1$ y $\theta \rightarrow q_2$,
entonces tendremos dos ecuaciones:

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{x}} - \frac{\partial L}{\partial x} = 0 \quad (i), \qquad \frac{d}{dt} \frac{\partial L}{\partial \dot{\theta}} - \frac{\partial L}{\partial \theta} = 0 \quad (ii)
$$

De $(i)$:

$$
\frac{d}{dt} \left[ (m + M)\dot{x} + ml\dot{\theta}\cos\theta \right] = 0
$$

$$
(m + M)\ddot{x} + ml\ddot{\theta}\cos\theta - ml\dot{\theta}^2 \sin\theta = 0
$$

De $(ii)$:

$$
\frac{d}{dt} \left[ ml^2\dot{\theta} + ml\dot{x}\cos\theta \right] - \left[ -ml\dot{x}\dot{\theta}\sin\theta - mgl\sin\theta \right] = 0
$$

$$
ml^2\ddot{\theta} + ml\ddot{x}\cos\theta + mgl\sin\theta = 0
$$

Si $x = 0 \rightarrow \ddot{x} = 0$ (ignorando el cuerpo $M$):

$$
ml^2\ddot{\theta} + mgl\sin\theta = 0 \quad \rightarrow \quad \ddot{\theta} + \frac{g}{l} \sin\theta = 0
$$

**Problema.** Una pequeña esfera se desliza sin rozamiento en un alambre liso
doblado en forma de cicloide cuya ecuación es

$$
x = a(\theta - \sin\theta), \qquad y = a(1 + \cos\theta), \qquad 0 \leq \theta \leq 2\pi
$$

Encontrar la función lagrangiana y la ecuación de movimiento.

Su energía cinética es

$$
T = \frac{1}{2}m(\dot{x}^2 + \dot{y}^2) = \frac{1}{2}ma^2 \left\{ [(1 - \cos\theta)\dot{\theta}]^2 + [-\dot{\theta}\sin\theta]^2 \right\} = ma^2(1 - \cos\theta)\dot{\theta}^2
$$

Su energía potencial: $V = mgy = mga(1 + \cos\theta)$.

Su lagrangiano:

$$
L = T - V = ma^2(1 - \cos\theta)\dot{\theta}^2 - mga(1 + \cos\theta)
$$

Tenemos una coordenada generalizada $q_1 = \theta$:

$$
\begin{aligned}
\frac{d}{dt} \frac{\partial L}{\partial \dot{\theta}} - \frac{\partial L}{\partial \theta} &= 0 \\
\frac{d}{dt} \left[ 2ma^2(1 - \cos\theta)\dot{\theta} \right] - \left[ ma^2 \sin\theta \, \dot{\theta}^2 + mga \sin\theta \right] &= 0 \\
\frac{d}{dt} \left[ (1 - \cos\theta)\dot{\theta} \right] - \frac{1}{2} \sin\theta \, \dot{\theta}^2 - \frac{g}{2a} \sin\theta &= 0 \\
(1 - \cos\theta)\ddot{\theta} + \frac{1}{2} \sin\theta \, \dot{\theta}^2 - \frac{g}{2a} \sin\theta &= 0
\end{aligned}
$$

**Problema.** Resolver el problema del péndulo elástico de constante $k$. Se
hace oscilar desde la posición inicial $r_0$ con velocidad inicial $\dot{r}_0$,
desplazamiento angular inicial $\theta_0$ y velocidad angular inicial
$\dot{\theta}_0$.

Tenemos

$$
x = r\sin\theta \Rightarrow \dot{x} = \dot{r}\sin\theta + r\dot{\theta}\cos\theta, \qquad y = -r\cos\theta \Rightarrow \dot{y} = -\dot{r}\cos\theta + r\dot{\theta}\sin\theta
$$

Entonces la energía cinética

$$
T = \frac{m}{2} (\dot{x}^2 + \dot{y}^2) = \frac{m}{2} (\dot{r}^2 + r^2\dot{\theta}^2)
$$

También la energía potencial

$$
V = mgy + \frac{1}{2}k\Delta r^2 = -mgr\cos\theta + \frac{1}{2}k(r - r_0)^2
$$

El lagrangiano será

$$
L = T - V = \frac{m}{2} (\dot{r}^2 + r^2\dot{\theta}^2) + mgr\cos\theta - \frac{k}{2}(r - r_0)^2
$$

Tenemos dos coordenadas generalizadas $q_1 = r$ y $q_2 = \theta$. Aplicando la
ecuación de Lagrange:

$$
\begin{cases} \dfrac{d}{dt} \dfrac{\partial L}{\partial \dot{r}} - \dfrac{\partial L}{\partial r} = 0 \\ \dfrac{d}{dt} \dfrac{\partial L}{\partial \dot{\theta}} - \dfrac{\partial L}{\partial \theta} = 0 \end{cases}
$$

Para $q_1 = r$:

$$
m\ddot{r} - mr\dot{\theta}^2 - mg\cos\theta + k(r - r_0) = 0
$$

Para $q_2 = \theta$:

$$
mr^2\ddot{\theta} + 2mr\dot{r}\dot{\theta} + mgr\sin\theta = 0
$$

**Problema.** Determinar las ecuaciones del péndulo cuyo soporte se acelera.

Para un instante $t$ la posición de $m$ es

$$
x = x_0 + \frac{1}{2}at^2 + l\sin\theta \Rightarrow \dot{x} = at + l\dot{\theta}\cos\theta, \qquad y = -l\cos\theta \Rightarrow \dot{y} = l\dot{\theta}\sin\theta
$$

Su energía cinética

$$
T = \frac{1}{2}m(\dot{x}^2 + \dot{y}^2) = \frac{m}{2} (a^2t^2 + l^2\dot{\theta}^2 + 2atl\dot{\theta}\cos\theta)
$$

Su energía potencial $V = -mgl\cos\theta$. Su lagrangiano

$$
L = T - V = \frac{m}{2} (a^2t^2 + l^2\dot{\theta}^2 + 2atl\dot{\theta}\cos\theta) + mgl\cos\theta
$$

Tenemos una coordenada generalizada $q_1 = \theta$:

$$
\ddot{\theta} + \frac{g}{l}\sin\theta + \frac{a}{l}\cos\theta = 0
$$

### Potenciales generalizados

Un potencial generalizado es una función $U(q_i, \dot{q}_i, t)$ tal que las
fuerzas generalizadas se pueden escribir

$$
Q_k = -\frac{\partial U}{\partial q_k} + \frac{d}{dt} \frac{\partial U}{\partial \dot{q}_k}
$$

pero por D'Alembert

$$
\frac{d}{dt} \frac{\partial T}{\partial \dot{q}_k} - \frac{\partial T}{\partial q_k} = Q_k, \qquad Q_k = \sum_{i=1}^n \vec{F}_i \cdot \frac{\partial \vec{r}_i}{\partial q_k}
$$

Entonces

$$
\frac{d}{dt} \frac{\partial T}{\partial \dot{q}_k} - \frac{\partial T}{\partial q_k} = -\frac{\partial U}{\partial q_k} + \frac{d}{dt} \frac{\partial U}{\partial \dot{q}_k} \quad \rightarrow \quad \frac{d}{dt} \frac{\partial (T - U)}{\partial \dot{q}_k} - \frac{\partial (T - U)}{\partial q_k} = 0
$$

Sea $L = T - U$, entonces

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \frac{\partial L}{\partial q_k} = 0
$$

**Problema.** Partícula cargada en un campo electromagnético externo:

$$
\vec{F} = e\left( \vec{E} + \frac{\vec{v}}{c} \times \vec{B} \right)
$$

donde $\vec{E}$ y $\vec{B}$ obedecen a las ecuaciones de Maxwell:

$$
\underbrace{\nabla \cdot \vec{B} = 0}_{\vec{B} = \nabla \times \vec{A}}, \qquad \nabla \times \vec{E} = -\frac{1}{c} \frac{\partial \vec{B}}{\partial t}
$$

Así

$$
\nabla \times \vec{E} = -\frac{1}{c} \frac{\partial}{\partial t} (\nabla \times \vec{A}) = -\frac{1}{c} \nabla \times \frac{\partial \vec{A}}{\partial t}
$$

Si $\nabla \times \left( \vec{E} + \dfrac{1}{c} \dfrac{\partial
\vec{A}}{\partial t} \right) = 0$, el cual proviene del gradiente de un
potencial escalar, entonces

$$
\vec{E} + \frac{1}{c} \frac{\partial \vec{A}}{\partial t} = -\nabla \varphi
$$

Reemplazando nos queda

$$
\vec{F} = e\left[ -\nabla \varphi - \frac{1}{c} \frac{\partial \vec{A}}{\partial t} + \frac{1}{c} \vec{v} \times (\nabla \times \vec{A}) \right]
$$

Sean $(x, y, z)$ coordenadas generalizadas; nuestro objetivo es demostrar que
$\vec{F}$ admite un potencial generalizado. Sea $\varphi = \varphi(\vec{r}, t)$,
$\vec{r} = (x, y, z)$ y $\vec{A} = \vec{A}(\vec{r}, t)$. La derivada total de
$\vec{A}$:

$$
\frac{d\vec{A}}{dt} = \frac{\partial \vec{A}}{\partial x} \frac{dx}{dt} + \frac{\partial \vec{A}}{\partial y} \frac{dy}{dt} + \frac{\partial \vec{A}}{\partial z} \frac{dz}{dt} + \frac{\partial \vec{A}}{\partial t} = (\vec{v} \cdot \nabla)\vec{A} + \frac{\partial \vec{A}}{\partial t}
$$

Sabemos que $\nabla = \dfrac{\partial}{\partial x}\hat{i} +
\dfrac{\partial}{\partial y}\hat{j} + \dfrac{\partial}{\partial z}\hat{k}$;
definimos

$$
\nabla_v = \frac{\partial}{\partial \dot{x}}\hat{i} + \frac{\partial}{\partial \dot{y}}\hat{j} + \frac{\partial}{\partial \dot{z}}\hat{k}
$$

El $\vec{A}$ se puede escribir $\vec{A} = \nabla_v(\vec{v} \cdot \vec{A})$,
donde $\vec{A}$ no depende de velocidades. Así

$$
\vec{F} = e\left[ -\nabla \varphi + \frac{1}{c} \frac{d}{dt} \nabla_v (\vec{v} \cdot \vec{A}) - \frac{1}{c} (\vec{v} \cdot \nabla)\vec{A} + \frac{1}{c} \vec{v} \times (\nabla \times \vec{A}) \right]
$$

Usando la identidad

$$
\nabla(\vec{a} \cdot \vec{b}) = (\vec{a} \cdot \nabla)\vec{b} + (\vec{b} \cdot \nabla)\vec{a} + \vec{a} \times (\nabla \times \vec{b}) + \vec{b} \times (\nabla \times \vec{a})
$$

haciendo $\vec{a} \equiv \vec{v}$ y $\vec{b} \equiv \vec{A}$, donde $\nabla$ no
actúa sobre $\vec{v}$, entonces

$$
\nabla(\vec{v} \cdot \vec{A}) = (\vec{v} \cdot \nabla)\vec{A} + \vec{v} \times (\nabla \times \vec{A})
$$

Así

$$
\vec{F} = e\left[ -\nabla \varphi + \frac{1}{c} \nabla (\vec{v} \cdot \vec{A}) - \frac{1}{c} \frac{d}{dt} \nabla_v (\vec{v} \cdot \vec{A}) \right]
$$

donde

$$
-\nabla \varphi + \frac{1}{c} \nabla (\vec{v} \cdot \vec{A}) = -\nabla \left( \varphi - \frac{1}{c} \vec{v} \cdot \vec{A} \right), \qquad \frac{1}{c} \frac{d}{dt} \nabla_v (\vec{v} \cdot \vec{A}) = \frac{d}{dt} \nabla_v \left( \varphi - \frac{1}{c} \vec{v} \cdot \vec{A} \right)
$$

notamos que esto tiene la forma de $Q_k = -\dfrac{\partial U}{\partial q_k} +
\dfrac{d}{dt} \dfrac{\partial U}{\partial \dot{q}_k}$, definiendo el potencial
generalizado para una partícula inmersa en un campo electromagnético:

$$
U = e\varphi - \frac{e}{c} \vec{v} \cdot \vec{A}
$$

Resultando así

$$
\vec{F} = -\nabla U + \frac{d}{dt} \nabla_v U
$$

Así la lagrangiana de una partícula en un campo electromagnético externo es

$$
L = \frac{mv^2}{2} - e\varphi + \frac{e}{c} \vec{v} \cdot \vec{A}
$$

### Función de disipación de Rayleigh

Partiendo de la fuerza generalizada

$$
\frac{d}{dt} \frac{\partial T}{\partial \dot{q}_k} - \frac{\partial T}{\partial q_k} = Q_k
$$

si $Q_k = -\dfrac{\partial U}{\partial q_k} + \dfrac{d}{dt} \dfrac{\partial
U}{\partial \dot{q}_k} + Q'_k$, con $U = U(q, \dot{q}, t)$, reemplazando en la
primera ecuación:

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \frac{\partial L}{\partial q_k} = Q'_k \qquad \text{con } L = T - U
$$

Suponiendo que las fuerzas disipativas sean de la forma

$$
F'_{ix} = -k_{ix} v_{ix}, \qquad F'_{iy} = -k_{iy} v_{iy}, \qquad F'_{iz} = -k_{iz} v_{iz}
$$

Sea la función de Rayleigh

$$
\mathcal{F} = \frac{1}{2} \sum_{i=1}^N (k_{ix} v_{ix}^2 + k_{iy} v_{iy}^2 + k_{iz} v_{iz}^2)
$$

tal que $F'_{ix} = -\dfrac{\partial \mathcal{F}}{\partial v_{ix}}$ (e igualmente
para $y$, $z$). Recordando que

$$
Q'_k = \sum_{i=1}^N \vec{F}'_i \cdot \frac{\partial \vec{r}_i}{\partial q_k} = \sum_{i=1}^N \vec{F}'_i \cdot \frac{\partial \vec{v}_i}{\partial \dot{q}_k}
$$

En componentes:

$$
\begin{aligned}
Q'_k &= \sum_i \left( F'_{ix} \frac{\partial v_{ix}}{\partial \dot{q}_k} + F'_{iy} \frac{\partial v_{iy}}{\partial \dot{q}_k} + F'_{iz} \frac{\partial v_{iz}}{\partial \dot{q}_k} \right) \\
&= -\sum_i \left( \frac{\partial \mathcal{F}}{\partial v_{ix}} \frac{\partial v_{ix}}{\partial \dot{q}_k} + \frac{\partial \mathcal{F}}{\partial v_{iy}} \frac{\partial v_{iy}}{\partial \dot{q}_k} + \frac{\partial \mathcal{F}}{\partial v_{iz}} \frac{\partial v_{iz}}{\partial \dot{q}_k} \right) = -\frac{\partial \mathcal{F}}{\partial \dot{q}_k}
\end{aligned}
$$

Por tanto las ecuaciones de movimiento quedan

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \frac{\partial L}{\partial q_k} + \frac{\partial \mathcal{F}}{\partial \dot{q}_k} = 0
$$

**Ejemplo.** Péndulo simple con resistencia al aire. Para un péndulo simple
tenemos el lagrangiano

$$
L = \frac{ml^2}{2} \dot{\theta}^2 + mgl\cos\theta
$$

y también

$$
\mathcal{F} = \frac{1}{2} (k_x v_x^2 + k_y v_y^2) = \frac{k}{2} \underbrace{(v_x^2 + v_y^2)}_{l^2 \dot{\theta}^2}
$$

considerando $k_x = k_y = k$, entonces tenemos $\mathcal{F} = \dfrac{kl^2}{2}
\dot{\theta}^2$. Desarrollando la ecuación del movimiento:

$$
\begin{aligned}
\frac{d}{dt} \frac{\partial}{\partial \dot{\theta}} \left( \frac{ml^2}{2} \dot{\theta}^2 + mgl\cos\theta \right) - \frac{\partial}{\partial \theta} \left( \frac{ml^2}{2} \dot{\theta}^2 + mgl\cos\theta \right) + \frac{\partial}{\partial \dot{\theta}} \left( \frac{kl^2}{2} \dot{\theta}^2 \right) &= 0 \\
\frac{d}{dt} (ml^2 \dot{\theta}) + mgl\sin\theta + kl^2 \dot{\theta} &= 0 \\
ml^2 \ddot{\theta} + kl^2 \dot{\theta} + mgl\sin\theta &= 0 \\
\boxed{\ddot{\theta} + \frac{k}{m} \dot{\theta} + \frac{g}{l} \sin\theta = 0}
\end{aligned}
$$

## Problemas

1. Hallar los extremales del funcional

   $$
   J = \int_{x_1}^{x_2} (y'^2 + y^2 + 2ye^x) \, dx
   $$

   **Solución.** Sabemos que $J = \int f(y, y', x) \, dx$, entonces $f = y'^2 +
   y^2 + 2ye^x$. Los extremales de un funcional se obtienen de la ecuación

   $$
   \frac{\partial f}{\partial y} - \frac{d}{dx} \frac{\partial f}{\partial y'} = 0
   $$

   Se obtiene $y'' - y = e^x$, así $y = c_1 e^x + c_2 e^{-x} + \frac{1}{2}xe^x$.

2. Hallar el extremal del funcional $J = \displaystyle\int_1^2 \frac{y'^2}{4x}
   \, dx$ que satisfaga la condición $y(1) = 5$ y $y(2) = 11$. ¿La extremal
   encontrada es máxima o mínima?

   **Solución.** Tenemos que $f = \dfrac{y'^2}{4x}$, usando Euler:

   $$
   \frac{\partial}{\partial y} \frac{y'^2}{4x} - \frac{d}{dx} \frac{\partial}{\partial y'} \frac{y'^2}{4x} = 0 \quad \rightarrow \quad \frac{d}{dx} \frac{y'}{2x} = 0 \quad \rightarrow \quad y' = c_1 x
   $$

   obtenemos $y = c_1 x^2 + c_2$. Utilizando las condiciones, obtenemos $y =
   2x^2 + 3$.

3. Indicar si la siguiente ecuación de ligadura es holónoma o no holónoma:

   $$
   f(x,y) = \left( 3x\sin y + \frac{y^2}{x} + 2 \right) dx + (x^2 \cos y + 2y) \, dy = 0
   $$

4. Indicar si la siguiente ecuación de ligadura es holónoma o no holónoma:

   $$
   f(q_1, q_2, \dot{q}_1, \dot{q}_2) = (3q_1^2 + 2q_2^2)\dot{q}_1 + 4q_1 q_2 \dot{q}_2 = 0
   $$

5. Haciendo uso del principio de D'Alembert, determine la ecuación de un péndulo
   de masa $m$ y longitud $l$.

6. Una escalera AB de longitud $l$ y masa $m$ tiene sus extremos apoyados sobre
   una pared vertical y sobre el piso. El pie de la escalera está sujeto
   mediante una cuerda indeformable de peso despreciable al punto $C$ de la
   pared. Haciendo uso del principio del trabajo virtual, calcule la tensión de
   la cuerda.

7. Una esferita de masa $m$ está ensartada en un alambre parabólico cuya
   ecuación es $y = 2ax^2$ y gira con velocidad constante $\omega$ alrededor de
   su eje vertical de simetría. Usando el principio del trabajo virtual,
   demuestre que el valor de $\omega$ para que la esferita esté en la posición
   de equilibrio en cualquier posición es $\omega = \sqrt{2ag}$.

8. Una partícula de masa $m$ se mueve en el interior de un cono invertido liso.
   Obtener para este sistema: (a) las ligaduras presentes; (b) el número de
   grados de libertad y el número mínimo de coordenadas generalizadas necesarias
   para fijar la configuración del sistema; (c) las coordenadas generalizadas
   propias, así como la expresión de las coordenadas cartesianas en función de
   ellas (las ecuaciones de transformación).

9. Dos masas están conectadas a través de una cuerda de longitud $L$. Una masa
   está colocada en una mesa donde puede moverse sin rozamiento y la otra cuelga
   de la cuerda que pasa por un agujero en la mesa y solo puede moverse
   verticalmente. (a) Calcule el lagrangiano del sistema. (b) Determine las
   ecuaciones de movimiento del sistema.

10. Una partícula de masa $m$ se mueve por una trayectoria helicoidal dada por
    las ecuaciones $\rho = az$ y $\varphi = -bz$ en un campo gravitatorio.
    Hallar (a) la lagrangiana; (b) las ecuaciones del movimiento.

11. En un sistema dinámico con dos grados de libertad, la energía cinética es

    $$
    T = \frac{\dot{q}_1^2}{2(a + bq_2)} + \frac{1}{2} q_2^2 \dot{q}_2^2
    $$

    y la energía potencial es $V = c + q_2 d$, donde $a$, $b$, $c$, $d$ son
    constantes. Demostrar que el valor de $q_2$ como función del tiempo está
    dado por una ecuación de la forma

    $$
    (q_2 - k)(q_2 + 2k)^2 = h(t - t_0)^2
    $$

    donde $h$, $k$, $t_0$ son constantes.

12. Considere el sistema donde la masa $m_1 = 20\ \mathrm{kg}$ está obligada a
    moverse verticalmente según el eje $y$, mientras que $m_2 = 1\ \mathrm{kg}$
    está obligada a moverse según el eje $x$, ambas bajo la acción de dos
    resortes de constantes elásticas $k_1 = 4\ \mathrm{N/m}$ y $k_2 =
    16\ \mathrm{N/m}$, además de la gravedad (considere la longitud en reposo de
    los muelles nula). (a) Calcule la lagrangiana del sistema. (b) Obtenga las
    ecuaciones del movimiento para las masas. (c) Obtenga la solución general de
    las mismas y la posición de equilibrio.

13. Considere una partícula restringida a moverse sobre la superficie de una
    esfera de radio $R$ en un campo gravitacional constante. Escriba las
    ecuaciones de movimiento de la partícula.

14. Demostrar que:

    - $\dfrac{d}{dt} \dfrac{\partial r_v}{\partial q_\alpha} = \dfrac{\partial
      \dot{r}_v}{\partial q_\alpha}$.
    - Si las ecuaciones de transformación son $r_\alpha = r_\alpha(q_1, \ldots,
      q_n)$, entonces la energía cinética puede escribirse como

      $$
      T = \sum_{\alpha, \beta = 1}^n a_{\alpha\beta} \dot{q}_\alpha \dot{q}_\beta
      $$

      donde $a_{\alpha\beta}$ son funciones de las $q_\alpha$.

15. Una partícula de masa $m$ en un plano horizontal está unida a un punto fijo
    $P$ por medio de una cuerda de longitud $l$. El plano rota con velocidad
    angular constante $\omega$ alrededor de un eje vertical que pasa por un
    punto $O$ del plano, donde $OP = a$. (a) Establecer la lagrangiana del
    sistema. (b) Escribir las ecuaciones del movimiento de la partícula.
