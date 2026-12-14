---
title: "Principales ecuaciones de la física matemática"
description:
  "La ecuación de onda, la de conducción térmica, las ecuaciones estacionarias y
  la de Helmholtz, con los modelos mecánicos, térmicos y de electrodinámica que
  las originan."
lead:
  "La ecuación de onda, la de conducción térmica, las ecuaciones estacionarias y
  la de Helmholtz, con los modelos mecánicos, térmicos y de electrodinámica que
  las originan."
date: 2026-12-14T00:00:00-05:00
draft: false
weight: 10
contributors: ["richard-avalos"]
types: ["matemática"]
---

Las ecuaciones que con frecuencia se obtienen al resolver problemas de física
son ecuaciones diferenciales en derivadas parciales de segundo orden, de la
siguiente forma:

$$
a_{11} u_{xx} + 2 a_{12} u_{xy} + a_{22} u_{yy} + F(x, y, u, u_x, u_y) = 0
$$

donde $a_{11}$, $a_{12}$, $a_{22}$ son funciones de

$$
\begin{cases} x, y & \text{ecuación semilineal} \\ x, y, u & \text{ecuación cuasilineal} \end{cases}
$$

La ecuación es **lineal** cuando los coeficientes dependen solo de $x, y$ y,
además, $F$ es lineal en $u$, $u_x$, $u_y$.

Considerando que $u = u(x,y)$ es nuestra función incógnita y sus derivadas son:

$$
u_x = \frac{\partial u}{\partial x}, \quad u_y = \frac{\partial u}{\partial y}, \quad u_{xx} = \frac{\partial^2 u}{\partial x^2}, \quad u_{xy} = \frac{\partial^2 u}{\partial x \partial y}, \quad u_{yy} = \frac{\partial^2 u}{\partial y^2}
$$

Según los valores que tomen $a_{11}$, $a_{12}$, $a_{22}$ las ecuaciones serán
del tipo hiperbólico, parabólico o elíptico. Los principales tipos de ecuaciones
son:

- **Ecuación de onda:** vibraciones mecánicas pequeñas en cuerdas y barras,
  gases, líquidos y oscilaciones eléctricas.
- **Ecuación de calor:** transmisión de calor y difusión de sustancias. Se
  clasifica en el capítulo siguiente.
- **Ecuación de Helmholtz:** describe las ondas armónicas.
- **Ecuación estacionaria:** ecuación de Laplace y ecuación de Poisson.

En adelante consideraremos

$$
C(x) \geq C_0 = \mathrm{cte} > 0, \qquad K(x) \geq K_0 = \mathrm{cte} > 0, \qquad \rho(x) \geq \rho_0 = \mathrm{cte} > 0
$$

## Ecuación de onda

$$
\rho(x) \frac{\partial^2 u}{\partial t^2} - \operatorname{div}(K(x) \nabla u) + q(x,t) u = F(x,t) \tag{1}
$$

Donde:

- $\rho(x)$ es la densidad (lineal, en el caso de una cuerda).
- $u$ es la función incógnita.
- $K(x)$ son las propiedades elásticas.
- $q(x,t)$ es el coeficiente de la fuerza elástica de recuperación, proporcional
  al desplazamiento $u$. Un amortiguamiento daría un término en $u_t$.
- $F(x,t)$ es la fuerza externa.

De modo que $x = (x_1, \ldots, x_n) \in \mathbb{R}^n$ y $\rho(x)$, $K(x)$,
$q(x,t)$ y $F(x,t)$ son funciones definidas. Para el caso unidimensional
tenemos:

$$
\rho(x) \frac{\partial^2 u}{\partial t^2} - \frac{\partial}{\partial x} \left( K(x) \frac{\partial u}{\partial x} \right) + q(x,t) u = F(x,t)
$$

Si $F(x,t) = 0$, entonces (1) se denomina **homogénea**.

En $n$ dimensiones tenemos:

$$
\operatorname{div}(K(x) \nabla u) = \sum_{m=1}^n \frac{\partial}{\partial x_m} \left( K(x) \frac{\partial u}{\partial x_m} \right)
$$

