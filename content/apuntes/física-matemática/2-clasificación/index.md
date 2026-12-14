---
title: "Clasificación de las ecuaciones de la física matemática"
description:
  "La forma cuadrática característica, el discriminante, los tipos hiperbólico,
  elíptico y parabólico, las formas canónicas y el cambio de variables."
lead:
  "La forma cuadrática característica, el discriminante, los tipos hiperbólico,
  elíptico y parabólico, las formas canónicas y el cambio de variables."
date: 2026-12-14T00:00:00-05:00
draft: false
weight: 20
contributors: ["richard-avalos"]
types: ["matemática"]
---

## Ecuaciones con dos variables independientes

La forma general de una ecuación diferencial parcial (EDP) de segundo orden es

$$
F(x, y, u, u_x, u_y, u_{xx}, u_{xy}, u_{yy}) = 0
$$

Un caso particular es la ecuación semilineal:

$$
a_{11} u_{xx} + 2 a_{12} u_{xy} + a_{22} u_{yy} + f(x, y, u, u_x, u_y) = 0
$$

Un caso más particular toma la forma de ecuación lineal:

$$
a_{11} u_{xx} + 2 a_{12} u_{xy} + a_{22} u_{yy} + b_1 u_x + b_2 u_y + c u = f(x,y) \tag{1}
$$

donde $a_{ij}$, $b_i$ y $c$ son funciones solo de $(x,y)$.

**Definición.** Se denomina forma cuadrática característica de la ecuación (1) a
la expresión

$$
Q(\lambda_1, \lambda_2) = a_{11} \lambda_1^2 + 2 a_{12} \lambda_1 \lambda_2 + a_{22} \lambda_2^2 \tag{2}
$$

Se denomina discriminante de la forma cuadrática (2) a la expresión

$$
\Delta = -\begin{vmatrix} a_{11} & a_{12} \\ a_{12} & a_{22} \end{vmatrix} = a_{12}^2 - a_{11} a_{22}
$$

**Definición.** La ecuación (1) es del tipo:

- **Hiperbólico**, si $\Delta > 0$.
- **Elíptico**, si $\Delta < 0$.
- **Parabólico**, si $\Delta = 0$.

Una ecuación con coeficientes variables puede ser de distinto tipo en regiones
diferentes de $\mathbb{R}^2$. Si cambiamos de coordenadas, $\xi = \xi(x,y)$ y
$\eta = \eta(x,y)$, con jacobiano no nulo, el tipo de ecuación no cambia (se
demuestra al final del capítulo).

**Definición.** Se denomina forma canónica de la ecuación (1), según su tipo, a:

- **Hiperbólico**, a la expresión

  $$
  V_{\xi\xi} - V_{\eta\eta} + \beta_1 V_\xi + \beta_2 V_\eta + \gamma V = g(\xi, \eta)
  $$

  o también

  $$
  V_{\xi\eta} + \beta_1 V_\xi + \beta_2 V_\eta + \gamma V = g(\xi, \eta)
  $$

- **Elíptico**, a la expresión

  $$
  V_{\xi\xi} + V_{\eta\eta} + \beta_1 V_\xi + \beta_2 V_\eta + \gamma V = g(\xi, \eta)
  $$

- **Parabólico**, a la expresión

  $$
  V_{\eta\eta} + \beta_1 V_\xi + \beta_2 V_\eta + \gamma V = g(\xi, \eta)
  $$

### Algoritmo

1. Se halla el determinante $\Delta$ y se determina el tipo de ecuación.

2. Se hallan las primeras integrales de la ecuación característica

   $$
   a_{11}(dy)^2 - 2 a_{12} \, dx \, dy + a_{22}(dx)^2 = 0
   $$
   - Si $a_{11} \neq 0$:

     $$
     a_{11} \left( \frac{dy}{dx} \right)^2 - 2 a_{12} \left( \frac{dy}{dx} \right) + a_{22} = 0 \quad \rightarrow \quad \frac{dy}{dx} = \frac{a_{12} \pm \sqrt{\Delta}}{a_{11}}
     $$

   - Si $a_{22} \neq 0$:

     $$
     a_{22} \left( \frac{dx}{dy} \right)^2 - 2 a_{12} \left( \frac{dx}{dy} \right) + a_{11} = 0 \quad \rightarrow \quad \frac{dx}{dy} = \frac{a_{12} \pm \sqrt{\Delta}}{a_{22}}
     $$

3. Las primeras integrales serán, en el caso del tipo:

   - **Hiperbólico:** $\varphi(x,y) = c_1$, $\psi(x,y) = c_2$.
   - **Elíptico:** $\alpha(x,y) \pm i \beta(x,y) = c$.
   - **Parabólico:** $\delta(x,y) = c$.

4. Hacemos el cambio de variable correspondiente.

   - **Hiperbólico:** $\xi = \varphi(x,y)$, $\eta = \psi(x,y)$.
   - **Elíptico:** $\xi = \alpha(x,y)$, $\eta = \beta(x,y)$.
   - **Parabólico:** $\xi = \delta(x,y)$, $\eta = \zeta(x,y)$, donde
     $\zeta(x,y)$ es una función arbitraria de $C^1$ tal que

     $$
     \begin{vmatrix} \delta_x & \delta_y \\ \zeta_x & \zeta_y \end{vmatrix} \neq 0
     $$

