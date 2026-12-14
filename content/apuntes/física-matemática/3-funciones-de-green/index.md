---
title: "Funciones de Green"
description:
  "Las tres fórmulas de Green, la solución fundamental de la ecuación de
  Laplace, la función de Green y el método de las imágenes en el semiplano y el
  semiespacio."
lead:
  "Las tres fórmulas de Green, la solución fundamental de la ecuación de
  Laplace, la función de Green y el método de las imágenes en el semiplano y el
  semiespacio."
date: 2026-12-14T00:00:00-05:00
draft: false
weight: 30
contributors: ["richard-avalos"]
types: ["matemática"]
---

## Ecuaciones del tipo elíptico

Sabemos que la ecuación

$$
\sum_{i,j = 1}^N a_{ij} \frac{\partial^2 u}{\partial x_i \partial x_j} + \sum_{i = 1}^N b_i \frac{\partial u}{\partial x_i} + c u = -f
$$

es, en el punto $M(x_1^0, \ldots, x_N^0)$, una ecuación del tipo elíptico si, en
este punto, la forma cuadrática

$$
\sum_{i,j = 1}^N a_{ij}(x_1^0, \ldots, x_N^0) \xi_i \xi_j
$$

tiene signo definido. La ecuación elíptica más simple es la ecuación de Laplace:

$$
\nabla^2 u = \frac{\partial^2 u}{\partial x^2} + \frac{\partial^2 u}{\partial y^2} + \frac{\partial^2 u}{\partial z^2} = 0
$$

**Definición.** Una función $u(M)$ de clase $C^2(\Omega)$ que satisface la
ecuación de Laplace en $\Omega$ se denomina **armónica**.

**Ejemplo.** En coordenadas esféricas:

$$
\nabla^2 = \frac{1}{r^2} \frac{\partial}{\partial r} \left( r^2 \frac{\partial}{\partial r} \right) + \frac{1}{r^2} \left( \frac{1}{\sin\theta} \frac{\partial}{\partial \theta} \left( \sin\theta \frac{\partial}{\partial \theta} \right) + \frac{1}{\sin^2\theta} \frac{\partial^2}{\partial \varphi^2} \right)
$$

Si $u = u(r)$, entonces:

$$
\nabla^2 u = \frac{1}{r^2} \frac{\partial}{\partial r} \left( r^2 \frac{\partial u}{\partial r} \right) = 0 \quad \rightarrow \quad r^2 \frac{\partial u}{\partial r} = C_1 \quad \rightarrow \quad \frac{\partial u}{\partial r} = \frac{C_1}{r^2} \quad \rightarrow \quad u(r) = -\frac{C_1}{r} + C_2
$$

## Fórmulas de Green

Dadas las condiciones para que se cumpla la fórmula de Gauss:

$$
\int_{\Omega} \operatorname{div} \vec{A} \, dV = \oint_{\partial \Omega} \vec{n} \cdot \vec{A} \, d\sigma \tag{1}
$$

y que en $\Omega$ están definidas las funciones $u$, $v$ tales que $u, v \in
C^{(1)}(\bar{\Omega}) \cap C^{(2)}(\Omega)$. Además se tiene el operador
diferencial

$$
\mathcal{L} u = \operatorname{div}(k \nabla u) - q u
$$

donde $k, q \in C(\bar{\Omega})$.

Veamos la integral

$$
\int_{\Omega} v \mathcal{L} u \, dV = \int_{\Omega} v \operatorname{div}(k \nabla u) \, dV - \int_{\Omega} q v u \, dV
$$

Considerando que

$$
v \operatorname{div}(k \nabla u) = \operatorname{div}(v k \nabla u) - k \nabla u \cdot \nabla v
$$

obtenemos la **primera fórmula de Green**, utilizando la ecuación (1):

$$
\int_{\Omega} v \mathcal{L} u \, dV = \oint_{\partial \Omega} k v \frac{\partial u}{\partial n} \, d\sigma - \int_{\Omega} (k \nabla u \cdot \nabla v + q v u) \, dV \tag{2}
$$

En (2), si reemplazamos $u$ por $v$ y $v$ por $u$, entonces:

$$
\int_{\Omega} u \mathcal{L} v \, dV = \oint_{\partial \Omega} k u \frac{\partial v}{\partial n} \, d\sigma - \int_{\Omega} (k \nabla u \cdot \nabla v + q v u) \, dV \tag{3}
$$