Si $K = K_0 = \mathrm{cte}$:

$$
\operatorname{div}(K_0 \nabla u) = K_0 \sum_{m=1}^n \frac{\partial^2 u}{\partial x_m^2} = K_0 \nabla^2 u
$$

$$
\nabla^2 u = \sum_{m=1}^n \frac{\partial^2 u}{\partial x_m^2} = \frac{\partial^2 u}{\partial x_1^2} + \frac{\partial^2 u}{\partial x_2^2} + \cdots + \frac{\partial^2 u}{\partial x_n^2}
$$

El caso más sencillo es cuando $\rho(x) = \rho_0 = \mathrm{cte} > 0$, $K(x) =
K_0 = \mathrm{cte} > 0$, $K_0/\rho_0 = a^2 = \mathrm{cte} > 0$ y $q = 0$:

$$
\begin{aligned}
\frac{\partial^2 u}{\partial t^2} - a^2 \nabla^2 u &= f(x,t), \quad x = (x_1, x_2, \ldots, x_n) \\
f(x,t) &= \frac{F(x,t)}{\rho_0}
\end{aligned}
$$

## Ecuación de conducción térmica

$$
C(x) \rho(x) \frac{\partial u}{\partial t} - \operatorname{div}(K(x) \nabla u) = F(x,t) \tag{2}
$$

Donde:

- $C(x)$ es el calor específico.
- $\rho(x)$ es la densidad.
- $u$ es la incógnita.
- $K(x)$ es el coeficiente de conducción.
- $F(x,t)$ son las fuentes de calor.

De modo que $x = (x_1, \ldots, x_n) \in \mathbb{R}^n$ y $\rho(x)$, $K(x)$,
$C(x)$ y $F(x,t)$ son funciones definidas.

El caso más sencillo es cuando $\rho(x) = \rho_0 = \mathrm{cte} > 0$, $K(x) =
K_0 = \mathrm{cte} > 0$, $C(x) = C_0 = \mathrm{cte} > 0$ y $K_0/(C_0 \rho_0) =
a^2 = \mathrm{cte} > 0$:

$$
\begin{aligned}
\frac{\partial u}{\partial t} - a^2 \nabla^2 u &= f(x,t), \quad x = (x_1, x_2, \ldots, x_n) \\
\frac{\partial u}{\partial t} - a^2 \frac{\partial^2 u}{\partial x^2} &= f(x,t), \quad n = 1 \\
f(x,t) &= \frac{F(x,t)}{C_0 \rho_0}
\end{aligned}
$$

## Ecuación estacionaria

$$
u = u(x), \qquad -\operatorname{div}(K(x) \nabla u) + q(x) u = F(x), \qquad x = (x_1, x_2, \ldots, x_n)
$$

El caso más sencillo es cuando $q(x) = 0$ y $K(x) = K_0 = \mathrm{cte} > 0$:

$$
-\nabla^2 u = f(x) \quad \text{(ecuación de Poisson)}, \qquad f(x) = \frac{F(x)}{K_0}
$$

## Ecuación de Helmholtz

Si en

$$
\frac{\partial^2 u}{\partial t^2} - a^2 \nabla^2 u = f(x,t)
$$

la perturbación externa es periódica, $f(x,t) = a^2 f(x) e^{i\omega t}$,
entonces podemos buscar la solución de la forma $u(x,t) = u(x) e^{i\omega t}$.
Al reemplazar se obtiene:

$$
\nabla^2 u + k^2 u = -f(x), \qquad k^2 = \frac{\omega^2}{a^2}
$$

## Modelos mecánicos

### Oscilaciones longitudinales pequeñas en una barra delgada

Se tiene una barra delgada, lo suficientemente delgada como para que su sección
transversal no cambie su forma en el proceso de movimiento y se mantenga
transversal al eje $Ox$. La barra está sujeta rígidamente en el extremo $O$ y
elásticamente en el extremo $\ell$. Para $t > 0$ sobre la barra actúan fuerzas
con densidad volumétrica $F(x,t)\hat{e}_x$. Hallar la ecuación de las
oscilaciones.