### Ejemplo

Llevar a su forma canónica, en cada región que corresponda, la ecuación

$$
y \, u_{xx} + u_{yy} = 0
$$

**Paso 1.** Hallamos el determinante:

$$
a_{11} = y, \quad a_{12} = 0, \quad a_{22} = 1 \quad \rightarrow \quad \Delta = a_{12}^2 - a_{11} a_{22} = -y
$$

Por lo tanto:

- En el semiplano $y < 0$, el determinante $\Delta > 0$, entonces la ecuación es
  del tipo hiperbólica.
- En el semiplano $y > 0$, el determinante $\Delta < 0$, entonces la ecuación es
  del tipo elíptica.
- En la recta $y = 0$, el determinante $\Delta = 0$, entonces la ecuación es del
  tipo parabólica.

**Paso 2.** Escribimos la ecuación característica. Dado que $a_{22} = 1 \neq 0$:

$$
\frac{dx}{dy} = \frac{a_{12} \pm \sqrt{\Delta}}{a_{22}} = \pm \sqrt{-y}
$$

- Si $y < 0$:

  $$
  dx = \pm \sqrt{-y} \, dy \quad \rightarrow \quad x + c = \mp \frac{2}{3}(-y)^{3/2} \quad \rightarrow \quad c = x \pm \frac{2}{3}(-y)^{3/2}
  $$

  Por lo tanto las primeras integrales son

  $$
  \varphi(x,y) = x + \frac{2}{3}(-y)^{3/2} = c_1, \qquad \psi(x,y) = x - \frac{2}{3}(-y)^{3/2} = c_2
  $$

- Si $y > 0$:

  $$
  dx = \pm i \sqrt{y} \, dy \quad \rightarrow \quad x + c = \pm i \frac{2}{3} y^{3/2} \quad \rightarrow \quad \alpha(x,y) \pm i \beta(x,y) = c
  $$

  donde $\alpha(x,y) = x$ y $\beta(x,y) = \dfrac{2}{3} y^{3/2}$.

- Si $y = 0$: $dx = 0$, entonces $x = c$ y $\delta(x,y) = x$. Esta recta es
  degenerada (parabólica) y no define un cambio de variables para el ejemplo.

**Paso 3.** Cambio de variable para $y < 0$:

$$
\xi = x + \frac{2}{3}(-y)^{3/2}, \qquad \eta = x - \frac{2}{3}(-y)^{3/2}
$$

Introducimos la función $V(\xi, \eta) = u\big(x(\xi,\eta), y(\xi,\eta)\big)$ y
obtenemos

$$
\xi_x = 1, \quad \eta_x = 1, \quad \xi_y = -\sqrt{-y}, \quad \eta_y = \sqrt{-y}
$$

$$
\begin{aligned}
u_x &= V_\xi + V_\eta, \qquad u_y = (-V_\xi + V_\eta)\sqrt{-y} \\
u_{xx} &= V_{\xi\xi} + 2V_{\xi\eta} + V_{\eta\eta} \\
u_{yy} &= -y\left(V_{\xi\xi} - 2V_{\xi\eta} + V_{\eta\eta}\right) + \frac{V_\xi - V_\eta}{2\sqrt{-y}}
\end{aligned}
$$

Reemplazamos en $y u_{xx} + u_{yy} = 0$ y obtenemos

$$
y\left(V_{\xi\xi} + 2V_{\xi\eta} + V_{\eta\eta}\right) - y\left(V_{\xi\xi} - 2V_{\xi\eta} + V_{\eta\eta}\right) + \frac{V_\xi - V_\eta}{2\sqrt{-y}} = 0
$$

$$
4y \, V_{\xi\eta} + \frac{V_\xi - V_\eta}{2\sqrt{-y}} = 0
$$

Dividimos entre $4y$ y usamos $2(-y)^{3/2} = \dfrac{3}{2}(\xi - \eta)$:

$$
V_{\xi\eta} - \frac{V_\xi - V_\eta}{6(\xi - \eta)} = 0
$$

**Paso 3 bis.** Cambio de variable para $y > 0$:

$$
\xi = x, \qquad \eta = \frac{2}{3} y^{3/2}
$$

Con $V(\xi, \eta) = u(x,y)$ se tiene $\xi_x = 1$, $\xi_y = 0$, $\eta_x = 0$,
$\eta_y = \sqrt{y}$, $\eta_{yy} = 1/(2\sqrt{y})$, de donde

$$
u_{xx} = V_{\xi\xi}, \qquad u_{yy} = y \, V_{\eta\eta} + \frac{V_\eta}{2\sqrt{y}}
$$

Reemplazamos en $y u_{xx} + u_{yy} = 0$ y dividimos entre $y$:

$$
V_{\xi\xi} + V_{\eta\eta} + \frac{V_\eta}{2 y^{3/2}} = 0
$$

Como $2 y^{3/2} = 3\eta$, la forma canónica elíptica es