Restamos la ecuación (3) de la (2) para obtener la **segunda fórmula de Green**:

$$
\int_{\Omega} (v \mathcal{L} u - u \mathcal{L} v) \, dV = \oint_{\partial \Omega} k \left( v \frac{\partial u}{\partial n} - u \frac{\partial v}{\partial n} \right) d\sigma
$$

Para el operador de Laplace, cuando $k = 1$ y $q = 0$ tendremos lo siguiente:

$$
\int_{\Omega} v \nabla^2 u \, dV = \oint_{\partial \Omega} v \frac{\partial u}{\partial n} \, d\sigma - \int_{\Omega} \nabla u \cdot \nabla v \, dV
$$

$$
\int_{\Omega} (v \nabla^2 u - u \nabla^2 v) \, dV = \oint_{\partial \Omega} \left( v \frac{\partial u}{\partial n} - u \frac{\partial v}{\partial n} \right) d\sigma
$$

## Solución fundamental de la ecuación de Laplace

**Definición.** Se denomina solución fundamental de la ecuación de Laplace en
$\mathbb{R}^n$ a la función radial $E(x, \xi)$ que cumple $\nabla^2 E =
\delta(x, \xi)$:

$$
E(x, \xi) = \begin{cases} \dfrac{1}{2\pi} \ln \|\xi - x\| & n = 2 \\ -\dfrac{1}{\omega_n (n - 2) \|\xi - x\|^{n-2}} & n \geq 3 \end{cases}
$$

donde $\omega_n$ es el área de la esfera unidad de $\mathbb{R}^n$. En todo el
capítulo se usa la convención $\nabla^2 E = \delta$, de modo que $E$ es negativa
para $n = 3$.

### Tercera fórmula de Green

La solución fundamental de la ecuación de Laplace para $n = 3$, en el punto
$M_0$, es

$$
v(M, M_0) = -\frac{1}{4\pi R_{M M_0}}
$$

Consideremos que $M_0$ es un punto interior de $\Omega$:

- $\Sigma_\varepsilon$ es la esfera de radio $\varepsilon$ con centro en $M_0$.
- $K_\varepsilon^{M_0}$ es una bola con frontera $\Sigma_\varepsilon$.

En $\Omega \setminus K_\varepsilon^{M_0}$ la función $v$ es armónica. Aplicamos
la segunda fórmula de Green para $u \in C^{(2)}(\Omega) \cap
C^{(1)}(\bar{\Omega})$ y la función $v(M, M_0)$:

$$
\int_{\Omega \setminus K_\varepsilon^{M_0}} v \nabla^2 u \, dV = \oint_{\partial \Omega} \left( v \frac{\partial u}{\partial n} - u \frac{\partial v}{\partial n} \right) d\sigma - \oint_{\Sigma_\varepsilon} \left( v \frac{\partial u}{\partial n} - u \frac{\partial v}{\partial n} \right) d\sigma
$$

En $\Sigma_\varepsilon$, con $\vec{n}$ radial y saliente de la bola (la normal
exterior de la región es $-\vec{n}$, de ahí el signo menos):

$$
v|_{\Sigma_\varepsilon} = -\frac{1}{4\pi\varepsilon}, \qquad \left. \frac{\partial v}{\partial n} \right|_{\Sigma_\varepsilon} = \left. \frac{\partial}{\partial r} \left( -\frac{1}{4\pi r} \right) \right|_{r = \varepsilon} = \frac{1}{4\pi\varepsilon^2}
$$

Utilizando el teorema del valor medio para integrales, con $M^*, M^{**} \in
\Sigma_\varepsilon$, obtenemos

$$
\begin{aligned}
\oint_{\Sigma_\varepsilon} \left( v \frac{\partial u}{\partial n} - u \frac{\partial v}{\partial n} \right) d\sigma &= -\frac{1}{4\pi\varepsilon} \frac{\partial u}{\partial n}(M^*) \, 4\pi\varepsilon^2 - \frac{1}{4\pi\varepsilon^2} u(M^{**}) \, 4\pi\varepsilon^2 \\
&= -\varepsilon \frac{\partial u}{\partial n}(M^*) - u(M^{**})
\end{aligned}
$$

Hacemos $\varepsilon \rightarrow 0$. La derivada de $u$ está acotada y $v$ es
integrable, así que