**Solución.**

- $x$: coordenada inicial en $t = 0$.
- $\xi(x,t)$: coordenada de la sección $X$ en $t > 0$.

El movimiento de la barra se determina por

$$
u(x,t) = \xi(x,t) - x, \qquad (t \geq 0)
$$

Aplicamos la **ley de Hooke** al elemento $[x, x + \Delta x]$, con $T$ la
tensión en el elemento:

$$
\frac{\Delta \xi - \Delta x}{\Delta x} = \frac{T(x, t)}{ES} = \frac{\Delta \xi}{\Delta x} - 1
$$

Para $\Delta x \rightarrow 0$:

$$
T(x,t) = E(x) S(x) \left( \frac{\partial \xi}{\partial x} - 1 \right) \quad \rightarrow \quad T(x,t) = E(x) S(x) u_x(x,t)
$$

La condición de oscilación pequeña implica $|\Delta \xi - \Delta x| \ll \Delta
x$ o, en forma diferencial, $|u_x| \ll 1$.

Si $\Delta x$ se mueve, entonces según la segunda ley de Newton:

$$
\Delta x \, \rho(x) S(x) u_{tt} = T(x + \Delta x, t) - T(x,t) + F S \Delta x
$$

Dado que $T(x + \Delta x, t) - T(x,t) = T_x \Delta x$ y $\xi_x = 1 + u_x \approx
1$, para $\Delta x \rightarrow 0$ se tiene:

$$
\begin{aligned}
\rho(x) S(x) u_{tt} &= \frac{\partial T(x,t)}{\partial x} + F(x,t) S(x) \\
\rho(x) S(x) u_{tt} &= \frac{\partial}{\partial x} \left( E(x) S(x) \frac{\partial u}{\partial x} \right) + F(x,t) S(x)
\end{aligned}
$$

Si la barra es homogénea ($\rho$, $E$, $S$ constantes), la ecuación de las
oscilaciones es

$$
u_{tt} = a^2 u_{xx} + f, \qquad a^2 = \frac{E}{\rho}, \qquad f = \frac{F}{\rho}
$$

Las condiciones de frontera son las siguientes. En $x = 0$, tenemos que
$u(0,t) = 0$.

Para cuando $x = \ell$, con $\kappa$ la constante del resorte que sujeta el
extremo, tenemos:

$$
ES \, u_x(\ell - \Delta x, t) - \kappa u(\ell, t) + FS \Delta x = \rho S \Delta x \, u_{tt}
$$

Para $\Delta x \rightarrow 0$, tenemos:

$$
u_x(\ell, t) + h \, u(\ell, t) = 0, \qquad h = \frac{\kappa}{E(\ell) S(\ell)}
$$

Para simplificar, elegimos condiciones iniciales homogéneas (la barra parte del
reposo y sin deformación):

$$
u(x,0) = 0, \qquad u_t(x,0) = 0
$$

Por lo tanto el problema planteado es:

$$
\begin{cases} \rho S u_{tt} = \dfrac{\partial}{\partial x} \left( ES \dfrac{\partial u}{\partial x} \right) + FS, & 0 < x < \ell, \quad t > 0 \\ u(0,t) = 0, \quad u_x(\ell, t) + h \, u(\ell, t) = 0 \\ u(x,0) = u_t(x,0) = 0 \end{cases}
$$

## Modelos térmicos

En la región $\mathcal{D}$ se encuentra una sustancia, con calor específico
$C(M)$, densidad $\rho(M)$ y coeficiente de conducción térmica $K(M)$. Sea
$u(M,t)$ la temperatura en el punto $M$ y en el instante $t$.

Escribamos la ecuación de variación de la energía interna:

$$
\begin{aligned}
Q &= \int_{\Delta V} C(M) \rho(M) \left[ u(M, t + \Delta t) - u(M,t) \right] dV \\
&= \int_{\Delta V} C(M) \rho(M) \left[ \int_t^{t + \Delta t} u_t(M,\tau) \, d\tau \right] dV \\
&= \int_t^{t + \Delta t} d\tau \int_{\Delta V} C(M) \rho(M) u_t(M,\tau) \, dV
\end{aligned}
$$