$$
V_{\xi\xi} + V_{\eta\eta} + \frac{V_\eta}{3\eta} = 0
$$

## Cambio de variables en la forma general

Sea

$$
a_{11} u_{xx} + 2 a_{12} u_{xy} + a_{22} u_{yy} + b_1 u_x + b_2 u_y + c u + f = 0 \tag{3}
$$

Busquemos $\xi = \varphi(x,y)$ y $\eta = \psi(x,y)$ tales que (3) sea lo más
sencilla posible respecto a las segundas derivadas. Con $u(x,y) \rightarrow
V(\xi, \eta)$:

$$
\begin{aligned}
u_x &= V_\xi \xi_x + V_\eta \eta_x, \qquad u_y = V_\xi \xi_y + V_\eta \eta_y \\
u_{xx} &= V_{\xi\xi} \xi_x^2 + 2 V_{\xi\eta} \xi_x \eta_x + V_{\eta\eta} \eta_x^2 + V_\xi \xi_{xx} + V_\eta \eta_{xx} \\
u_{xy} &= V_{\xi\xi} \xi_x \xi_y + V_{\xi\eta} (\xi_x \eta_y + \xi_y \eta_x) + V_{\eta\eta} \eta_x \eta_y + V_\xi \xi_{xy} + V_\eta \eta_{xy} \\
u_{yy} &= V_{\xi\xi} \xi_y^2 + 2 V_{\xi\eta} \xi_y \eta_y + V_{\eta\eta} \eta_y^2 + V_\xi \xi_{yy} + V_\eta \eta_{yy}
\end{aligned} \tag{4}
$$

Reemplazamos (4) en (3) y obtenemos

$$
\bar{a}_{11} V_{\xi\xi} + 2 \bar{a}_{12} V_{\xi\eta} + \bar{a}_{22} V_{\eta\eta} + \bar{F}(\xi, \eta, V, V_\xi, V_\eta) = 0
$$

donde

$$
\begin{aligned}
\bar{a}_{11} &= a_{11} \xi_x^2 + 2 a_{12} \xi_x \xi_y + a_{22} \xi_y^2 \\
\bar{a}_{12} &= a_{11} \xi_x \eta_x + a_{12} (\xi_x \eta_y + \xi_y \eta_x) + a_{22} \xi_y \eta_y \\
\bar{a}_{22} &= a_{11} \eta_x^2 + 2 a_{12} \eta_x \eta_y + a_{22} \eta_y^2 \\
\bar{F}(\xi, \eta, V, V_\xi, V_\eta) &= \beta_1 V_\xi + \beta_2 V_\eta + \gamma V + \bar{f}
\end{aligned}
$$

Los coeficientes $\beta_1$, $\beta_2$, $\gamma$ y $\bar{f}$ resultan de agrupar
los términos de primer orden de (4) y los de (3).

**El tipo no cambia.** Sea $J = \xi_x \eta_y - \xi_y \eta_x \neq 0$ el jacobiano
del cambio. Las fórmulas de $\bar{a}_{ij}$ equivalen a $\bar{A} = M A M^T$, con

$$
A = \begin{pmatrix} a_{11} & a_{12} \\ a_{12} & a_{22} \end{pmatrix}, \qquad
\bar{A} = \begin{pmatrix} \bar{a}_{11} & \bar{a}_{12} \\ \bar{a}_{12} & \bar{a}_{22} \end{pmatrix}, \qquad
M = \begin{pmatrix} \xi_x & \xi_y \\ \eta_x & \eta_y \end{pmatrix}
$$

Como $\det M = J$, se cumple

$$
\bar{a}_{12}^2 - \bar{a}_{11} \bar{a}_{22} = J^2 (a_{12}^2 - a_{11} a_{22})
$$

y $\Delta$ conserva su signo.

**Elección de $\xi$ y $\eta$.** El coeficiente $\bar{a}_{11}$ se anula si $\xi$
cumple $a_{11} \xi_x^2 + 2 a_{12} \xi_x \xi_y + a_{22} \xi_y^2 = 0$, es decir,
si las curvas $\xi = c$ son soluciones de la ecuación característica. Lo mismo
vale para $\eta$ y $\bar{a}_{22}$. Por eso se toman como $\xi$ y $\eta$ las
primeras integrales del algoritmo:

- **Hiperbólico:** $\xi = \varphi$ y $\eta = \psi$ dan $\bar{a}_{11} =
  \bar{a}_{22} = 0$ y $\bar{a}_{12} \neq 0$, que es la segunda forma canónica.
- **Elíptico:** $\xi = \alpha$ y $\eta = \beta$ dan $\bar{a}_{11} =
  \bar{a}_{22}$ y $\bar{a}_{12} = 0$, que es la forma canónica elíptica.
- **Parabólico:** $\xi = \delta$ da $\bar{a}_{11} = 0$ y, como $\bar{a}_{12}^2 =
  \bar{a}_{11} \bar{a}_{22} = 0$, también $\bar{a}_{12} = 0$. Queda solo
  $\bar{a}_{22} V_{\eta\eta}$, la forma canónica parabólica.