$$
\int_{\Omega} v \nabla^2 u \, dV = \oint_{\partial \Omega} \left( v \frac{\partial u}{\partial n} - u \frac{\partial v}{\partial n} \right) d\sigma + u(M_0), \qquad M_0 \in \Omega
$$

Por lo tanto, obtenemos la **tercera fórmula de Green**:

$$
u(M_0) = \frac{1}{4\pi} \oint_{\partial \Omega} \left( \frac{1}{R_{M M_0}} \frac{\partial u}{\partial n} - u \frac{\partial}{\partial n} \frac{1}{R_{M M_0}} \right) d\sigma - \frac{1}{4\pi} \int_{\Omega} \frac{\nabla^2 u}{R_{M M_0}} \, dV, \qquad M_0 \in \Omega
$$

Si $M_0 \notin \bar{\Omega}$, la misma expresión vale $0$. Si $M_0 \in \partial
\Omega$ y la frontera es suave en $M_0$, vale $u(M_0)/2$. Por lo tanto:

$$
\frac{1}{4\pi} \oint_{\partial \Omega} \left( \frac{1}{R} \frac{\partial u}{\partial n} - u \frac{\partial}{\partial n} \frac{1}{R} \right) d\sigma - \frac{1}{4\pi} \int_{\Omega} \frac{\nabla^2 u}{R} \, dV = \begin{cases} u(M_0) & M_0 \in \Omega \\ \dfrac{u(M_0)}{2} & M_0 \in \partial \Omega \\ 0 & M_0 \notin \bar{\Omega} \end{cases}
$$

Para el caso bidimensional, con $E = \dfrac{1}{2\pi} \ln R = -\dfrac{1}{2\pi}
\ln \dfrac{1}{R}$, el mismo cálculo da:

$$
\frac{1}{2\pi} \oint_{\partial \Omega} \left( \ln \frac{1}{R} \frac{\partial u}{\partial n} - u \frac{\partial}{\partial n} \ln \frac{1}{R} \right) d\sigma - \frac{1}{2\pi} \int_{\Omega} \nabla^2 u \ln \frac{1}{R} \, dA = \begin{cases} u(M_0) & M_0 \in \Omega \\ \dfrac{u(M_0)}{2} & M_0 \in \partial \Omega \\ 0 & M_0 \notin \bar{\Omega} \end{cases}
$$

Se puede generalizar para $\mathcal{L} u = \operatorname{div}(k \nabla u) - qu$
si hallamos la solución fundamental del operador $\mathcal{L}$, resolviendo la
ecuación

$$
\mathcal{L} E = \delta(M, M_0)
$$

## Principales propiedades de las funciones armónicas

- Si $u$ es armónica en $\Omega$:

  $$
  \oint_{\partial \Omega} \frac{\partial u}{\partial n} \, d\sigma = 0
  $$

  la cual se conoce como la fórmula de Gauss para las funciones armónicas.
  Tomamos en la primera fórmula de Green $v = 1$, entonces

  $$
  \int_{\Omega} \nabla^2 u \, dV = \oint_{\partial \Omega} \frac{\partial u}{\partial n} \, d\sigma
  $$

  Si $\nabla^2 u = -f(M)$, entonces

  $$
  \oint_{\partial \Omega} \frac{\partial u}{\partial n} \, d\sigma = -\int_{\Omega} f(M) \, dV
  $$

- **Teorema del valor medio.** Sea $u(M)$ armónica en $\Omega$ y
  $\bar{K}_a^{M_0} \subset \Omega$, entonces

  $$
  u(M_0) = \frac{1}{4\pi a^2} \oint_{\Sigma_a} u(M) \, d\sigma
  $$

  **Prueba.** Usemos la tercera fórmula de Green en la bola $K_a^{M_0}$, con
  $\nabla^2 u = 0$:

  $$
  u(M_0) = \frac{1}{4\pi} \oint_{\Sigma_a} \left( \frac{1}{R} \frac{\partial u}{\partial n} - u \frac{\partial}{\partial n} \frac{1}{R} \right) d\sigma
  $$

  Dado que

  $$
  \left. \frac{1}{R_{M M_0}} \right|_{M \in \Sigma_a} = \frac{1}{a}, \qquad \left. \frac{\partial}{\partial n} \frac{1}{R_{M M_0}} \right|_{\Sigma_a} = \left. \frac{\partial}{\partial r} \frac{1}{r} \right|_{r = a} = -\frac{1}{a^2}
  $$

  y que, por la fórmula de Gauss para las funciones armónicas, $\oint_{\Sigma_a}
  \partial u / \partial n \, d\sigma = 0$, obtenemos

  $$
  u(M_0) = \frac{1}{4\pi a^2} \oint_{\Sigma_a} u(M) \, d\sigma
  $$