El flujo de calor se rige por la ley de Fourier:

$$
\vec{w}(M,t) = -K(M) \nabla u(M,t)
$$

Entonces:

$$
\begin{aligned}
Q_1 &= \int_t^{t + \Delta t} dt \oint_{S} \vec{w}(M,t) \cdot \hat{n} \, dS \\
&= \int_t^{t + \Delta t} dt \int_{\Delta V} \operatorname{div} \vec{w}(M,t) \, dV \\
&= -\int_t^{t + \Delta t} dt \int_{\Delta V} \operatorname{div}(K(M) \nabla u(M,t)) \, dV
\end{aligned}
$$

Si en $\Delta V$ hay fuentes o sumideros:

$$
Q_2 = \int_t^{t + \Delta t} dt \int_{\Delta V} F(M,t) \, dV
$$

donde $F(M,t)$ es la potencia específica de la fuente de calor.

Finalmente, $Q = Q_2 - Q_1$:

$$
\int_t^{t + \Delta t} dt \int_{\Delta V} C(M) \rho(M) u_t(M,t) \, dV = \int_t^{t + \Delta t} dt \int_{\Delta V} F(M,t) \, dV + \int_t^{t + \Delta t} dt \int_{\Delta V} \operatorname{div}(K(M) \nabla u(M,t)) \, dV
$$

$$
\int_t^{t + \Delta t} dt \int_{\Delta V} \left[ C(M) \rho(M) u_t(M,t) - F(M,t) - \operatorname{div}(K(M) \nabla u(M,t)) \right] dV = 0
$$

Como el integrando es continuo, usamos el teorema del valor medio para
integrales:

$$
\left[ C(M^*) \rho(M^*) u_t(M^*, t^*) - F(M^*, t^*) - \operatorname{div}(K(M^*) \nabla u(M^*, t^*)) \right] \Delta t \, \Delta V = 0
$$

donde $M^* \in \Delta V$ y $t^* \in (t, t + \Delta t)$. Si $\Delta V \to 0$
entonces $M^* \to M$, y si $\Delta t \to 0$ entonces $t^* \to t$:

$$
C(M) \rho(M) u_t(M,t) - F(M,t) - \operatorname{div}(K(M) \nabla u(M,t)) = 0
$$

Si $C = \mathrm{cte}$, $\rho = \mathrm{cte}$ y $K = \mathrm{cte}$, entonces:

$$
u_t = \frac{K}{C\rho} \nabla^2 u + \frac{F(M,t)}{C\rho} = a^2 \nabla^2 u + f(M,t)
$$

donde $K/(C\rho) = a^2$ y $F(M,t)/(C\rho) = f(M,t)$.

### Observaciones

- La ecuación de conducción térmica es válida para cualquier $M \in \Delta V$,
  en cualquier instante de tiempo.

- Si la distribución de temperatura es estacionaria, es decir $u = u(M)$ y $f =
  f(M)$, se obtiene la ecuación de Poisson:

  $$
  -\nabla^2 u = \frac{f(M)}{a^2}
  $$

- Si $f = 0$, entonces $\nabla^2 u = 0$ (ecuación de Laplace).

### Condiciones iniciales

La temperatura estará definida en cada punto de la región $\mathcal{D}$ en el
momento inicial $t = 0$:

$$
u|_{t=0} = \psi(M)
$$

### Condiciones de frontera

En lo que sigue, $S$ es la frontera de $\mathcal{D}$ y $\hat{n}$ es la normal
exterior a $S$.

- **Condición de primer género o condición de Dirichlet:**

  $$
  u|_S = \mu(P,t)
  $$

  Nos da el valor de la temperatura en cada punto $P$ de la frontera, para cada
  instante de tiempo.

- **Condición de segundo género o condición de Neumann:**

  $$
  \left. \frac{\partial u}{\partial n} \right|_S = \nu(P,t), \qquad \left. -K \frac{\partial u}{\partial n} \right|_S = -K \nu(P,t)
  $$

  donde $w_n|_S = -K\nu(P,t)$, y de este modo se conoce el flujo de calor a
  través de la frontera.

