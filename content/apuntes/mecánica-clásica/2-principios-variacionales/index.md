---
title: "Principios variacionales y ecuaciones de Lagrange"
description:
  "El cálculo de variaciones, el principio de Hamilton, los multiplicadores de
  Lagrange para ligaduras no holónomas y las leyes de conservación."
lead:
  "El cálculo de variaciones, el principio de Hamilton, los multiplicadores de
  Lagrange para ligaduras no holónomas y las leyes de conservación."
date: 2026-12-14T00:00:00-05:00
draft: false
weight: 20
contributors: ["richard-avalos"]
types: ["física"]
---

## Cálculo de las variaciones

- **Cálculo de variaciones:** se ocupa del problema de determinar extremales, es
  decir máximos y mínimos de funcionales.
- **Funcional:** es una aplicación de funciones sobre el conjunto de los números
  reales, es decir, asocia a cierta clase de funciones un número real.

Por ejemplo, un funcional es la distancia entre dos puntos. Sabemos que $ds^2 =
dx^2 + dy^2$, entonces

$$
ds = \sqrt{dx^2 + dy^2} = dx \sqrt{1 + \left( \frac{dy}{dx} \right)^2}
$$

Así el funcional de $y$ es

$$
s[y] = \int_{x_1}^{x_2} \sqrt{1 + y'^2} \, dx
$$

El integrando depende de $y$ solo a través de $y'$.

En general un funcional se denota por $J[y]$ y tiene la forma

$$
J[y] = \int_{x_1}^{x_2} f(y(x), y'(x), x) \, dx
$$

El problema del cálculo variacional consiste en determinar para qué función
$y(x)$ el funcional $J(y)$ asume un valor extremo, un máximo o un mínimo.

Donde

$$
\bar{y}(x) = y(x) + \varepsilon \eta(x)
$$

con la condición de frontera $\eta(x_1) = \eta(x_2) = 0$, donde $\eta(x)$ es una
función continua y diferenciable.

El funcional de $\bar{y}$ será:

$$
J[\bar{y}(x)] = \int_{x_1}^{x_2} f(\bar{y}(x), \bar{y}'(x), x) \, dx = \Phi(\varepsilon)
$$

Cuando $\varepsilon = 0$, entonces $J[\bar{y}(x)]$ es estacionario (extremal).
Esto implica que $\Phi(\varepsilon)$ tiene un punto estacionario en
$\varepsilon = 0$:

$$
\begin{aligned}
\left. \frac{d\Phi(\varepsilon)}{d\varepsilon} \right|_{\varepsilon = 0} &= 0 \\
\left. \frac{d\Phi(\varepsilon)}{d\varepsilon} \right|_{\varepsilon = 0} &= \left. \int_{x_1}^{x_2} \left( \frac{\partial f}{\partial \bar{y}} \frac{\partial \bar{y}}{\partial \varepsilon} + \frac{\partial f}{\partial \bar{y}'} \frac{\partial \bar{y}'}{\partial \varepsilon} \right) \right|_{\varepsilon = 0} dx \\
&= \int_{x_1}^{x_2} \left( \frac{\partial f}{\partial y} \eta + \frac{\partial f}{\partial y'} \eta' \right) dx
\end{aligned}
$$

Si $y(x)$ extremiza al funcional $J[y]$ entonces

$$
\int_{x_1}^{x_2} \left( \frac{\partial f}{\partial y} \eta + \frac{\partial f}{\partial y'} \eta' \right) dx = 0
$$

Haciendo una integración por partes:

$$
\int_{x_1}^{x_2} \frac{\partial f}{\partial y'} \eta' \, dx = \left. \frac{\partial f}{\partial y'} \eta \right|_{x_1}^{x_2} - \int_{x_1}^{x_2} \eta \frac{d}{dx} \left( \frac{\partial f}{\partial y'} \right) dx
$$

Entonces

$$
\int_{x_1}^{x_2} \left[ \frac{\partial f}{\partial y} - \frac{d}{dx} \frac{\partial f}{\partial y'} \right] \eta \, dx = \int_{x_1}^{x_2} \underbrace{\left[ \frac{\partial f}{\partial y} - \frac{d}{dx} \frac{\partial f}{\partial y'} \right]}_{M(x)} \eta \, dx = 0
$$

$M(x)$ debe ser nula para cualquier $\eta(x)$. Por tanto se llega a la ecuación
de Euler (1744):

$$
\boxed{\frac{\partial f}{\partial y} - \frac{d}{dx} \frac{\partial f}{\partial y'} = 0}
$$

### Problema de la braquistócrona

La idea está en determinar una curva por la cual una partícula se desliza
recorriendo el menor tiempo. Por conservación de la energía:

$$
mgy = \frac{1}{2}mv^2 \quad \Rightarrow \quad v = \sqrt{2gy}, \qquad v = \frac{ds}{dt} \Rightarrow dt = \frac{ds}{v} = \frac{ds}{\sqrt{2gy}}
$$

$$
dt = \frac{\sqrt{dx^2 + dy^2}}{\sqrt{2gy}}
$$

Como $y = y(x)$, entonces

$$
dt = \frac{\sqrt{1 + y'^2}}{\sqrt{2gy}} dx
$$

Sea el funcional

$$
T[y] = \int_0^{x_0} \underbrace{\frac{\sqrt{1 + y'^2}}{\sqrt{2gy}}}_{f(y, y', x)} dx
$$

Buscando una curva que depende de $y$, $x = x(y)$:

$$
T[x] = \frac{1}{\sqrt{2g}} \int_0^{y_0} \frac{\sqrt{1 + x'^2}}{\sqrt{y}} dy
$$

Usando Euler:

$$
\underbrace{\frac{\partial f}{\partial x}}_{0} - \frac{d}{dy} \frac{\partial f}{\partial x'} = 0 \quad \rightarrow \quad \frac{\partial f}{\partial x'} = c_1
$$

Quedando

$$
\frac{x'}{\sqrt{1 + x'^2} \sqrt{y}} = c_1
$$

Considerando un parámetro $t$ tal que $x' = \tan t$, sustituyendo:

$$
y = \frac{1}{c_1^2} \sin^2 t = c_2 \sin^2 t, \qquad c_2 = \frac{1}{c_1^2}
$$

Pero

$$
x' = \frac{dx}{dy} = \tan t \quad \Rightarrow \quad dx = dy \tan t = 2c_2 \sin t \cos t \tan t \, dt = 2c_2 \sin^2 t \, dt = c_2 (1 - \cos 2t) \, dt
$$

Integrando:

$$
x(t) = c_3 + \frac{c_2}{2} (2t - \sin 2t), \qquad y(t) = \frac{c_2}{2} (1 - \cos 2t)
$$

Como la curva pasa por $(0,0)$ entonces $c_3 = 0$. Haciendo $c_2/2 = c$ y $2t =
\theta$, tenemos las ecuaciones paramétricas:

$$
x(\theta) = c(\theta - \sin\theta), \qquad y(\theta) = c(1 - \cos\theta)
$$

**Problema.** Hallar las geodésicas de un cilindro de radio $R$, donde $x^2 +
y^2 = R^2$ y $ds^2 = dx^2 + dy^2 + dz^2$. Entonces

$$
s = \int_{(1)}^{(2)} \sqrt{dx^2 + dy^2 + dz^2} = \int_{(1)}^{(2)} \sqrt{1 + y'^2 + z'^2} \, dx
$$

Sea $f = \sqrt{1 + y'^2 + z'^2}$, haciendo $y = \pm\sqrt{R^2 - x^2}$ e $y' = \mp
\dfrac{x}{\sqrt{R^2 - x^2}}$, entonces

$$
f = \sqrt{1 + \frac{x^2}{R^2 - x^2} + z'^2} = \sqrt{\frac{R^2}{R^2 - x^2} + z'^2}
$$

Usando Euler:

$$
\frac{\partial f}{\partial z} - \frac{d}{dx} \frac{\partial f}{\partial z'} = 0 \quad \Rightarrow \quad \frac{d}{dx} \left( \frac{z'}{\sqrt{\frac{R^2}{R^2 - x^2} + z'^2}} \right) = 0 \quad \Rightarrow \quad \frac{z'}{\sqrt{\frac{R^2}{R^2 - x^2} + z'^2}} = c_1
$$

entonces

$$
\frac{dz}{dx} = z' = \pm \frac{c_2 R}{\sqrt{R^2 - x^2}}, \qquad c_2 = \frac{c_1}{\sqrt{1 - c_1^2}}
$$

Integrando:

$$
z = \pm c_2 R \arctan \frac{x}{\sqrt{R^2 - x^2}} + c_3
$$

la cual es la ecuación de la hélice.

### Funcional general

Una funcional puede depender de varias variables, es decir de varias funciones:

$$
J[y_1, \ldots, y_n] = \int_{x_1}^{x_2} f(y_1, \ldots, y_n, y'_1, \ldots, y'_n, x) \, dx
$$

donde cada función $y_i$ es independiente, y el problema se centra en hallar
para qué función $y_i$ el funcional $J$ es un extremal, $\bar{y}_i = y_i +
\varepsilon \eta_i(x)$.

Vamos a obtener una ecuación de Euler para cada $y_i$, por tanto:

$$
\frac{\partial f}{\partial y_i} - \frac{d}{dx} \frac{\partial f}{\partial y'_i} = 0, \qquad i = 1, 2, \ldots, n
$$

Sea $y_i \rightarrow q_i$ y $x \rightarrow t$, entonces

$$
f(y, y', x) \quad \leftrightarrow \quad L(q_i, \dot{q}_i, t)
$$

Entonces la ecuación de Euler toma la forma

$$
\frac{\partial L}{\partial q_i} - \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_i} = 0
$$

la cual se conoce como la ecuación de Euler-Lagrange para un sistema holónomo.
Por tanto las ecuaciones de movimiento de la mecánica, es decir, las ecuaciones
de Lagrange, se pueden derivar del principio variacional.

### Notación variacional

Sea el funcional $S$ definido de la forma

$$
S[q_1, \ldots, q_n] = \int_{t_1}^{t_2} L(q_1, \ldots, q_n, \dot{q}_1, \ldots, \dot{q}_n, t) \, dt
$$

Las ecuaciones de movimiento son las ecuaciones de Euler para $S$. El movimiento
de un sistema mecánico entre dos puntos en el espacio de configuración, en un
intervalo de tiempo, es aquel que hace estacionario el funcional $S[q_1, \ldots,
q_n]$ llamado **acción**. Este principio es conocido como el principio de
Hamilton o de acción estacionaria. Muchas veces se le llama de "mínima acción",
pero la acción es solo estacionaria: en general no es un mínimo.

El principio de Hamilton dice: de todos los movimientos posibles que un sistema
pudiera ejecutar partiendo de $t_1$ y llegar a $t_2$, la trayectoria física o
realizada es aquella que hace estacionaria la acción $S[q_1, \ldots, q_n]$.

Entonces

$$
\bar{q}_i(t) = q_i(t) + \varepsilon \eta_i(t) \quad \rightarrow \quad \underbrace{\varepsilon \eta_i(t)}_{\delta q_i(t)} = \bar{q}_i(t) - q_i(t)
$$

Tomando la derivada:

$$
\dot{\bar{q}}_i(t) = \dot{q}_i(t) + \underbrace{\varepsilon \dot{\eta}_i(t)}_{\delta \dot{q}_i(t)}
$$

Por definición $\delta \dot{q}_i = \dfrac{d}{dt} \delta q_i(t)$. Estas
variaciones de $q_i$ y $\dot{q}_i$ producen una variación de la acción $S$, con
$\delta q_i(t_1) = \delta q_i(t_2) = 0$.

### Variación del funcional

Del funcional $S(q_i) = \displaystyle\int_{t_1}^{t_2} L(q_i, \dot{q}_i, t) \,
dt$ tenemos una variación en el funcional:

$$
\delta S = \int_{t_1}^{t_2} \sum_{i=1}^n \left( \frac{\partial L}{\partial q_i} \delta q_i + \frac{\partial L}{\partial \dot{q}_i} \delta \dot{q}_i \right) dt = S(\bar{q}) - S(q) \tag{1}
$$

donde solamente consideramos términos de primer orden:

$$
S(\bar{q}) - S(q) = \int \left[ L(q + \delta q, \dot{q} + \delta \dot{q}, t) - L(q, \dot{q}, t) \right] dt
$$

Haciendo una integración por partes en (1):

$$
\delta S = \int_{t_1}^{t_2} \sum_{i=1}^n \underbrace{\left[ \frac{\partial L}{\partial q_i} - \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_i} \right]}_{0} \delta q_i \, dt = 0
$$

Por tanto $\delta S = 0$. Si consideramos que la acción $S$ no varía, $\delta
S = 0$, entonces

$$
\frac{\partial L}{\partial q_i} - \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_i} = 0
$$

y llegamos a las ecuaciones de Euler-Lagrange.

### Lagrangianos equivalentes

**Definición.** Las lagrangianas $L(q, \dot{q}, t)$ y $\bar{L}(q, \dot{q}, t)$
son equivalentes si existe la función $f(q, t)$ tal que

$$
\bar{L}(q, \dot{q}, t) = L(q, \dot{q}, t) + \frac{d}{dt} f(q, t)
$$

Notar que $\dfrac{df(q,t)}{dt} = \displaystyle\sum_{i=1}^n \frac{\partial
f}{\partial q_i} \dot{q}_i + \frac{\partial f}{\partial t}$.

**Teorema.** Dos lagrangianas equivalentes generan ecuaciones de Lagrange
idénticas.

**Demostración.**

$$
\bar{S} = \int_{t_1}^{t_2} \bar{L} \, dt = \int_{t_1}^{t_2} L \, dt + \int_{t_1}^{t_2} \frac{df(q,t)}{dt} dt
$$

El segundo término es $f(q(t_2), t_2) - f(q(t_1), t_1)$, que no varía cuando
$\delta q_i(t_1) = \delta q_i(t_2) = 0$. Así $\delta \bar{S} = \delta S = 0$ y
$L$ y $\bar{L}$ generan las mismas ecuaciones.

## Principio de Hamilton para el caso no holónomo

Existen coordenadas generalizadas independientes porque las ligaduras son
holónomas. Cuando las ligaduras son no holónomas, no siempre es posible
introducir coordenadas generalizadas de modo que las ecuaciones de ligadura sean
satisfechas. Sin embargo, aun así es posible deducir las ecuaciones de
movimiento a partir del principio de Hamilton en el caso de ligaduras no
holónomas.

Para el caso de ligaduras no holónomas, las ecuaciones diferenciales son de la
forma

$$
\sum_{k=1}^n a_{lk} \, dq_k + a_{lt} \, dt = 0, \qquad l = 1, \ldots, p
$$

donde $a_{lk}$ y $a_{lt}$ son funciones solamente de $(q_1, q_2, \ldots, q_n,
t)$. Otra forma equivalente para la expresión anterior:

$$
\sum_{k=1}^n a_{lk} \dot{q}_k + a_{lt} = 0
$$

Usando el principio de Hamilton:

$$
\delta S = \int_{t_1}^{t_2} dt \sum_{k=1}^n \left[ \frac{\partial L}{\partial q_k} - \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} \right] \delta q_k = 0
$$

Para ligaduras holónomas, los $\delta q_k$ son independientes y arbitrarios.
Cuando las ligaduras son de la forma $\sum_{k=1}^n a_{lk} dq_k + a_{lt} dt = 0$,
entonces los $\delta q_k$ no son todos independientes entre sí porque están
limitados por las ligaduras.

Si el tiempo es fijo, se tiene

$$
\sum_{k=1}^n a_{lk} \delta q_k = 0, \qquad l = 1, \ldots, p
$$

donde $(n - p)$ variaciones de los $q_k$ son independientes entre sí.

Para resolver este problema Lagrange usó el método de multiplicadores:

$$
\sum_{l=1}^p \lambda_l \sum_{k=1}^n a_{lk} \delta q_k = 0
$$

Integrando:

$$
\int_{t_1}^{t_2} dt \sum_{l=1}^p \lambda_l \sum_{k=1}^n a_{lk} \delta q_k = 0 \tag{2}
$$

Notar que:

$$
\delta S = \int_{t_1}^{t_2} dt \sum_{k=1}^n \left[ \frac{\partial L}{\partial q_k} - \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} \right] \delta q_k = 0 \tag{3}
$$

Restando (2) de (3):

$$
\int_{t_1}^{t_2} dt \sum_{k=1}^n \left[ \frac{\partial L}{\partial q_k} - \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \sum_{l=1}^p \lambda_l a_{lk} \right] \delta q_k = 0
$$

donde los $\delta q_k$ siguen siendo dependientes: solo $(n - p)$ de ellos son
independientes, porque las $p$ relaciones $\sum_{k=1}^n a_{lk} \delta q_k = 0$
determinan los otros $p$. Entonces suponemos que $\delta q_1, \ldots, \delta
q_{n-p}$ son independientes y $\delta q_{n-p+1}, \ldots, \delta q_n$ son
determinados en función de los que son independientes.

Podemos escoger los $p$ multiplicadores de Lagrange de modo que se anule el
coeficiente de cada uno de los $p$ últimos $\delta q_k$:

$$
\frac{\partial L}{\partial q_k} - \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \sum_{l=1}^p \lambda_l a_{lk} = 0, \qquad k = n - p + 1, \ldots, n
$$

Entonces

$$
\int_{t_1}^{t_2} dt \sum_{k=1}^{n-p} \left[ \frac{\partial L}{\partial q_k} - \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \sum_{l=1}^p \lambda_l a_{lk} \right] \delta q_k = 0
$$

como $\delta q_1, \ldots, \delta q_{n-p}$ son independientes y arbitrarios,
entonces

$$
\frac{\partial L}{\partial q_k} - \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \sum_{l=1}^p \lambda_l a_{lk} = 0, \qquad k = 1, \ldots, n - p
$$

Entonces las ecuaciones de movimiento pueden ser escritas como

$$
\boxed{\frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \frac{\partial L}{\partial q_k} = \sum_{l=1}^p \lambda_l a_{lk}}, \qquad k = 1, \ldots, n \tag{4}
$$

la cual es la ecuación de movimiento para sistemas mecánicos sujetos a ligaduras
no holónomas lineales en las velocidades.

**Nota.**

- $L$ solo envuelve las fuerzas aplicadas o asociadas a fuerzas activas; no
  tiene nada que ver con las fuerzas de ligadura.
- Se tienen $p$ ecuaciones de ligadura $\sum_{k=1}^n a_{lk} \dot{q}_k + a_{lt} =
  0$ más $n$ ecuaciones de (4), que forman un conjunto de $(n + p)$ ecuaciones
  para $(n + p)$ incógnitas, que son las $n$ $q_k$ y los $p$ $\lambda_l$; se
  tiene igual número de ecuaciones y de incógnitas.

**Encontrando sentido a los multiplicadores de Lagrange.** Usando el principio
de D'Alembert:

$$
\frac{d}{dt} \frac{\partial T}{\partial \dot{q}_k} - \frac{\partial T}{\partial q_k} = Q_k
$$

donde $Q_k = -\dfrac{\partial U}{\partial q_k} + \dfrac{d}{dt} \dfrac{\partial
U}{\partial \dot{q}_k} + Q'_k$ y $Q'_k$ es la fuerza de ligadura. Si $L = T -
U$, entonces

$$
Q'_k = \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \frac{\partial L}{\partial q_k}
$$

Comparando con la ecuación de multiplicadores de Lagrange, notamos que

$$
Q'_k = \sum_{l=1}^p \lambda_l a_{lk}
$$

que son las fuerzas generalizadas de ligadura. Los multiplicadores de Lagrange
van a dar la información sobre las fuerzas de ligadura que actúan sobre el
sistema.

**Ejemplo.** Considerando un patín (una cuchilla que solo puede deslizar en la
dirección de su filo) sobre una superficie horizontal, donde

$$
\vec{v}_{CM} = \dot{x}\hat{x} + \dot{y}\hat{y}, \qquad \hat{u} \parallel \vec{v}_{CM}, \qquad \hat{u} = \cos\theta \hat{x} + \sin\theta \hat{y}
$$

Como $\hat{u} \parallel \vec{v}_{CM}$ entonces $\vec{v}_{CM} \times \hat{u} =
0$:

$$
\vec{v}_{CM} \times \hat{u} = \begin{vmatrix} \hat{i} & \hat{j} & \hat{k} \\ \dot{x} & \dot{y} & 0 \\ \cos\theta & \sin\theta & 0 \end{vmatrix} = (\dot{x}\sin\theta - \dot{y}\cos\theta)\hat{k} = 0
$$

Tenemos la ecuación de ligadura

$$
\dot{x}\sin\theta - \dot{y}\cos\theta = 0
$$

Si tenemos que $q_1 = x$, $q_2 = y$ y $q_3 = \theta$, usando $\sum_{k=1}^n
a_{lk}\dot{q}_k + a_{lt} = 0$, $l = 1, \ldots, p$, entonces

$$
a_{11} \underbrace{\dot{q}_1}_{\dot{x}} + a_{12} \underbrace{\dot{q}_2}_{\dot{y}} + a_{13} \underbrace{\dot{q}_3}_{\dot{\theta}} + a_{1t} = 0 \tag{5}
$$

Como tenemos una sola ecuación de ligadura, $l = 1$ y $p = 1$. Como el patín se
encuentra en el piso, $V = 0$ y

$$
L = T = \frac{m}{2} (\dot{x}^2 + \dot{y}^2) + \frac{I}{2} \dot{\theta}^2
$$

Comparando con la ecuación de ligadura:

$$
\dot{x}\sin\theta - \dot{y}\cos\theta = 0 \quad \Rightarrow \quad a_{11} = \sin\theta, \quad a_{12} = -\cos\theta, \quad a_{13} = a_{1t} = 0
$$

Reemplazando en la ecuación de multiplicadores de Lagrange:

- Para $k = 1$:

  $$
  \frac{d}{dt} \frac{\partial L}{\partial \dot{x}} - \frac{\partial L}{\partial x} = \lambda_1 a_{11} \quad \rightarrow \quad m\ddot{x} = \lambda_1 \sin\theta \tag{6}
  $$

- Para $k = 2$:

  $$
  \frac{d}{dt} \frac{\partial L}{\partial \dot{y}} - \frac{\partial L}{\partial y} = \lambda_1 a_{12} \quad \rightarrow \quad m\ddot{y} = -\lambda_1 \cos\theta \tag{7}
  $$

- Para $k = 3$:

  $$
  \frac{d}{dt} \frac{\partial L}{\partial \dot{\theta}} - \frac{\partial L}{\partial \theta} = \lambda_1 a_{13} \quad \rightarrow \quad I\ddot{\theta} = 0 \quad \rightarrow \quad \theta(t) = \theta_0 + \Omega t
  $$

De (6) ÷ (7):

$$
\frac{\ddot{x}}{\ddot{y}} = -\frac{\sin\theta}{\cos\theta} \quad \Rightarrow \quad \ddot{x}\cos\theta + \ddot{y}\sin\theta = 0 \tag{8}
$$

Pero por la ecuación de ligadura $\dot{x}\sin\theta - \dot{y}\cos\theta = 0$,
entonces $\dot{y} = \dot{x}\tan\theta$. Derivando:

$$
\ddot{y} = \ddot{x}\tan\theta + \dot{x}\dot{\theta}\sec^2\theta \tag{9}
$$

(9) en (8):

$$
\begin{aligned}
\ddot{x}\cos\theta + (\ddot{x}\tan\theta + \dot{x}\dot{\theta}\sec^2\theta)\sin\theta &= 0 \\
\frac{\ddot{x}}{\cos\theta} + \dot{x}\dot{\theta}\frac{\sin\theta}{\cos^2\theta} &= 0 \\
\frac{d}{dt} \left( \frac{\dot{x}}{\cos\theta} \right) = 0 \quad \rightarrow \quad \frac{\dot{x}}{\cos\theta} &= C \\
x = x_0 + \frac{C}{\Omega} \sin(\theta_0 + \Omega t)
\end{aligned}
$$

donde $\theta = \theta_0 + \Omega t$. Como $\dot{y} = \dot{x}\tan\theta$:

$$
y = y_0 - \frac{C}{\Omega} \cos(\theta_0 + \Omega t)
$$

Notamos que la trayectoria del patín es una circunferencia:

$$
(x - x_0)^2 + (y - y_0)^2 = \left( \frac{C}{\Omega} \right)^2
$$

Las fuerzas de ligadura serán $Q'_k = \sum_{l=1}^p \lambda_l a_{lk}$. Para
nuestro caso:

$$
\begin{aligned}
Q'_1 &= Q'_x = \lambda_1 a_{11} = m\ddot{x} = -mC\Omega \sin\theta \\
Q'_2 &= Q'_y = \lambda_1 a_{12} = m\ddot{y} = mC\Omega \cos\theta \\
Q'_3 &= Q'_\theta = \lambda_1 a_{13} = 0
\end{aligned}
$$

Notar que la fuerza

$$
\vec{F}' = (Q'_x, Q'_y) = (-mC\Omega \sin\theta, \; mC\Omega \cos\theta) = k'(-\sin\theta, \cos\theta)
$$

con $k' = mC\Omega$ es perpendicular al filo del patín, que apunta en la
dirección $(\cos\theta, \sin\theta)$. La ligadura solo ejerce fuerza en la
dirección en que el patín no puede deslizar.

## Ligaduras holónomas y los multiplicadores de Lagrange

Las ligaduras holónomas son de la forma

$$
f_l(q_1, \ldots, q_n, t) = 0, \qquad l = 1, \ldots, p
$$

Tomando la derivada:

$$
\sum_{k=1}^n \frac{\partial f_l}{\partial q_k} \dot{q}_k + \frac{\partial f_l}{\partial t} = 0, \qquad l = 1, \ldots, p
$$

Son de la forma $\sum_{k=1}^n a_{lk} \dot{q}_k + a_{lt} = 0$. Comparando tenemos

$$
a_{lk} = \frac{\partial f_l}{\partial q_k}, \qquad a_{lt} = \frac{\partial f_l}{\partial t}
$$

## Problemas resueltos

### Máquina de Atwood

Tenemos la energía cinética $T = \dfrac{1}{2}m_1\dot{x}^2 +
\dfrac{1}{2}m_2\dot{y}^2$ y la energía potencial $V = -m_1gx - m_2gy$. Entonces
el lagrangiano:

$$
L = T - V = \frac{1}{2}m_1\dot{x}^2 + \frac{1}{2}m_2\dot{y}^2 + m_1gx + m_2gy
$$

La ligadura es $x + y = \mathrm{cte}$. Sea

$$
f(x,y) = x + y \quad \rightarrow \quad \dot{x} + \dot{y} = 0 \tag{I}
$$

Notar que $\dfrac{\partial f}{\partial x} = 1$ y $\dfrac{\partial f}{\partial
y} = 1$.

Sea $q_1 = x$, $q_2 = y$. Usando $\dfrac{d}{dt}\dfrac{\partial L}{\partial
\dot{q}_k} - \dfrac{\partial L}{\partial q_k} = \lambda_l a_{lk}$ obtenemos

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{x}} - \frac{\partial L}{\partial x} = \lambda a_{11}, \qquad \frac{d}{dt} \frac{\partial L}{\partial \dot{y}} - \frac{\partial L}{\partial y} = \lambda a_{12} \tag{II}
$$

Por otro lado

$$
a_{11}\dot{q}_1 + a_{12}\dot{q}_2 + a_{1t} = 0 \quad \rightarrow \quad a_{11}\dot{x} + a_{12}\dot{y} + a_{1t} = 0
$$

Comparando tenemos $a_{11} = 1$, $a_{12} = 1$ y $a_{1t} = 0$. En (II):

$$
m_1 \ddot{x} - m_1 g = \lambda, \qquad m_2 \ddot{y} - m_2 g = \lambda \tag{III}
$$

Como $\dot{x} + \dot{y} = 0$, entonces $\ddot{x} = -\ddot{y}$. Resolviendo
(III):

$$
\ddot{x} = \frac{m_1 - m_2}{m_1 + m_2} g
$$

de donde

$$
\lambda = -\frac{2m_1 m_2}{m_1 + m_2} g \quad \rightarrow \quad \vec{F}_{vinc} = Q' = \lambda a_{11} \hat{x} = -\frac{2m_1 m_2}{m_1 + m_2} g \, \hat{x}
$$

La fuerza de ligadura es la tensión de la cuerda, con sentido opuesto al peso de
$m_1$ (que apunta hacia $+x$).

Por Newton:

$$
m_1 g - T = m_1 \ddot{x} \quad \rightarrow \quad T = m_1 (g - \ddot{x}) = m_1 \left( g - \frac{m_1 - m_2}{m_1 + m_2} g \right) = \frac{2m_1 m_2}{m_1 + m_2} g
$$

### Partícula que cae por un domo

Una partícula parte del reposo en la cima de un domo hemisférico de radio $a$ y
se desliza sobre su superficie. Encontrar la ecuación de movimiento y el ángulo
donde se despega de la superficie. El despegue es la pérdida de contacto, es
decir, el momento donde la fuerza de ligadura se anula; el movimiento circular
sugiere usar coordenadas polares $(r, \varphi)$, con $\varphi$ medido desde la
vertical.

Hallamos la energía cinética y potencial:

$$
T = \frac{1}{2}mv^2 = \frac{1}{2}m(\dot{r}^2 + r^2\dot{\varphi}^2), \qquad V = mgr\cos\varphi
$$

Entonces el lagrangiano

$$
L = T - V = \frac{1}{2}m(\dot{r}^2 + r^2\dot{\varphi}^2) - mgr\cos\varphi
$$

La ecuación de ligadura será $f(r, \varphi) = r - a = 0$. En la ecuación de
Lagrange:

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} - \frac{\partial L}{\partial q_k} = \sum_{l=1}^p \lambda_l a_{lk}, \qquad k = 1, \ldots, n, \quad \begin{cases} q_1 = r \\ q_2 = \varphi \end{cases}
$$

Como tenemos una ecuación de ligadura, $l = p = 1$:

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{r}} - \frac{\partial L}{\partial r} = \lambda a_{11}, \qquad \frac{d}{dt} \frac{\partial L}{\partial \dot{\varphi}} - \frac{\partial L}{\partial \varphi} = \lambda a_{12} \tag{IV}
$$

Ahora usando la condición de linealidad de la velocidad:

$$
a_{11}\dot{r} + a_{12}\dot{\varphi} + a_{1t} = 0 \tag{10}
$$

De la ecuación de ligadura $f(r, \varphi) = r - a = 0$, entonces

$$
\dot{r} = 0 \tag{11}
$$

#### Cálculo de $a_{11}$ y $a_{12}$

**Forma 1.** Comparando (10) y (11): $a_{11} = 1$, $a_{12} = 0$ y $a_{1t} = 0$.

**Forma 2.** Teniendo que $a_{lk} = \dfrac{\partial f_l}{\partial q_k}$ con
$f_l(r, \varphi) = r - a$, entonces

$$
a_{11} = \frac{\partial f_l}{\partial r} = 1, \qquad a_{12} = \frac{\partial f_l}{\partial \varphi} = 0
$$

En (IV):

$$
\frac{d}{dt} \frac{\partial L}{\partial \dot{r}} - \frac{\partial L}{\partial r} = \lambda, \qquad \frac{d}{dt} \frac{\partial L}{\partial \dot{\varphi}} - \frac{\partial L}{\partial \varphi} = 0
$$

Efectuando las operaciones se tiene

$$
\begin{aligned}
m\ddot{r} - mr\dot{\varphi}^2 + mg\cos\varphi &= \lambda \\
mr^2\ddot{\varphi} + 2mr\dot{r}\dot{\varphi} - mgr\sin\varphi &= 0
\end{aligned}
$$

Usando la condición $r = a$, entonces $\dot{r} = \ddot{r} = 0$, obtenemos:

$$
-ma\dot{\varphi}^2 + mg\cos\varphi = \lambda, \qquad ma^2\ddot{\varphi} - mga\sin\varphi = 0 \tag{V}
$$

De (V):

$$
\ddot{\varphi} = \frac{g}{a} \sin\varphi
$$

Haciendo $\ddot{\varphi} = \dfrac{d\dot{\varphi}}{dt} =
\dfrac{d\dot{\varphi}}{d\varphi}\dfrac{d\varphi}{dt} = \dot{\varphi}
\dfrac{d\dot{\varphi}}{d\varphi}$:

$$
\dot{\varphi} \frac{d\dot{\varphi}}{d\varphi} = \frac{g}{a} \sin\varphi \quad \rightarrow \quad \int_0^{\dot{\varphi}} \dot{\varphi}' \, d\dot{\varphi}' = \frac{g}{a} \int_0^\varphi \sin\varphi' \, d\varphi'
$$

donde los límites inferiores corresponden al reposo en la cima ($\varphi = 0$,
$\dot{\varphi} = 0$). Entonces

$$
\frac{\dot{\varphi}^2}{2} = \frac{g}{a} (1 - \cos\varphi)
$$

Despejando el tiempo:

$$
dt = \frac{d\varphi}{\sqrt{\frac{2g}{a}(1 - \cos\varphi)}} \quad \rightarrow \quad t = \int_0^\varphi \frac{d\varphi'}{\sqrt{\frac{2g}{a}(1 - \cos\varphi')}}
$$

Cerca de $\varphi = 0$ se tiene $1 - \cos\varphi \approx \varphi^2/2$ y el
integrando se comporta como $1/\varphi$, así que la integral diverge. La cima es
un equilibrio inestable: con reposo exacto la partícula nunca sale de ella. En
la práctica basta una perturbación pequeña, y la ecuación (V) describe el
movimiento a partir de ahí.

Usando la ecuación (V) para obtener $\lambda$:

$$
\lambda = mg\cos\varphi - ma\dot{\varphi}^2 = mg\cos\varphi - ma\left( \frac{2g}{a} - \frac{2g}{a}\cos\varphi \right) = mg(3\cos\varphi - 2)
$$

La fuerza de ligadura será

$$
F^{lig} = a_{11} \lambda = mg(3\cos\varphi - 2)
$$

haciendo $F^{lig} = 0$, entonces $3\cos\varphi - 2 = 0$ y

$$
\boxed{\varphi = \arccos \frac{2}{3}}
$$

## Propiedades de simetría y leyes de conservación

**Constante de movimiento:** son las cantidades conservadas; por definición es
una función de las coordenadas, velocidades generalizadas y el tiempo que
permanece constante en el tiempo. Las coordenadas o velocidades pueden cambiar
en el tiempo, pero la función de ellas no cambia:

$$
f(q_1, \ldots, q_n, \dot{q}_1, \ldots, \dot{q}_n, t) = \mathrm{cte} \quad \leftrightarrow \quad \frac{d}{dt} f(q_i, \dot{q}_i, t) = 0
$$

**Ejemplo.** Sea el oscilador $\ddot{x} + \omega^2 x = 0$ y la función $f(x,
\dot{x}, t) = \arctan\left( \dfrac{\omega x}{\dot{x}} \right) - \omega t$. Se
pretende saber si $f$ es una constante de movimiento. En el caso del oscilador
la derivada total será:

$$
\begin{aligned}
\frac{df}{dt} &= \frac{\partial f}{\partial x} \dot{x} + \frac{\partial f}{\partial \dot{x}} \ddot{x} + \frac{\partial f}{\partial t} \\
&= \frac{1}{1 + \frac{\omega^2 x^2}{\dot{x}^2}} \frac{\omega}{\dot{x}} \dot{x} + \frac{1}{1 + \frac{\omega^2 x^2}{\dot{x}^2}} \left( -\frac{\omega x}{\dot{x}^2} \right) \ddot{x} - \omega \\
&= \frac{\omega + \frac{\omega^3 x^2}{\dot{x}^2}}{1 + \frac{\omega^2 x^2}{\dot{x}^2}} - \omega = \frac{\omega \left( 1 + \frac{\omega^2 x^2}{\dot{x}^2} \right)}{1 + \frac{\omega^2 x^2}{\dot{x}^2}} - \omega \\
&= \omega - \omega = 0
\end{aligned}
$$

En el cálculo se usó $\ddot{x} = -\omega^2 x$. Por lo tanto $f(x, \dot{x}, t)$
es una constante de movimiento para el oscilador.

**Definición.** El momento conjugado $p_i$ a una coordenada $q_i$ es definido
por

$$
p_i = \frac{\partial L}{\partial \dot{q}_i}
$$

**Ejemplo.** Sea $L = \dfrac{m}{2}(\dot{x}^2 + \dot{y}^2 + \dot{z}^2) -
V(x,y,z)$. Entonces el componente del momento lineal será $p_x = \dfrac{\partial
L}{\partial \dot{x}} = m\dot{x}$.

**Ejemplo.** Sea $L = \dfrac{m}{2}(\dot{x}^2 + \dot{y}^2 + \dot{z}^2) -
e\varphi(\vec{r}, t) + \dfrac{e}{c}\vec{v} \cdot \vec{A}(\vec{r}, t)$. Luego:

$$
p_x = \frac{\partial L}{\partial \dot{x}} = m\dot{x} + \frac{e}{c} A_x
$$

**Definición.** Una coordenada $q_i$ es cíclica o ignorable si $\dot{q}_i$
aparece en la lagrangiana pero $q_i$ no aparece.

**Teorema.** Si $q_i$ es una coordenada cíclica de una lagrangiana, entonces su
momento conjugado $p_i$ es constante de movimiento.

**Demostración.** Tenemos

$$
\frac{d}{dt} \underbrace{\frac{\partial L}{\partial \dot{q}_i}}_{p_i} - \underbrace{\frac{\partial L}{\partial q_i}}_{0} = 0 \quad \rightarrow \quad \frac{dp_i}{dt} = 0 \quad \rightarrow \quad p_i = \mathrm{cte}
$$

**Ejemplo.** Una partícula en un campo central en coordenadas esféricas tendrá
la lagrangiana

$$
L = \frac{m}{2} (\dot{r}^2 + r^2\dot{\theta}^2 + r^2\sin^2\theta \, \dot{\varphi}^2) - V(r)
$$

donde $r$ y $\theta$ no son coordenadas cíclicas, pero $\varphi$ sí lo es.
Entonces

$$
p_\varphi = \frac{\partial L}{\partial \dot{\varphi}} = mr^2 \sin^2\theta \, \dot{\varphi} = \mathrm{cte}
$$

### Propiedades de simetría

Sea el lagrangiano

$$
L = T - V = \sum_{i=1}^N \frac{m_i}{2} \dot{\vec{r}}_i^2 - V(\vec{r}_1, \ldots, \vec{r}_N)
$$

haciendo una transformación infinitesimal $\vec{r}_i \rightarrow \vec{r}'_i =
\vec{r}_i + \delta \vec{r}_i$ y $\vec{v}_i \rightarrow \vec{v}'_i = \vec{v}_i +
\delta \vec{v}_i$.

Analizando $L$ con la transformación:

$$
\delta L = L(\vec{r}'_i, \vec{v}'_i, t) - L(\vec{r}_i, \vec{v}_i, t) = \sum_{i=1}^N \left( \frac{\partial L}{\partial \vec{r}_i} \cdot \delta \vec{r}_i + \frac{\partial L}{\partial \vec{v}_i} \cdot \delta \vec{v}_i \right)
$$

En coordenadas cartesianas:

$$
\frac{\partial L}{\partial \vec{r}_i} = \frac{\partial L}{\partial x_i} \hat{x} + \frac{\partial L}{\partial y_i} \hat{y} + \frac{\partial L}{\partial z_i} \hat{z}, \qquad \frac{\partial L}{\partial \vec{v}_i} = \frac{\partial L}{\partial v_{ix}} \hat{x} + \frac{\partial L}{\partial v_{iy}} \hat{y} + \frac{\partial L}{\partial v_{iz}} \hat{z}
$$

#### Traslación infinitesimal

$$
\vec{r}'_i = \vec{r}_i + \varepsilon \hat{n}, \qquad \dot{\vec{r}}'_i = \dot{\vec{r}}_i + \frac{d}{dt} (\varepsilon\hat{n}) \quad \rightarrow \quad \vec{v}'_i = \vec{v}_i
$$

En resumen, en una traslación infinitesimal:

$$
\begin{cases} \vec{r}'_i = \vec{r}_i + \varepsilon\hat{n} \\ \vec{v}'_i = \vec{v}_i \end{cases} \quad \delta \vec{r}_i = \varepsilon\hat{n}, \quad \delta \vec{v}_i = 0
$$

#### Rotación infinitesimal

Una rotación infinitesimal de ángulo $\delta\theta$ alrededor de un eje desplaza
la partícula $i$ sobre una circunferencia centrada en el eje. Si $\alpha$ es el
ángulo entre el eje y $\vec{r}_i$, el radio de la circunferencia es $r_i
\sin\alpha$ y

$$
\|\delta \vec{r}_i\| = r_i \sin\alpha \, \delta\theta
$$

En resumen, para una rotación infinitesimal:

$$
\delta \vec{r}_i = \delta\vec{\theta} \times \vec{r}_i, \qquad \delta \vec{v}_i = \delta\vec{\theta} \times \vec{v}_i
$$

**Teorema.** Si $L$ y las ligaduras son invariantes bajo traslaciones, entonces
el momento lineal total del sistema se conserva.

**Demostración.** Sea la lagrangiana modificada $\mathcal{L} = L + \sum_{l=1}^p
\lambda_l f_l$, la cual nos proporciona las ecuaciones correctas de movimiento,
donde $f_l$ son las ecuaciones de ligadura.

Como $L$ y las ligaduras $f_l$ son invariantes bajo la traslación,
$\delta\mathcal{L} = 0$. Entonces

$$
\delta\mathcal{L} = \sum_{i=1}^N \frac{\partial \mathcal{L}}{\partial \vec{r}_i} (\delta \vec{r}_i) = \sum_{i=1}^N \frac{\partial \mathcal{L}}{\partial \vec{r}_i} (\varepsilon\hat{n}) = 0
$$

esta ecuación es para ligaduras holónomas. Usando las ecuaciones de Lagrange:

$$
\frac{d}{dt} \frac{\partial \mathcal{L}}{\partial \dot{\vec{r}}_i} - \frac{\partial \mathcal{L}}{\partial \vec{r}_i} = 0
$$

Notar que $\dfrac{\partial \mathcal{L}}{\partial \dot{\vec{r}}_i} =
\dfrac{\partial L}{\partial \dot{\vec{r}}_i} = m\dot{\vec{r}}_i = \vec{p}_i$.
Entonces

$$
0 = \delta\mathcal{L} = (\varepsilon\hat{n}) \sum_{i=1}^N \frac{\partial \mathcal{L}}{\partial \vec{r}_i} = (\varepsilon\hat{n}) \sum_{i=1}^N \frac{d\vec{p}_i}{dt} = \sum_{i=1}^N \frac{d}{dt} (\varepsilon\hat{n} \cdot \vec{p}_i)
$$

Como $0 = \dfrac{d}{dt} \sum_i \vec{p}_i$, entonces $\vec{P} = \sum_i
\vec{p}_i = \mathrm{cte}$.

**Teorema.** Si $L$ y las ligaduras son invariantes bajo rotaciones arbitrarias,
entonces el momento angular total del sistema se conserva.

**Demostración.** Partiendo de

$$
\begin{aligned}
0 = \delta\mathcal{L} &= \sum_{i=1}^N \left[ \frac{\partial \mathcal{L}}{\partial \vec{r}_i} \cdot (\delta\vec{\theta} \times \vec{r}_i) + \frac{\partial \mathcal{L}}{\partial \vec{v}_i} \cdot (\delta\vec{\theta} \times \vec{v}_i) \right] \\
&= \sum_{i=1}^N \left[ \dot{\vec{p}}_i \cdot (\delta\vec{\theta} \times \vec{r}_i) + \vec{p}_i \cdot (\delta\vec{\theta} \times \vec{v}_i) \right]
\end{aligned}
$$

Usando la propiedad del triple producto escalar:

$$
\sum_{i=1}^N \left[ \delta\vec{\theta} \cdot (\vec{r}_i \times \dot{\vec{p}}_i) + \delta\vec{\theta} \cdot (\vec{v}_i \times \vec{p}_i) \right] = 0
$$

Factorizando $\delta\vec{\theta}$ y usando que $\vec{v}_i \times \vec{p}_i = 0$:

$$
\delta\vec{\theta} \cdot \sum_{i=1}^N \frac{d}{dt} (\vec{r}_i \times \vec{p}_i) = 0
$$

Como $\delta\vec{\theta}$ es arbitrario:

$$
\frac{d}{dt} \sum_{i=1}^N \underbrace{(\vec{r}_i \times \vec{p}_i)}_{\vec{L}_i} = \frac{d}{dt} \vec{L} = 0 \quad \Rightarrow \quad \vec{L} = \mathrm{cte}
$$

**Nota.**

- La conservación del momento lineal total indica la homogeneidad del espacio o
  sistema.
- La conservación del momento angular total indica la isotropía del espacio.
- La lagrangiana que describe sistemas aislados debe ser invariante ante
  traslaciones y rotaciones.

### Conservación de la energía

**Teorema.** Sean $q_1, \ldots, q_n$ coordenadas generalizadas y $L(q, \dot{q},
t)$ una lagrangiana. Si $L$ no depende explícitamente del tiempo, la cantidad

$$
h = \sum_{k=1}^n \dot{q}_k \frac{\partial L}{\partial \dot{q}_k} - L
$$

es una constante de movimiento.

**Demostración.**

$$
\frac{dh}{dt} = \sum_{k=1}^n \left[ \ddot{q}_k \frac{\partial L}{\partial \dot{q}_k} + \dot{q}_k \frac{d}{dt} \frac{\partial L}{\partial \dot{q}_k} \right] - \sum_{k=1}^n \left( \frac{\partial L}{\partial q_k} \dot{q}_k + \frac{\partial L}{\partial \dot{q}_k} \ddot{q}_k + \frac{\partial L}{\partial t} \right)
$$

Por las ecuaciones de Lagrange tenemos $\dfrac{d}{dt}\dfrac{\partial L}{\partial
\dot{q}_k} = \dfrac{\partial L}{\partial q_k}$, por tanto

$$
\frac{dh}{dt} = -\frac{\partial L}{\partial t} = 0 \quad \rightarrow \quad h = \mathrm{cte}
$$

La constante de movimiento $h$ es conocida como integral de Jacobi. Veamos en
qué circunstancias se puede garantizar que $h$ es la energía total del sistema.

#### Energía cinética

Tenemos que la energía cinética está definida como $T = \dfrac{1}{2}\sum_{i=1}^N
m_i v_i^2$, donde

$$
\vec{v}_i = \frac{d\vec{r}_i}{dt} = \sum_{k=1}^n \frac{\partial \vec{r}_i}{\partial q_k} \dot{q}_k + \frac{\partial \vec{r}_i}{\partial t}
$$

entonces

$$
T = \frac{1}{2} \sum_{i=1}^N m_i \left( \sum_{k=1}^n \frac{\partial \vec{r}_i}{\partial q_k} \dot{q}_k + \frac{\partial \vec{r}_i}{\partial t} \right) \cdot \left( \sum_{l=1}^n \frac{\partial \vec{r}_i}{\partial q_l} \dot{q}_l + \frac{\partial \vec{r}_i}{\partial t} \right)
$$

Se puede escribir de la forma

$$
T = M_0 + \sum_{k=1}^n M_k \dot{q}_k + \frac{1}{2} \sum_{k,l=1}^n M_{kl} \dot{q}_k \dot{q}_l
$$

donde $M_0$ no depende de la velocidad, $M_k$ es de primer grado en velocidades
y $M_{kl}$ es el término que depende del cuadrado de las velocidades.

Como $L = T - V$ y $V$ no depende de $\dot{q}_k$, entonces

$$
h = \sum_k \dot{q}_k \frac{\partial L}{\partial \dot{q}_k} - L = \sum_k \dot{q}_k \frac{\partial T}{\partial \dot{q}_k} - (T - V)
$$

Suponiendo que las ligaduras no dependen explícitamente del tiempo, $\vec{r}_i =
\vec{r}_i(q_k)$, entonces $\dfrac{\partial \vec{r}_i}{\partial t} = 0$ y

$$
T = \frac{1}{2} \sum_{k,l=1}^n M_{kl} \dot{q}_l \dot{q}_k
$$

#### Función homogénea de grado p

Sea $f(x_1, \ldots, x_n)$; multiplicamos cada variable por $\lambda$:

$$
f(\lambda x_1, \ldots, \lambda x_n) = \lambda^p f(x_1, \ldots, x_n), \quad \forall \lambda > 0
$$

entonces $f$ es una función homogénea de grado $p$.

#### Teorema de Euler de las funciones homogéneas

La función $f$ es homogénea de grado $p$ si y solamente si

$$
\sum_{k=1}^n x_k \frac{\partial f}{\partial x_k} = pf
$$

Aplicando a la energía cinética $T$:

$$
T(\lambda\dot{q}_1, \ldots, \lambda\dot{q}_n) = \frac{1}{2} \sum_{k,l=1}^n M_{kl} (\lambda\dot{q}_k)(\lambda\dot{q}_l) = \lambda^2 T(\dot{q}_1, \ldots, \dot{q}_n)
$$

donde $T$ es una función homogénea de grado 2. Utilizando el teorema de Euler:

$$
\sum_{k=1}^n \dot{q}_k \frac{\partial T}{\partial \dot{q}_k} = 2T
$$

pero

$$
h = \sum_{k=1}^n \dot{q}_k \frac{\partial L}{\partial \dot{q}_k} - L = 2T - (T - V) = T + V = E
$$

la energía total.

**Conclusión.** Si la lagrangiana no depende explícitamente del tiempo, en un
desplazamiento temporal el lagrangiano no cambia: es invariante ante
traslaciones temporales. Por tanto el teorema de conservación de la energía es
visto como consecuencia de la homogeneidad del tiempo.

#### Teorema de Noether

Relaciona propiedades de simetría con leyes de conservación, suponiendo que un
sistema es descrito por la lagrangiana $L(q, \dot{q}, t)$:

$$
S = \int_{t_1}^{t_2} L(q, \dot{q}, t) \, dt
$$

Considerando una transformación infinitesimal

$$
t \rightarrow t' = t + \varepsilon X(q, t), \qquad q_i(t) \rightarrow q'_i(t') = q_i(t) + \varepsilon \psi_i(q, t)
$$

El teorema de Noether afirma que: suponiendo que la acción $S$ es invariante
bajo las transformaciones $t \rightarrow t'$ y $q_i \rightarrow q'_i$, entonces
existe una cantidad conservada asociada a dicha invariancia de la acción.

$$
\Delta S = \int_{t'_1}^{t'_2} L\left( q'(t'), \frac{dq'(t')}{dt'}, t' \right) dt'
$$

Si $\Delta S = 0$, entonces la cantidad

$$
C = \sum_{i=1}^n \frac{\partial L}{\partial \dot{q}_i} (\dot{q}_i X - \psi_i) - LX
$$

es conservada, es decir, es una constante de movimiento.

**Demostración.** Partiendo de $t' = t + \varepsilon X(q,t)$:

$$
\frac{dt'}{dt} = 1 + \varepsilon \dot{X} \quad \Rightarrow \quad \frac{dt}{dt'} = (1 + \varepsilon \dot{X})^{-1} = 1 - \varepsilon \dot{X}
$$

Por tanto

$$
\frac{dq'_i(t')}{dt'} = \frac{dq'_i(t')}{dt} \frac{dt}{dt'} = (\dot{q}_i + \varepsilon \dot{\psi}_i)(1 - \varepsilon \dot{X}) = \dot{q}_i + \varepsilon \xi_i
$$

donde $\xi_i = \dot{\psi}_i - \dot{q}_i \dot{X}$, entonces

$$
\Delta S = \int_{t_1}^{t_2} L(q + \varepsilon\psi, \dot{q} + \varepsilon\xi, t + \varepsilon X) \, dt - \int_{t_1}^{t_2} L(q, \dot{q}, t) \, dt
$$

Expandiendo por Taylor hasta el primer orden y conservando solo términos de
primer orden en $\varepsilon$:

$$
\Delta S = \varepsilon \int_{t_1}^{t_2} \left[ \sum_{i=1}^n \left( \frac{\partial L}{\partial q_i} \psi_i + \frac{\partial L}{\partial \dot{q}_i} \xi_i \right) + \frac{\partial L}{\partial t} X + L\dot{X} \right] dt = 0
$$

Si $\Delta S = 0$ para $\varepsilon$ y límites $t_1$, $t_2$ arbitrarios, el
integrando se anula:

$$
\sum_{i=1}^n \left[ \frac{\partial L}{\partial q_i} \psi_i + \frac{\partial L}{\partial \dot{q}_i} (\dot{\psi}_i - \dot{q}_i \dot{X}) \right] + \frac{\partial L}{\partial t} X + L\dot{X} = 0
$$

Usando Lagrange, $\dfrac{d}{dt}\dfrac{\partial L}{\partial \dot{q}_i} =
\dfrac{\partial L}{\partial q_i}$:

$$
\sum_{i=1}^n \left[ \frac{d}{dt} \left( \frac{\partial L}{\partial \dot{q}_i} \right) \psi_i + \frac{\partial L}{\partial \dot{q}_i} \dot{\psi}_i \right] - \left( \sum_{i=1}^n \dot{q}_i \frac{\partial L}{\partial \dot{q}_i} - L \right) \dot{X} + \frac{\partial L}{\partial t} X = 0
$$

donde $h = \sum_{i=1}^n \dot{q}_i \dfrac{\partial L}{\partial \dot{q}_i} - L$ y
$-\dfrac{dh}{dt} = \dfrac{\partial L}{\partial t}$, por tanto

$$
\frac{d}{dt} \left[ \sum_{i=1}^n \frac{\partial L}{\partial \dot{q}_i} \psi_i - hX \right] = 0
$$

de donde

$$
hX - \sum_{i=1}^n \frac{\partial L}{\partial \dot{q}_i} \psi_i = C \quad \rightarrow \quad \sum_{i=1}^n \frac{\partial L}{\partial \dot{q}_i} (\dot{q}_i X - \psi_i) - LX = \mathrm{cte}
$$

**Ejemplo.** Recordando la transformación temporal $t' = t + \varepsilon$ y
$q'_i(t') = q_i(t)$, entonces $X = 1$ y $\psi_i = 0$, y la cantidad conservada
es $h$: la energía.

**Ejemplo.** Oscilador armónico amortiguado $\ddot{x} + \gamma\dot{x} + \omega^2
x = 0$. Un lagrangiano que da esta ecuación es:

$$
L = e^{\gamma t} \left( \frac{m\dot{x}^2}{2} - \frac{m\omega^2}{2} x^2 \right) \quad \rightarrow \quad e^{\gamma t} (m\ddot{x} + m\gamma\dot{x} + m\omega^2 x) = 0
$$

entonces

$$
S = \int_{t_1}^{t_2} e^{\gamma t} \left( \frac{m\dot{x}^2}{2} - \frac{m\omega^2}{2} x^2 \right) dt
$$

Por inspección, notamos que la acción es invariante sobre una transformación
finita. Haciendo

$$
t = t' + \alpha, \qquad x'(t') = e^{-\gamma\alpha/2} x(t)
$$

entonces

$$
\begin{aligned}
S' &= \int_{t'_1}^{t'_2} e^{\gamma t'} \left( \frac{m}{2} \left( \frac{dx'(t')}{dt'} \right)^2 - \frac{m\omega^2}{2} x'^2(t') \right) dt' \\
S' &= \int_{t_1}^{t_2} e^{\gamma t} e^{\gamma\alpha} \left( \frac{m}{2} e^{-\gamma\alpha} \dot{x}^2 - \frac{m\omega^2}{2} e^{-\gamma\alpha} x^2 \right) dt = S
\end{aligned}
$$

Suponiendo $\alpha = \varepsilon$ infinitesimal:

$$
t' = t + \varepsilon, \qquad x'(t') = e^{-\gamma\varepsilon/2} x(t) = \left( 1 - \frac{\gamma\varepsilon}{2} \right) x = x - \frac{\gamma\varepsilon}{2} x
$$

Luego $X = 1$ y $\psi = -\dfrac{\gamma}{2}x$. Por tanto la cantidad conservada
asociada es

$$
\frac{\partial L}{\partial \dot{x}} \left( \dot{x} X - \psi \right) - LX = C \quad \rightarrow \quad \frac{\partial L}{\partial \dot{x}} \left( \dot{x} + \frac{\gamma}{2} x \right) - L = C
$$

entonces

$$
e^{\gamma t} m\dot{x} \left( \dot{x} + \frac{\gamma}{2} x \right) - e^{\gamma t} \left( \frac{m\dot{x}^2}{2} - \frac{m\omega^2}{2} x^2 \right) = C
$$

$$
e^{\gamma t} \left( \frac{m\dot{x}^2}{2} + \frac{m\omega^2}{2} x^2 + \frac{m\gamma}{2} x\dot{x} \right) = C
$$

## Problemas

1. Halle los extremales del funcional $J = \displaystyle\int_{x_1}^{x_2} (y'^2 +
   y^2 + 2ye^x) \, dx$.

   **Solución.** Con $f = y'^2 + y^2 + 2ye^x$, la ecuación de Euler
   $\dfrac{\partial f}{\partial y} - \dfrac{d}{dx}\dfrac{\partial f}{\partial
   y'} = 0$ da

   $$
   2y + 2e^x - 2y'' = 0 \quad \rightarrow \quad y'' - y = e^x
   $$

   La solución general es

   $$
   y = c_1 e^x + c_2 e^{-x} + \frac{1}{2} x e^x
   $$

2. Halle la extremal del funcional $J = \displaystyle\int_1^2 \dfrac{y'^2}{4x}
   \, dx$ con $y(1) = 5$ e $y(2) = 11$. ¿Es un máximo o un mínimo?

   **Solución.** Con $f = \dfrac{y'^2}{4x}$, la ecuación de Euler da

   $$
   \frac{d}{dx}\left( \frac{y'}{2x} \right) = 0 \quad \rightarrow \quad y' = c_1 x \quad \rightarrow \quad y = \frac{c_1}{2} x^2 + c_2
   $$

   Las condiciones de frontera dan $c_1 = 4$ y $c_2 = 3$, es decir,

   $$
   y = 2x^2 + 3
   $$

   Como $f_{y'y'} = \dfrac{1}{2x} > 0$ en $[1, 2]$, la extremal es un mínimo.

3. (a) Halle el extremal del funcional $J = \displaystyle\int_1^2 (y' + y)^2 \,
   dx$ bajo la condición de frontera $y(1) = 1$ y $y(2) = 0$. (b) Demuestre la
   invariancia de la ecuación de Euler frente a cambios de coordenadas.

4. Halle la ecuación de Euler-Lagrange para el funcional de orden superior
   $J[y(x)] = \displaystyle\int_a^b f(x, y(x), y'(x), y''(x)) \, dx$ con las
   condiciones de frontera $y(a) = A$, $y(b) = B$, $y'(a) = A'$ e $y'(b) = B'$.

5. Problema de Kelvin: suponga que en el plano $XOY$ está distribuida una masa
   de densidad continua $\mu(x,y)$ y que se tiene en el plano una curva $\Gamma$
   suave a trozos y dos puntos $P_1$ y $P_2$ sobre la misma. Entre todas las
   curvas $C$ de longitud fija $L$ que unen estos puntos, halle la que,
   conjuntamente con el arco $P_1P_2$ de la curva $\Gamma$, forme un recinto $D$
   de masa máxima. Los puntos $P_1$ y $P_2$ pueden coincidir.

6. (a) Una partícula se mueve a lo largo de una hélice dada por las ecuaciones
   $\rho = az$ y $\varphi = -bz$ ($a$ y $b$ son constantes) en un campo
   gravitatorio con aceleración de magnitud $g$. Demuestre que la ecuación de
   movimiento está dada por

   $$
   (a^2b^2z^2 + a^2 + 1)\ddot{z} + a^2b^2z\dot{z}^2 + g = 0
   $$

   (b) El lagrangiano de un sistema viene dado por

   $$
   L = \frac{1}{2}m(a\dot{x}^2 + 2b\dot{x}\dot{y} + c\dot{y}^2) - \frac{1}{2}(ax^2 + 2bxy + cy^2)
   $$

   donde $a$, $b$ y $c$ son constantes tales que $ac \neq b^2$. Calcule y
   resuelva las ecuaciones de movimiento. ¿Qué sistema describe $L$? ¿Qué tiene
   de especial la situación $ac = b^2$?

7. Halle las ecuaciones de movimiento para los siguientes lagrangianos:

   - $L(x, \dot{x}) = e^{x^2 - \dot{x}} + 2\dot{x} e^{-x^2}
     \displaystyle\int_0^{\dot{x}} e^{-y^2} dy$
   - $L(x, \dot{x}, t) = \dfrac{1}{2}m(\dot{x}^2 - \omega^2x^2)e^{\gamma t}$,
     donde $\omega$ y $\gamma$ son constantes positivas.

8. Encuentre la ecuación de movimiento de un péndulo paramétrico de masa $m$
   cuya longitud se hace variar de la forma $l = l_0(1 + b\sin\omega t)$.

9. El lagrangiano de un sistema esclerónomo con tres grados de libertad viene
   dado por

   $$
   L = \frac{1}{2}m\left( \dot{r}^2 + r^2\dot{\theta}^2 + (a - r)^2\dot{\varphi}^2 \right)
   $$

   en coordenadas esféricas, donde $m$ es la masa de la partícula y $a > 0$. (a)
   Obtenga las ecuaciones de movimiento. (b) ¿Es posible resolver las ecuaciones
   de movimiento? Si es posible, demuestre que son integrables.

10. Un péndulo compuesto está formado por una varilla de masa despreciable y
    longitud $l$, con un extremo fijo y el otro conectado al punto medio de una
    segunda varilla de masa despreciable y longitud $a$ ($a < l$), en cuyos
    extremos hay dos masas $m_1$ y $m_2$. Las varillas pueden rotar sin fricción
    en un mismo plano vertical. Encuentre las ecuaciones de movimiento de este
    sistema.

11. La energía cinética de un sistema dinámico es $T = \dfrac{1}{2}(q_1^2 +
    q_2^2)(\dot{q}_1^2 + \dot{q}_2^2)$ y la energía potencial es $V =
    \dfrac{1}{q_1^2 + q_2^2}$. Demuestre que la relación entre $q_1$ y $q_2$ es

$$
a^2q_1^2 + b^2q_2^2 + 2abq_1q_2\cos\gamma = \sin^2\gamma
$$

donde $a$, $b$, $\gamma$ son constantes de integración.