- Una función armónica en $\Omega$ tiene, dentro de $\Omega$, derivadas de todos
  los órdenes.

- **Principio del máximo.** Una función armónica en la región $\Omega$ (abierta
  y conexa), continua en $\bar{\Omega}$, alcanza sus valores máximos y mínimos
  en la frontera $\partial \Omega$ de la región $\Omega$.

  **Prueba.** Sea $u_0 = \max_{\bar{\Omega}} u(M) = u(M_0) \geq u(M)$ con $M_0
  \in \Omega$. Para $\rho$ pequeño:

  $$
  \begin{aligned}
  u(M_0) &= \frac{1}{4\pi\rho^2} \oint_{\Sigma_\rho^{M_0}} u(p) \, d\sigma \leq \frac{1}{4\pi\rho^2} \oint_{\Sigma_\rho^{M_0}} u(M_0) \, d\sigma \\
  &= u(M_0) \frac{1}{4\pi\rho^2} \oint_{\Sigma_\rho^{M_0}} d\sigma = u(M_0)
  \end{aligned}
  $$

  La igualdad exige que $u(p) = u(M_0)$ en $\Sigma_\rho^{M_0}$, porque $u$ es
  continua. Entonces $u \equiv u_0$ en una bola alrededor de $M_0$. El conjunto
  donde $u = u_0$ es abierto, por lo anterior, y cerrado en $\Omega$, por la
  continuidad. Como $\Omega$ es conexa, $u \equiv u_0$ en $\Omega$ y, por
  continuidad, también en $\partial \Omega$. Así el máximo se alcanza en la
  frontera. Para el mínimo se aplica el resultado a $-u$.

## Método de la función de Green

Sea el problema de contorno

$$
\begin{cases} \mathcal{L} u = f & \text{en } \Omega \\ \left. \left( \alpha_1 u + \alpha_2 \dfrac{\partial u}{\partial n} \right) \right|_{\partial \Omega} = g & \text{en } \partial \Omega \end{cases} \tag{4}
$$

Consideremos que $u \in C^{(2)}(\Omega) \cap C^{(1)}(\bar{\Omega})$, con $\Omega
\subset \mathbb{R}^n$ acotado, delimitado por la superficie $\partial \Omega$
suficientemente suave, y con $\mathcal{L} u$ integrable en $\Omega$. Denotando
que $\vec{n}$ es la normal externa a $\partial \Omega$, $\alpha_1, \alpha_2 \in
\mathbb{R}$ tales que $\alpha_1^2 + \alpha_2^2 \neq 0$ y $\alpha_1 \alpha_2 \geq
0$, $x = (x_1, \ldots, x_n)$. La condición $\alpha_1 \alpha_2 \geq 0$ (con $q
\geq 0$) asegura que el problema tiene solución única.

El método de la función de Green consiste en resolver el problema auxiliar

$$
\begin{cases} \mathcal{L} G = \delta(x, x_0) & x_0 \in \Omega \\ \left. \left( \alpha_1 G + \alpha_2 \dfrac{\partial G}{\partial n} \right) \right|_{\partial \Omega} = 0 \end{cases} \tag{5}
$$

**Definición.** La solución del problema (5) se denomina función de Green del
problema (4).

Se exige que la función de Green $G(x, x_0)$ sea continua, con sus primeras
derivadas, en $\bar{\Omega}$ excepto en $x_0$, donde tiene una singularidad del
tipo de la solución fundamental.

Si hemos resuelto (5), entonces la solución de (4) se halla usando la segunda
fórmula de Green con $v = G$

$$
\int_\Omega (G \mathcal{L} u - u \mathcal{L} G) \, dV = \oint_{\partial \Omega} k \left( G \frac{\partial u}{\partial n} - u \frac{\partial G}{\partial n} \right) d\sigma
$$

Dado que

$$
\int_\Omega u(x) \delta(x, x_0) \, dV = u(x_0)
$$

obtenemos