- **Condición de frontera de tercer género o condición de Robin:**

  $$
  \left. \left( \frac{\partial u}{\partial n} + h(P) u \right) \right|_S = \eta(P,t)
  $$

  Según la ley de Newton, $w_0 = \alpha (u - u_0)$, donde $\alpha$ es el
  coeficiente de transferencia de calor. El flujo $w_0$ debe ser igual a
  $w_n|_S$:

  $$
  -\left. K \frac{\partial u}{\partial n} \right|_S = \alpha (u - u_0)
  $$

  $$
  \left. \left( \frac{\partial u}{\partial n} + \frac{\alpha}{K} u \right) \right|_S = \frac{\alpha}{K} u_0
  $$

  donde $h(P) = \dfrac{\alpha(P)}{K}$ y $\eta(P,t) = \dfrac{\alpha(P)}{K}
  u_0(P,t)$.

### Más observaciones

- Si $\alpha \rightarrow 0$ se obtiene $\left. \partial u/\partial n \right|_S =
  0$, la condición homogénea de Neumann, que implica que no hay intercambio
  térmico.

- Si $\alpha \rightarrow \infty$ se obtiene $u|_S = u_0$, la condición de
  Dirichlet, que físicamente significa que se tiene un contacto ideal.

- El coeficiente $h(P) = \alpha/K$ es no negativo.

El problema será:

$$
\begin{cases} C(M) \rho(M) u_t(M,t) - F(M,t) - \operatorname{div}(K(M) \nabla u(M,t)) = 0 \\ u|_{t=0} = \psi(M), \quad M \in \mathcal{D} \\ \text{y la condición de frontera correspondiente} \end{cases}
$$

## Modelos de electrodinámica

Se tiene una línea de conducción eléctrica, caracterizada por:

- $\mathcal{R}$: resistencia por unidad de longitud.
- $\mathcal{L}$: inductancia por unidad de longitud.
- $\mathcal{C}$: capacidad eléctrica por unidad de longitud (respecto a tierra).
- $\mathcal{G}$: conductancia de pérdida por unidad de longitud (corriente que
  fluye hacia la tierra por la diferencia de potencial entre la línea de
  conducción y la tierra).

Sean $v(x,t)$ el potencial de la línea respecto a tierra e $i(x,t)$ la
corriente. En un tramo $\Delta x$, la caída de potencial es la suma de la caída
resistiva y la inductiva, y la corriente que se pierde es la suma de la fuga a
tierra y la que carga la capacidad:

$$
v_x = -\mathcal{R} i - \mathcal{L} i_t, \qquad i_x = -\mathcal{G} v - \mathcal{C} v_t
$$

Derivando la primera respecto de $x$ y sustituyendo $i_x$ y $i_{xt}$ con la
segunda se obtienen las **ecuaciones del telegrafista**:

$$
v_{xx} = \mathcal{L}\mathcal{C} \, v_{tt} + (\mathcal{R}\mathcal{C} + \mathcal{L}\mathcal{G}) \, v_t + \mathcal{R}\mathcal{G} \, v
$$

y la misma ecuación para $i$. Es una ecuación de onda con amortiguamiento
($v_t$) y con término de recuperación ($v$).

Tipos de líneas:

- **Cable**, donde se cumple que $\mathcal{L} = \mathcal{G} = 0$. Queda
  $v_{xx} = \mathcal{R}\mathcal{C} \, v_t$, una ecuación de calor.
- **Líneas sin pérdida**, donde se cumple que $\mathcal{R} = \mathcal{G} = 0$.
  Queda $v_{xx} = \mathcal{L}\mathcal{C} \, v_{tt}$, una ecuación de onda.
- **Líneas sin distorsión**, donde se cumple que $\mathcal{R}\mathcal{C} =
  \mathcal{L}\mathcal{G}$. Las ondas se propagan a lo largo de la línea sin
  cambiar su forma.
