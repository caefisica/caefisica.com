---
title: "La ecuación de Einstein"
description:
  "Del tensor de Einstein a la ecuación de campo, su límite newtoniano, la
  acción de Einstein-Hilbert, la constante cosmológica y las soluciones en el
  vacío."
lead:
  "Del tensor de Einstein a la ecuación de campo, su límite newtoniano, la
  acción de Einstein-Hilbert, la constante cosmológica y las soluciones en el
  vacío."
date: 2023-05-06T00:00:00
draft: false
weight: 50
contributors: ["richard-avalos"]
types: ["física"]
---

La primera suposición de Einstein fue

$$R_{\mu\nu} = k T_{\mu\nu},$$

que no funciona, porque $R_{\mu\nu}$ no tiene divergencia nula, mientras que
$T_{\mu\nu}$ sí. Usando la identidad de Bianchi contraída:

$$\begin{aligned} 0 &= g^{\lambda\sigma} g^{\mu\rho} (\nabla_\lambda R_{\mu\nu\rho\sigma} + \nabla_\nu R_{\lambda\mu\rho\sigma} + \nabla_\mu R_{\nu\lambda\rho\sigma}) \\ &= \nabla^\sigma R_{\nu\sigma} - \nabla_\nu R + \nabla^\rho R_{\nu\rho}, \end{aligned}$$

de modo que

$$\nabla^\mu R_{\mu\nu} = \frac{1}{2}\nabla_\nu R.$$

Entonces $\nabla^\mu R_{\mu\nu} \neq 0$ en general, lo cual sería inconsistente
con $\nabla^\mu T_{\mu\nu} = 0$. Sin embargo, la identidad anterior implica

$$0 = \nabla^\mu \left(R_{\mu\nu} - \frac{1}{2}g_{\mu\nu} R\right) = \nabla^\mu G_{\mu\nu},$$

donde $G_{\mu\nu}$ es el **tensor de Einstein**. Una suposición mejorada es
entonces

$$G_{\mu\nu} = k T_{\mu\nu}.$$

## Límite newtoniano

Mostremos que esta suposición tiene el límite newtoniano correcto. La traza de
la ecuación de Einstein es $R = -kT$, con lo que la ecuación se reescribe como

$$R_{\mu\nu} = k\left(T_{\mu\nu} - \frac{1}{2}g_{\mu\nu} T\right).$$

En el límite newtoniano tenemos $T_{00} = \rho$ y $T = g^{00}T_{00} \approx
-T_{00} = -\rho$, de donde $R_{00} = \frac{1}{2}k\rho$. Para $g_{\mu\nu} =
\eta_{\mu\nu} + h_{\mu\nu}$:

$$\begin{aligned} R_{00} = R^i_{0i0} &= \partial_i \Gamma^i_{00} - \partial_0 \Gamma^i_{i0} + \Gamma^i_{i\lambda} \Gamma^\lambda_{00} -\Gamma^i_{0\lambda} \Gamma^\lambda_{0i} \\ &= \partial_i \Gamma^i_{00}. \end{aligned}$$

El símbolo de Christoffel relevante es

$$\Gamma^i_{00} = \frac{1}{2}g^{i\lambda} (\partial_0 g_{0\lambda} + \partial_0 g_{0\lambda} -\partial_\lambda g_{00}) = -\frac{1}{2}\delta^{ij} \partial_j h_{00},$$

por lo que $R_{00} = -\frac{1}{2}\nabla^2 h_{00}$ y así $\nabla^2 h_{00} =
-k\rho$. Recordando que $h_{00} = -2\Phi$ (por la ecuación geodésica, o el
principio de equivalencia), reproducimos la ecuación de Poisson si $k = 8\pi G$:

$$\nabla^2 \Phi = 4\pi G \rho \quad \text{(ecuación de Poisson)}.$$

Las órbitas de partículas en caída libre satisfacen $\vec{a} = \vec{g} =
-\vec{\nabla}\Phi(\vec{x}, t)$.

_De la forma integral a la diferencial de la ley de Gauss._ Partimos de la forma
integral de la ley de Gauss para la gravedad, donde $\Sigma$ es una superficie
cerrada que encierra la masa $M$:

$$\oint_{\Sigma} \vec{g} \cdot \mathrm{d}\vec{A} = -4\pi G M.$$

Para un campo radial $\vec{g}(r) = g(r)\hat{e}_r$ y una esfera $\Sigma = S^2$ de
radio $r$:

$$g(r)\oint_\Sigma \hat{e}_r \cdot \mathrm{d}\vec{A} = -4\pi G M \quad\Rightarrow\quad g(r)(4\pi r^2) = -4\pi G M \quad\Rightarrow\quad g(r) = -\frac{GM}{r^2}.$$

Es decir, $\vec{g}(r) = -\frac{GM}{r^2}\hat{e}_r$. Para una distribución
general:

$$\vec{g}(r) = -G\int \rho(q) \frac{\vec{r} - \vec{q}}{|\vec{r} - \vec{q}|^3}\, \mathrm{d}^3 q.$$

Usando que $\vec{\nabla}\cdot\left(\frac{\vec{r}}{r^3}\right) =
4\pi\delta(\vec{r})$ en ambos lados:

$$\vec{\nabla}\cdot\vec{g} = -4\pi G \int \rho(q)\, \delta(\vec{r} - \vec{q})\, \mathrm{d}^3 q \quad\Rightarrow\quad \vec{\nabla}\cdot\vec{g}(r) = -4\pi G \rho(r).$$

## La ecuación de Einstein

La forma final de la ecuación de Einstein es

$$G_{\mu\nu} = 8\pi G\, T_{\mu\nu}.$$

Esta ecuación describe un gran rango de fenómenos, desde órbitas planetarias
hasta la expansión del universo y los agujeros negros:

- Son 10 ecuaciones; las 4 ligaduras $\nabla^\mu G_{\mu\nu} = 0$ dejan 6
  ecuaciones independientes.
- Son ecuaciones no lineales en $g_{\mu\nu}$: las soluciones no se superponen.
- La curvatura proviene de $T_{\mu\nu}$: energía y momento lineal.

## Acción de Einstein-Hilbert

Alternativamente, la ecuación de Einstein se deriva de una acción. La acción
para la gravedad es la **acción de Einstein-Hilbert**:

$$S = \frac{1}{16\pi G}\int \mathrm{d}^4 x\, \sqrt{-g}\, R,$$

donde $g = \det(g_{\mu\nu})$. El factor constante $\frac{1}{16\pi G}$ no afecta
a las ecuaciones en el vacío; lo fijamos más abajo con el límite newtoniano.
Nótese que:

- $\mathrm{d}^4 x \to \mathrm{d}^4 x' = \det\left(\frac{\partial
  x^{\mu'}}{\partial x^\mu}\right) \mathrm{d}^4 x$.
- $\det g_{\mu\nu} \to \det g_{\mu'\nu'} = \left[\det\left(\frac{\partial
  x^\mu}{\partial x^{\mu'}}\right)\right]^2 \det g_{\mu\nu}$.

Así que $\mathrm{d}^4 x \sqrt{-g}$ es invariante bajo transformaciones de
coordenadas.

**Ejemplo.** En coordenadas cartesianas, $\sqrt{-g}\, \mathrm{d}^4 x =
\mathrm{d}t\, \mathrm{d}x\, \mathrm{d}y\, \mathrm{d}z$; en coordenadas
esféricas, $\sqrt{-g}\, \mathrm{d}^4 x = r^2\sin\theta\, \mathrm{d}t\,
\mathrm{d}r\, \mathrm{d}\theta\, \mathrm{d}\varphi$.

Escribimos $R = g^{\mu\nu}R_{\mu\nu}$ y variamos $S$ respecto a la métrica
(inversa):

$$\delta S = \int \mathrm{d}^4 x \left[ (\delta\sqrt{-g}) g^{\mu\nu}R_{\mu\nu} + \sqrt{-g}\, \delta g^{\mu\nu} R_{\mu\nu} + \sqrt{-g}\, g^{\mu\nu}\delta R_{\mu\nu}\right].$$

- El término $\sqrt{-g}\, g^{\mu\nu}\delta R_{\mu\nu}$ es una derivada
  total: $$g^{\mu\nu}\delta R_{\mu\nu} = \nabla_\mu w^\mu, \quad w^\mu \equiv g^{\rho\nu}\delta\Gamma^\mu_{\rho\nu} - g^{\mu\nu}\delta\Gamma^\rho_{\nu\rho},$$
  y puede descartarse.
- Para el término $(\delta\sqrt{-g}) g^{\mu\nu}R_{\mu\nu}$: cualquier matriz
  diagonalizable $M$ obedece $\ln(\det M) = \operatorname{tr}(\ln M)$, de donde
  $\frac{1}{\det M}\delta(\det M) = \operatorname{tr}(M^{-1}\delta M)$. Aplicado
  a la
  métrica: $$\delta g = g\,(g^{\mu\nu}\delta g_{\mu\nu}) = -g\,(g_{\mu\nu}\delta g^{\mu\nu}),$$
  usando $\delta(g_{\mu\nu}g^{\mu\nu}) = \delta(\delta_\mu^\mu) = 0$. Por lo
  tanto: $$\delta\sqrt{-g} = -\frac{1}{2\sqrt{-g}}\delta g = -\frac{1}{2}\sqrt{-g}\, g_{\mu\nu}\delta g^{\mu\nu}.$$

Sustituyendo en $\delta S$:

$$\delta S = \frac{1}{16\pi G}\int \mathrm{d}^4 x \sqrt{-g} \left(R_{\mu\nu} - \frac{1}{2}g_{\mu\nu}R\right) \delta g^{\mu\nu},$$

y $\delta S = 0$ implica la ecuación de Einstein en el vacío:

$$R_{\mu\nu} - \frac{1}{2}g_{\mu\nu}R = 0.$$

### Incluyendo materia

Para obtener la ecuación de Einstein fuera del vacío agregamos una acción de
materia:

$$S = \frac{1}{2k}\int \mathrm{d}^4 x \sqrt{-g}\, R + S_M.$$

Variando esta acción respecto a la métrica:

$$\delta S = \frac{1}{2}\int \mathrm{d}^4 x \sqrt{-g} \left(\frac{1}{k}G_{\mu\nu} - T_{\mu\nu}\right) \delta g^{\mu\nu},$$

donde hemos definido el **tensor de energía-momento**:

$$T_{\mu\nu} \equiv -\frac{2}{\sqrt{-g}} \frac{\delta S_M}{\delta g^{\mu\nu}}.$$

Entonces $\delta S = 0$ implica $G_{\mu\nu} = kT_{\mu\nu}$, donde $k = 8\pi G$
está fijado por el límite newtoniano.

Una transformación infinitesimal de coordenadas $x^\mu \to x^\mu - v^\mu$ cambia
la métrica en $\delta g_{\mu\nu} = \nabla_\mu v_\nu + \nabla_\nu v_\mu$ (la
derivada de Lie de $g$ a lo largo de $v$), de modo que $\delta g^{\mu\nu} =
-(\nabla^\mu v^\nu + \nabla^\nu v^\mu)$. Sustituyendo, y usando que $G_{\mu\nu}$
y $T_{\mu\nu}$ son simétricos:

$$\begin{aligned} \delta S &= -\int \mathrm{d}^4 x \sqrt{-g} \left(\frac{1}{k}G_{\mu\nu} - T_{\mu\nu}\right) \nabla^\mu v^\nu \\ &= \int \mathrm{d}^4 x \sqrt{-g} \left(\frac{1}{k}\nabla^\mu G_{\mu\nu} - \nabla^\mu T_{\mu\nu}\right) v^\nu. \end{aligned}$$

Como $\nabla^\mu G_{\mu\nu} = 0$ (Bianchi), la invariancia de la acción bajo
difeomorfismos, $\delta S = 0$ para todo $v^\nu$, exige

$$\nabla^\mu T_{\mu\nu} = 0,$$

es decir, $T_{\mu\nu}$ se conserva covariantemente. Sus componentes se
interpretan como

$$T_{\mu\nu} = \begin{pmatrix} T_{00} & T_{0j} \\ T_{i0} & T_{ij} \end{pmatrix} = \begin{pmatrix} \text{densidad de energía} & \text{densidad de momento} \\ \text{flujo de energía} & \text{tensor de esfuerzos} \end{pmatrix}.$$

**Ejemplo.**

- Campos
  escalares: $$\begin{aligned} S &= \int \mathrm{d}^4 x \sqrt{-g} \left(-\frac{1}{2}g^{\mu\nu}\nabla_\mu\varphi \nabla_\nu\varphi - \frac{1}{2}m^2\varphi^2\right), \\ T_{\mu\nu} &= \nabla_\mu\varphi \nabla_\nu\varphi - \frac{1}{2}g_{\mu\nu}\left(\nabla^\rho\varphi \nabla_\rho\varphi + m^2\varphi^2\right). \end{aligned}$$
- Campo
  electromagnético: $$\begin{aligned} S &= -\frac{1}{4}\int \mathrm{d}^4 x \sqrt{-g}\, g^{\mu\sigma}g^{\nu\tau} F_{\sigma\tau} F_{\mu\nu}, \\ T_{\mu\nu} &= g^{\rho\sigma} F_{\mu\rho} F_{\nu\sigma} - \frac{1}{4}g_{\mu\nu} F^{\rho\sigma} F_{\rho\sigma}. \end{aligned}$$
- Fluido
  perfecto: $$T_{\mu\nu} = (\rho + P)U_\mu U_\nu + Pg_{\mu\nu} \quad\xrightarrow{U^\mu = (1,0,0,0)}\quad T^\mu_\nu = \begin{pmatrix} -\rho & 0 & 0 & 0 \\ 0 & P & 0 & 0 \\ 0 & 0 & P & 0 \\ 0 & 0 & 0 & P \end{pmatrix}.$$

## La constante cosmológica

Ya que $\nabla^\mu g_{\mu\nu} = 0$, podemos agregar $\Lambda g_{\mu\nu}$ a
$G_{\mu\nu}$ sin afectar $\nabla^\mu T_{\mu\nu} = 0$. La ecuación de Einstein
queda

$$G_{\mu\nu} + \Lambda g_{\mu\nu} = 8\pi G T_{\mu\nu},$$

que proviene de la acción

$$S = \frac{1}{16\pi G}\int \mathrm{d}^4 x \sqrt{-g}\, (R - 2\Lambda) + S_M.$$

## Soluciones en el vacío

En general, las ecuaciones de Einstein son muy difíciles de resolver; sin
embargo, existen soluciones exactas con mucha simetría. Consideremos la ecuación
de Einstein del vacío con constante cosmológica. Sea $T_{\mu\nu} = 0$:

$$R_{\mu\nu} - \frac{1}{2}g_{\mu\nu}R = -\Lambda g_{\mu\nu}.$$

Tomando la traza obtenemos $R = 4\Lambda$, por lo tanto $R_{\mu\nu} = \Lambda
g_{\mu\nu}$.

### La solución de Schwarzschild

Comencemos con $\Lambda = 0$, es decir $R_{\mu\nu} = 0$. La solución trivial es
el espacio de Minkowski: $\mathrm{d}s^2 = -\mathrm{d}t^2 + \mathrm{d}\vec{x}^2$.

Una solución no trivial es la de Schwarzschild:

$$\mathrm{d}s^2 = -\left(1 - \frac{2GM}{r}\right)\mathrm{d}t^2 + \left(1 - \frac{2GM}{r}\right)^{-1}\mathrm{d}r^2 + r^2(\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2).$$

Obtengámosla. Comenzamos con el teorema de Birkhoff:

**Teorema (de Birkhoff).** Toda solución esféricamente simétrica de las
ecuaciones de campo en el vacío es la de Schwarzschild (estática y
asintóticamente plana).

El ansatz más general para un elemento de línea estático y esféricamente
simétrico es

$$\mathrm{d}s^2 = -e^{2\alpha(r)}\mathrm{d}t^2 + e^{2\beta(r)}\mathrm{d}r^2 + e^{2\gamma(r)} r^2 \mathrm{d}\Omega^2.$$

Definiendo $\bar{r} = e^{\gamma(r)}r$, con $\mathrm{d}\bar{r} = (1 +
r\frac{d\gamma}{dr})e^\gamma \mathrm{d}r$, obtenemos

$$\mathrm{d}s^2 = -e^{2\alpha(r)}\mathrm{d}t^2 + \left(1 + r\frac{d\gamma}{dr}\right)^{-2} e^{2\beta(r) - 2\gamma(r)}\mathrm{d}\bar{r}^2 + \bar{r}^2 \mathrm{d}\Omega^2.$$

Reetiquetando $\bar{r} \to r$ y redefiniendo las funciones, el ansatz se reduce
a

$$\mathrm{d}s^2 = -e^{2\alpha(r)}\mathrm{d}t^2 + e^{2\beta(r)}\mathrm{d}r^2 + r^2 \mathrm{d}\Omega^2,$$

y las ecuaciones de campo en el vacío $R_{\mu\nu} = 0$ se resuelven con
$e^{2\alpha(r)} = e^{-2\beta(r)} = 1 - \frac{2GM}{r}$, recuperando la métrica de
Schwarzschild.