$$
u(x_0) = \int_\Omega f(x) G(x, x_0) \, dV + \oint_{\partial \Omega} k \left( u \frac{\partial G}{\partial n} - G \frac{\partial u}{\partial n} \right) d\sigma
$$

- Si $\alpha_1 = 1$, $\alpha_2 = 0$, $G|_{\partial \Omega} = 0$ y $u|_{\partial
  \Omega} = g$ (problema de Dirichlet):

  $$
  u(x_0) = \oint_{\partial \Omega} k g \frac{\partial G}{\partial n} \, d\sigma + \int_\Omega f(x) G(x, x_0) \, dV
  $$

- Si $\alpha_1 = 0$, $\alpha_2 = 1$, $\left. \partial G / \partial n
  \right|_{\partial \Omega} = 0$ y $\left. \partial u / \partial n
  \right|_{\partial \Omega} = g$ (problema de Neumann):

  $$
  u(x_0) = \int_\Omega f(x) G(x, x_0) \, dV - \oint_{\partial \Omega} k G g \, d\sigma
  $$

  Para $q = 0$ esta función de Green no existe, porque integrar $\mathcal{L} G =
  \delta$ sobre $\Omega$ da $\oint_{\partial \Omega} k \, \partial G / \partial
  n \, d\sigma = 1$, que contradice $\partial G / \partial n = 0$. En ese caso
  se pide $\partial G / \partial n = $ constante en $\partial \Omega$ (función
  de Green generalizada), y el problema de Neumann tiene solución sólo si
  $\oint_{\partial \Omega} k g \, d\sigma = \int_\Omega f \, dV$, y es única
  salvo una constante.

## Función de Green para el problema de Dirichlet de la ecuación de Laplace

Sabemos que la solución fundamental de la ecuación de Laplace es

$$
E(x, \xi) = \begin{cases} \dfrac{1}{2\pi} \ln \|\xi - x\| & n = 2 \\ -\dfrac{1}{\omega_n (n - 2) \|\xi - x\|^{n-2}} & n \geq 3 \end{cases} \tag{6}
$$

**Definición.** Se denomina función de Green $G(x, \xi)$ del problema de
Dirichlet de la ecuación de Laplace a la función $G(x, \xi)$, $x \neq \xi \in
\bar{\Omega}$, que tiene las siguientes propiedades:

- Tiene la forma $G(x, \xi) = E(x, \xi) + g(x, \xi)$, donde $E(x, \xi)$ se
  define en (6) y $g(x, \xi)$ es armónica en $\Omega$, tanto para $x$ como para
  $\xi$, es decir

  $$
  \nabla_x^2 g(x, \xi) = \nabla_\xi^2 g(x, \xi) = 0, \qquad x, \xi \in \Omega
  $$

- $$
  G(x, \xi)|_{x \in \partial \Omega} = 0, \qquad G(x, \xi)|_{\xi \in \partial \Omega} = 0
  $$

**Proposición.** Si $G(x, \xi)$ es la función de Green del problema de Dirichlet
para la ecuación de Laplace en $\Omega$, entonces:

- $$
  G(x, \xi) \leq 0, \qquad x \neq \xi \in \Omega
  $$

- $$
  \nabla_x^2 G(x, \xi) = \nabla_\xi^2 G(x, \xi) = 0, \qquad x \neq \xi \in \Omega
  $$

- $$
  G(x, \xi) = G(\xi, x), \qquad x \neq \xi \in \bar{\Omega}
  $$

**Teorema.** Si $G(x, \xi)$ es la función de Green del problema

$$
\begin{cases} \nabla^2 u = \displaystyle \sum_{i=1}^n \frac{\partial^2 u}{\partial x_i^2} = 0 & x \in \Omega \\ u(x)|_{x \in \partial \Omega} = \varphi(x) & x \in \partial \Omega \end{cases} \tag{7}
$$

entonces la solución de (7) se puede expresar de la forma

$$
u(x) = \oint_{\partial \Omega} \frac{\partial G(x, \xi)}{\partial n_\xi} \varphi(\xi) \, d\sigma_\xi
$$

donde $\dfrac{\partial G(x, \xi)}{\partial n_\xi}$ es la derivada en la
dirección de la normal externa a $\partial \Omega$ en el punto $\xi \in \partial
\Omega$.

## Método de las imágenes

El método de las imágenes construye la función de Green sólo para dominios con
simetría: el semiespacio y la bola. En ellos hay un punto simétrico $\xi^*$ a
$\xi$ respecto de la frontera.

Se tiene el potencial de Newton en 3D

$$
E_N(x, \xi) = -4\pi E(x, \xi) = \frac{1}{\|x - \xi\|}
$$

Entonces

$$
G(x, \xi) = -\frac{1}{4\pi} \frac{1}{\|x - \xi\|} + g(x, \xi)
$$

Con la convención $\nabla^2 G = \delta$, la función $-G(x, \xi)$ es el potencial
en $\xi$ de una carga unitaria en $x$ con la frontera conectada a tierra, en
unidades donde $\varepsilon_0 = 1$. El término $\frac{1}{4\pi} \frac{1}{\|x -
\xi\|}$ es el potencial en $\xi$ creado por la carga en $x$ y $-g(x, \xi)$ es el
potencial en $\xi$ creado por las cargas inducidas.

Del principio de reciprocidad del potencial se tiene que

$$
G(x, \xi) = G(\xi, x)
$$

Para construir la función de Green se debe cumplir

$$
\begin{aligned}
\nabla_x^2 g(x, \xi) &= \nabla_\xi^2 g(x, \xi) = 0, \qquad x, \xi \in \Omega \\
g(x, \xi)|_{x \in \partial \Omega} &= -E(x, \xi)|_{x \in \partial \Omega}
\end{aligned} \tag{8}
$$

### Para el caso n-dimensional

Los pasos valen cuando el factor $q$ del paso 3 no depende de $x \in \partial
\Omega$, lo que ocurre en el semiespacio ($q = 1$) y en la bola de radio $R$
($q = \|\xi\| / R$ y $\xi^* = R^2 \xi / \|\xi\|^2$).

- **Paso 1.** Construimos la solución fundamental de la ecuación de Laplace (6).

- **Paso 2.** Colocamos en $\xi \in \Omega$ una carga unitaria y denotamos
  $\xi^_$ el punto simétrico a $\xi$ con respecto a la superficie $\partial
  \Omega$, y colocamos en $\xi^_$ una carga negativa $-q(\xi)$, con $q > 0$.

- **Paso 3.** Buscamos la solución del problema (8) de la forma

  $$
  g = -E(qx, q\xi^*) = \begin{cases} -\dfrac{1}{2\pi} \ln(q \|\xi^* - x\|) & n = 2 \\ \dfrac{1}{\omega_n (n - 2) q^{n-2} \|\xi^* - x\|^{n-2}} & n > 2 \end{cases}
  $$

  Se debe hallar $(q, \xi^*)$ en función de $\xi$.

- **Paso 4.** Construimos la función de Green de la forma $G(x, \xi) = E(x,
  \xi) + g(x, \xi)$.

### Para n = 2

- **Paso 1.**

  $$
  E(x, \xi) = \frac{1}{2\pi} \ln \|\xi - x\|
  $$

- **Paso 2.** Colocamos en $\xi \in \Omega$ una carga unitaria positiva.
  Denotamos por $\xi^_$ el punto simétrico a $\xi$ con respecto a $\partial
  \Omega$ y colocamos en $\xi^_$ la carga $-q(\xi)$.

- **Paso 3.** Buscamos la solución de (8) de la forma

  $$
  g = -E(qx, q\xi^*) = -\frac{1}{2\pi} \ln(q \|\xi^* - x\|)
  $$

  Hallamos $q$ de la relación (8):

  $$
  \underbrace{g(x, \xi)|_{x \in \partial \Omega}}_{-\frac{1}{2\pi} \ln(q \|\xi^* - x\|)} = \underbrace{-E(x, \xi)|_{x \in \partial \Omega}}_{-\frac{1}{2\pi} \ln \|\xi - x\|}
  $$

  donde $\ln(q \|\xi^* - x\|) = \ln \|\xi - x\|$, $x \in \partial \Omega$,
  entonces

  $$
  q = \frac{\|\xi - x\|}{\|\xi^* - x\|}
  $$

- **Paso 4.** Construimos la función de Green

  $$
  \begin{aligned}
  G(x, \xi) &= E(x, \xi) + g(x, \xi) \\
  G(x, \xi) &= \frac{1}{2\pi} \ln \|\xi - x\| - \frac{1}{2\pi} \ln(q \|\xi^* - x\|) \\
  G(x, \xi) &= \frac{1}{2\pi} \ln \frac{\|\xi - x\|}{q \|\xi^* - x\|}
  \end{aligned}
  $$

### Para n = 3

- **Paso 1.**

  $$
  E(x, \xi) = -\frac{1}{4\pi \|\xi - x\|}
  $$

- **Paso 2.** $\xi \rightarrow \xi^* \rightarrow -q(\xi)$.

- **Paso 3.** Buscamos $g$ de la forma

  $$
  g = -E(qx, q\xi^*) = \frac{1}{4\pi q \|\xi^* - x\|}
  $$

  que cumple (8):

  $$
  \underbrace{g(x, \xi)|_{x \in \partial \Omega}}_{\frac{1}{4\pi q \|\xi^* - x\|}} = \underbrace{-E(x, \xi)|_{x \in \partial \Omega}}_{\frac{1}{4\pi \|\xi - x\|}}
  $$

  De modo que $\dfrac{1}{q \|\xi^* - x\|} = \dfrac{1}{\|\xi - x\|}$, entonces

  $$
  q = \left. \frac{\|\xi - x\|}{\|\xi^* - x\|} \right|_{x \in \partial \Omega}
  $$

- **Paso 4.** Construimos la función de Green

  $$
  G(x, \xi) = E(x, \xi) + g(x, \xi) = \frac{1}{4\pi} \left( \frac{1}{q \|\xi^* - x\|} - \frac{1}{\|\xi - x\|} \right)
  $$

## Función de Green en el semiplano

$$
\begin{cases} \nabla^2 u = \dfrac{\partial^2 u(x_1, x_2)}{\partial x_1^2} + \dfrac{\partial^2 u(x_1, x_2)}{\partial x_2^2} = 0 & x_1 \in \mathbb{R}, \; x_2 > 0 \\ u(x_1, 0) = \varphi(x_1) & x_1 \in \mathbb{R} \end{cases}
$$

**Paso 1.**

$$
E(x, \xi) = \frac{1}{2\pi} \ln \|\xi - x\|, \qquad \|\xi - x\| = \sqrt{(\xi_1 - x_1)^2 + (\xi_2 - x_2)^2}
$$

**Paso 2.** Colocamos en el punto $\xi = (\xi_1, \xi_2)$, $\xi_2 > 0$, una carga
unitaria. Denotamos el punto simétrico a $\xi$ respecto a $\partial \Omega =
\{x_2 = 0\}$:

$$
\xi^* = (\xi_1^*, \xi_2^*) = (\xi_1, -\xi_2)
$$

**Paso 3.** Buscamos la solución de (8):

$$
-2\pi g = \ln(q \|\xi^* - x\|) = \ln q + \frac{1}{2} \ln\left( (\xi_1 - x_1)^2 + (\xi_2 + x_2)^2 \right)
$$

Se debe cumplir $g(x, \xi)|_{x \in \partial \Omega} = -E(x, \xi)|_{x \in
\partial \Omega}$, en consecuencia

$$
q(\xi) = \left. \frac{\|\xi - x\|}{\|\xi^* - x\|} \right|_{x \in \partial \Omega} = \left. \frac{\|\xi - x\|}{\|\xi^* - x\|} \right|_{x_2 = 0} \equiv 1
$$

Por lo tanto

$$
g = -\frac{1}{4\pi} \ln\left( (\xi_1 - x_1)^2 + (\xi_2 + x_2)^2 \right) = -\frac{1}{2\pi} \ln \|\xi^* - x\|
$$

**Paso 4.** La función de Green es

$$
G(x, \xi) = \frac{1}{2\pi} \ln \frac{\|\xi - x\|}{\|\xi^* - x\|} = \frac{1}{4\pi} \ln \frac{(\xi_1 - x_1)^2 + (\xi_2 - x_2)^2}{(\xi_1 - x_1)^2 + (\xi_2 + x_2)^2}
$$

**Paso 5.** Escribimos la solución de la forma

$$
u(x) = \int_{\partial \Omega} \frac{\partial G(x, \xi)}{\partial n_\xi} \varphi(\xi) \, d\sigma_\xi
$$

Calculamos:

$$
\begin{aligned}
\frac{\partial G(x, \xi)}{\partial n_\xi} = -\frac{\partial G(x, \xi)}{\partial \xi_2} &= \frac{1}{4\pi} \frac{\partial}{\partial \xi_2} \left( \ln\left( (\xi_1 - x_1)^2 + (\xi_2 + x_2)^2 \right) - \ln\left( (\xi_1 - x_1)^2 + (\xi_2 - x_2)^2 \right) \right) \\
&= \frac{1}{2\pi} \left( \frac{\xi_2 + x_2}{(\xi_1 - x_1)^2 + (\xi_2 + x_2)^2} - \frac{\xi_2 - x_2}{(\xi_1 - x_1)^2 + (\xi_2 - x_2)^2} \right)
\end{aligned}
$$

Por lo tanto

$$
-\left. \frac{\partial G(x, \xi)}{\partial \xi_2} \right|_{\xi_2 = 0} = \frac{1}{\pi} \frac{x_2}{(\xi_1 - x_1)^2 + x_2^2}
$$

En consecuencia tenemos

$$
u(x) = \frac{x_2}{\pi} \int_{-\infty}^{\infty} \frac{1}{(\xi_1 - x_1)^2 + x_2^2} \varphi(\xi_1) \, d\xi_1
$$

la cual se conoce como **fórmula de Poisson**.

## Función de Green en el semiespacio

$$
\begin{cases} \nabla^2 u = \dfrac{\partial^2 u}{\partial x_1^2} + \dfrac{\partial^2 u}{\partial x_2^2} + \dfrac{\partial^2 u}{\partial x_3^2} = 0 & x_1, x_2 \in \mathbb{R}, \; x_3 > 0 \\ u(x_1, x_2, 0) = \varphi(x_1, x_2) & x_1, x_2 \in \mathbb{R} \end{cases}
$$

**Paso 1.**

$$
E(x, \xi) = -\frac{1}{4\pi} \frac{1}{\|\xi - x\|}, \qquad \|\xi - x\| = \sqrt{(\xi_1 - x_1)^2 + (\xi_2 - x_2)^2 + (\xi_3 - x_3)^2}
$$

**Paso 2.** Para $\xi = (\xi_1, \xi_2, \xi_3)$, $\xi_3 > 0$:

$$
\partial \Omega = \{x_3 = 0\} \quad \rightarrow \quad \xi^* = (\xi_1, \xi_2, -\xi_3)
$$

**Paso 3.**

$$
g = -E(qx, q\xi^*) = \frac{1}{4\pi} \frac{1}{q \|\xi^* - x\|} = \frac{1}{4\pi} \frac{1}{q \sqrt{(\xi_1 - x_1)^2 + (\xi_2 - x_2)^2 + (\xi_3 + x_3)^2}}
$$

de donde

$$
q(\xi) = \left. \frac{\|\xi - x\|}{\|\xi^* - x\|} \right|_{x_3 = 0} = 1
$$

Por lo tanto

$$
g = \frac{1}{4\pi \sqrt{(\xi_1 - x_1)^2 + (\xi_2 - x_2)^2 + (\xi_3 + x_3)^2}}
$$

**Paso 4.**

$$
\begin{aligned}
G(x, \xi) &= \frac{1}{4\pi} \left( \frac{1}{q \|\xi^* - x\|} - \frac{1}{\|\xi - x\|} \right) \\
&= \frac{1}{4\pi} \left( \frac{1}{\sqrt{(\xi_1 - x_1)^2 + (\xi_2 - x_2)^2 + (\xi_3 + x_3)^2}} - \frac{1}{\sqrt{(\xi_1 - x_1)^2 + (\xi_2 - x_2)^2 + (\xi_3 - x_3)^2}} \right)
\end{aligned}
$$

**Paso 5.** La normal externa al semiespacio apunta en la dirección $-x_3$:

$$
\frac{\partial G}{\partial n} = -\frac{\partial G}{\partial \xi_3}
$$

$$
-\left. \frac{\partial G(x, \xi)}{\partial \xi_3} \right|_{\xi_3 = 0} = \frac{1}{2\pi} \frac{x_3}{\left[ (\xi_1 - x_1)^2 + (\xi_2 - x_2)^2 + x_3^2 \right]^{3/2}}
$$

Finalmente,

$$
u(x) = \frac{x_3}{2\pi} \int_{-\infty}^{+\infty} \int_{-\infty}^{+\infty} \frac{\varphi(\xi_1, \xi_2)}{\left[ (\xi_1 - x_1)^2 + (\xi_2 - x_2)^2 + x_3^2 \right]^{3/2}} \, d\xi_1 \, d\xi_2
$$
