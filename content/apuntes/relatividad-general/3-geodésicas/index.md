---
title: "Geodésicas"
description:
  "La acción de una partícula puntual, la ecuación geodésica, las órbitas en la
  métrica de Schwarzschild, la precesión de Mercurio y la desviación de la luz."
lead:
  "La acción de una partícula puntual, la ecuación geodésica, las órbitas en la
  métrica de Schwarzschild, la precesión de Mercurio y la desviación de la luz."
date: 2023-05-06T00:00:00
draft: false
weight: 30
contributors: ["richard-avalos"]
types: ["física"]
---

En Relatividad General hay dos ideas clave:

- La curvatura del espacio-tiempo le "dice" a la materia cómo moverse.
- La materia determina cómo debe curvarse el espacio-tiempo.

## Acción de una partícula puntual

La acción de una partícula puntual relativista está dada por

$$S = -m \int \mathrm{d}\tau,$$

donde $\tau$ es el tiempo propio.

**Verificación 1.** En Minkowski tenemos

$$\begin{aligned} \mathrm{d}\tau &= \sqrt{\mathrm{d}t^2 - \mathrm{d}\vec{x}^2} = \mathrm{d}t \sqrt{1 - \left(\frac{dx}{dt}\right)^2} = \mathrm{d}t \sqrt{1 - v^2}, \end{aligned}$$

y la acción, para $v \ll 1$, queda

$$S = -m \int \mathrm{d}t \sqrt{1 - v^2} \simeq \int \mathrm{d}t \left(-m + \frac{1}{2}mv^2\right),$$

la acción newtoniana de una partícula libre, más la energía en reposo $-m$.

**Verificación 2.** Usando la métrica de campo débil

$$\mathrm{d}s^2 = -(1 + 2\Phi(x))\, \mathrm{d}t^2 + (1 - 2\Phi)\, \mathrm{d}\vec{x}^2,\quad \Phi \ll 1,$$

tenemos

$$S = -m \int \mathrm{d}t \sqrt{(1 + 2\Phi) - (1 - 2\Phi)v^2} \simeq \int \mathrm{d}t \left(-m + \frac{1}{2}mv^2 - m\Phi + O(\Phi^2, \Phi v^2) \right),$$

donde $v = |\mathrm{d}\vec{x}/\mathrm{d}t|$. Es la acción newtoniana de una
partícula de masa $m$ en el potencial $\Phi$, con energía potencial $m\Phi$.

## La ecuación geodésica

Considere una curva $x^\mu(\lambda)$ en un espacio-tiempo general con métrica
$g_{\mu\nu}(t, \vec{x})$:

{{< svg src="variacion-curva.typ" alt="Una curva del espacio-tiempo entre dos eventos fijos y una variación de esa curva que comparten los extremos." caption="Curva x^μ(λ) entre los eventos p y q y una variación suya con los mismos extremos." >}}

**Definición (geodésica).** La geodésica es la curva preferida para la cual la
acción es un extremo ($\delta S = 0$):

$$\frac{d^2 x^\mu}{d\lambda^2} + \Gamma^\mu_{\alpha\beta} \frac{dx^\alpha}{d\lambda} \frac{dx^\beta}{d\lambda} = 0,$$

donde $\Gamma^\mu_{\alpha\beta}$ es el **símbolo de Christoffel**:

$$\Gamma^\mu_{\alpha\beta} = \frac{1}{2}g^{\mu\lambda} (\partial_\alpha g_{\beta\lambda} + \partial_\beta g_{\alpha\lambda} -\partial_\lambda g_{\alpha\beta}),$$

con $\partial_\alpha$ la derivada parcial respecto a las coordenadas $x^\alpha$.
Aquí $\Gamma$ es solo una abreviatura de esa combinación de derivadas de la
métrica. En [Conexión y
curvatura]({{< relref "/apuntes/relatividad-general/4-curvatura" >}}) se ve que
son los coeficientes de la conexión de Levi-Civita.

_Demostración._ Para una métrica general $g_{\mu\nu}$, la acción
$S[x^\mu(\lambda)]$ es

$$S[x^\mu(\lambda)] = -m \int \mathrm{d}\lambda\, \sqrt{-g_{\mu\nu} \frac{dx^\mu}{d\lambda} \frac{dx^\nu}{d\lambda}}.$$

Considerando $x^\mu \to x^\mu + \delta x^\mu$, con $\delta S = S[x^\mu + \delta
x^\mu] - S[x^\mu]$:

$$\begin{aligned} \delta \int \mathrm{d}\tau &= \frac{1}{2}\int \mathrm{d}\lambda \left(-g_{\mu\nu} \frac{dx^\mu}{d\lambda} \frac{dx^\nu}{d\lambda}\right)^{-1/2} \left[-\delta g_{\mu\nu} \dot{x}^\mu \dot{x}^\nu - 2 g_{\mu\nu}\, \mathrm{d}(\delta x^\mu) \dot{x}^\nu\right] \\ \delta S &= \frac{1}{2}\int \mathrm{d}\lambda \left\{-\partial_\lambda g_{\mu\nu} \dot{x}^\mu \dot{x}^\nu \delta x^\lambda +\,2 g_{\mu\nu} \ddot{x}^\nu \delta x^\mu + \partial_\lambda g_{\mu\nu} \dot{x}^\lambda \dot{x}^\nu \delta x^\mu\right\}, \end{aligned}$$

donde usamos $\delta g_{\mu\nu} = \partial_\lambda g_{\mu\nu}\, \delta
x^\lambda$ e integramos por partes el término con $\delta \dot{x}^\mu$.
Agrupando:

$$\delta S = \int \mathrm{d}\lambda \left\{g_{\mu\nu} \ddot{x}^\nu + \frac{1}{2}(\partial_\lambda g_{\mu\nu} + \partial_\nu g_{\mu\lambda} -\partial_\mu g_{\nu\lambda})\, \dot{x}^\nu \dot{x}^\lambda\right\} \delta x^\mu = 0.$$

Escribiendo $\Gamma^\mu_{\nu\lambda} = \frac{1}{2}g^{\mu\rho} (\partial_\lambda
g_{\rho\nu} + \partial_\nu g_{\rho\lambda} -\partial_\rho g_{\nu\lambda})$:

$$\delta S = \int \mathrm{d}\lambda\, g_{\mu\nu} \left(\ddot{x}^\nu + \Gamma^\nu_{\rho\lambda} \dot{x}^\rho \dot{x}^\lambda\right) \delta x^\mu = 0.$$

Para variaciones arbitrarias $\delta x^\mu$, $\delta S = 0$ exige

$$\frac{d^2 x^\nu}{d\lambda^2} + \Gamma^\nu_{\rho\lambda} \frac{dx^\rho}{d\lambda} \frac{dx^\lambda}{d\lambda} = 0,$$

la ecuación geodésica.

**Nota.** El lagrangiano cuadrático

$$L = -g_{\mu\nu} \frac{dx^\mu}{d\lambda} \frac{dx^\nu}{d\lambda}$$

da la misma ecuación geodésica que la acción $S = -m\int \mathrm{d}\tau$, cuando
$\lambda$ es un parámetro afín (por ejemplo, el tiempo propio $\tau$).

## Cantidades conservadas

Si $L$ no depende explícitamente de $\lambda$, $\frac{\partial L}{\partial
\lambda} = 0$, entonces

$$\begin{aligned} \frac{dL}{d\lambda} &= \frac{\partial L}{\partial \lambda} + \frac{dx^\mu}{d\lambda} \frac{\partial L}{\partial x^\mu} + \frac{d\dot{x}^\mu}{d\lambda} \frac{\partial L}{\partial \dot{x}^\mu} = \dot{x}^\mu \frac{d}{d\lambda}\left( \frac{\partial L}{\partial \dot{x}^\mu}\right) + \frac{d\dot{x}^\mu}{d\lambda} \frac{\partial L}{\partial \dot{x}^\mu} \\ &= \frac{d}{d\lambda}\left(\frac{\partial L}{\partial \dot{x}^\mu} \dot{x}^\mu\right), \end{aligned}$$

de donde

$$0 = \frac{d}{d\lambda}\left(L - \frac{\partial L}{\partial \dot{x}^\mu} \dot{x}^\mu\right).$$

Como $L$ es cuadrática en las velocidades, $\frac{\partial L}{\partial
\dot{x}^\mu} \dot{x}^\mu = 2L$, y la cantidad conservada es

$$H = L - \frac{\partial L}{\partial \dot{x}^\mu} \dot{x}^\mu = -L = g_{\mu\nu} \frac{dx^\mu}{d\lambda} \frac{dx^\nu}{d\lambda}.$$

Es decir, la norma de la velocidad se conserva a lo largo de la geodésica.

Si $g_{\mu\nu}$ no depende de alguna coordenada $x^\alpha$ ($\partial_\alpha
g_{\mu\nu} = 0$), las ecuaciones de Euler-Lagrange dan

$$\begin{aligned} \frac{d}{d\lambda}\left(\frac{\partial L}{\partial \dot{x}^\alpha}\right) -\frac{\partial L}{\partial x^\alpha} &= 0 \\ \frac{d}{d\lambda}\left(-2 g_{\alpha\nu} \frac{dx^\nu}{d\lambda}\right) &= -\underbrace{\partial_\alpha g_{\mu\nu}}_{0} \frac{dx^\mu}{d\lambda} \frac{dx^\nu}{d\lambda} = 0. \end{aligned}$$

La cantidad conservada $-2 g_{\alpha\nu} \frac{dx^\nu}{d\lambda}$ es el momento
conjugado a la coordenada $x^\alpha$.

Este resultado es un caso de un hecho más general. Un campo vectorial $\xi$ es
un **vector de Killing** si su flujo preserva la métrica, es decir, si
$\nabla_\mu \xi_\nu + \nabla_\nu \xi_\mu = 0$. Si $\partial_\alpha g_{\mu\nu} =
0$, entonces $\partial_\alpha$ es un vector de Killing. Para una geodésica con
vector tangente $P^\mu = \frac{dx^\mu}{d\lambda}$, la cantidad $Q = \xi_\mu
P^\mu$ se conserva:

$$\frac{d Q}{d\lambda} = P^\mu P^\nu \nabla_\mu \xi_\nu + \xi_\nu P^\mu \nabla_\mu P^\nu = \frac{1}{2}P^\mu P^\nu (\nabla_\mu \xi_\nu + \nabla_\nu \xi_\mu) = 0,$$

porque $P^\mu \nabla_\mu P^\nu = 0$ en una geodésica. Las traslaciones
temporales dan la energía, las traslaciones espaciales dan el momento y las
rotaciones dan el momento angular.

## El límite newtoniano

Condiciones: partículas moviéndose lentamente, campo gravitacional débil y
estático. Para partículas con $v \ll 1$ la ecuación geodésica se reduce a

$$\frac{d^2 x^\mu}{d\tau^2} + \Gamma^\mu_{00} \left(\frac{dt}{d\tau}\right)^2 = 0.$$

Escribimos $g_{\mu\nu} = \eta_{\mu\nu} + h_{\mu\nu}$ y $g^{\mu\nu} =
\eta^{\mu\nu} - h^{\mu\nu}$, con $\|h_{\mu\nu}\| \ll 1$. A primer orden en
$h_{\mu\nu}$:

$$\Gamma^\mu_{00} = \frac{1}{2}g^{\mu\lambda} (\partial_0 g_{0\lambda} + \partial_0 g_{0\lambda} -\partial_\lambda g_{00}) = -\frac{1}{2}\eta^{\mu j} \partial_j h_{00}.$$

Para $\mu = 0$, la ecuación geodésica queda $\frac{d^2 t}{d\tau^2} = 0$, es
decir $\frac{dt}{d\tau}$ constante. Para $\mu = i$:

$$\frac{d^2 x^i}{d\tau^2} = \frac{1}{2}\partial^i h_{00} \left(\frac{dt}{d\tau}\right)^2,$$

donde al transformar $\tau \to t$ y definir $h_{00} = -2\Phi$ se obtiene la
ecuación de Newton:

$$\frac{d^2 \vec{x}}{dt^2} = -\vec{\nabla}\Phi.$$

## Geodésicas en la métrica de Schwarzschild

La métrica alrededor de un objeto de masa $M$ viene dada por

$$\mathrm{d}s^2 = -\left(1 - \frac{2GM}{r}\right)\mathrm{d}t^2 + \left(1 - \frac{2GM}{r}\right)^{-1}\mathrm{d}r^2 + r^2(\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2),$$

de donde extraemos las cantidades conservadas usando el lagrangiano

$$L = \left(1 - \frac{2GM}{r}\right)\dot{t}^2 - \left(1 - \frac{2GM}{r}\right)^{-1}\dot{r}^2 - r^2\dot{\theta}^2 - r^2\sin^2\theta\, \dot{\varphi}^2$$

y la ecuación de Euler-Lagrange

$$\frac{d}{d\lambda}\left(\frac{\partial L}{\partial \dot{x}^\mu}\right) -\frac{\partial L}{\partial x^\mu} = 0,\quad x^\mu \to \begin{cases} t, \\ r, \\ \theta, \\ \varphi. \end{cases}$$

Dado que $L$ no depende explícitamente de $t$ ni de $\varphi$:

$$\begin{aligned} \frac{d}{d\lambda}\left(\frac{\partial L}{\partial \dot{t}}\right) &= 0 \quad\Rightarrow\quad E = \frac{1}{2}\frac{\partial L}{\partial \dot{t}} = \left(1 - \frac{2GM}{r}\right)\dot{t} &&\text{(energía)}, \\ \frac{d}{d\lambda}\left(\frac{\partial L}{\partial \dot{\varphi}}\right) &= 0 \quad\Rightarrow\quad L_z = -\frac{1}{2}\frac{\partial L}{\partial \dot{\varphi}} = r^2\sin^2\theta\, \dot{\varphi} &&\text{(momento angular)}. \end{aligned}$$

La ecuación para $\theta$ es

$$\frac{d}{d\lambda}(r^2\dot{\theta}) = r^2\sin\theta\cos\theta\, \dot{\varphi}^2 \quad\Rightarrow\quad \ddot{\theta} = \frac{\cos\theta}{\sin^3\theta}\frac{L_z^2}{r^4} -\frac{2\dot{r}}{r}\dot{\theta}.$$

Para $\theta = \pi/2$ (plano ecuatorial), la norma del momento es constante y se
tiene

$$\varepsilon = \left(1 - \frac{2GM}{r}\right)\dot{t}^2 - \left(1 - \frac{2GM}{r}\right)^{-1}\dot{r}^2 - r^2\dot{\varphi}^2 = \begin{cases} 1 & \text{tipo tiempo}, \\ 0 & \text{nulo}. \end{cases}$$

Usando las cantidades conservadas:

$$\varepsilon = \left(1 - \frac{2GM}{r}\right)^{-1}E^2 - \left(1 - \frac{2GM}{r}\right)^{-1}\dot{r}^2 - \frac{L_z^2}{r^2},$$

esto es,

$$-E^2 + \dot{r}^2 + \left(1 - \frac{2GM}{r}\right) \left(\frac{L_z^2}{r^2} + \varepsilon\right) = 0,$$

que puede escribirse como

$$\frac{1}{2}\dot{r}^2 + V(r) = \mathcal{E},$$

donde $\mathcal{E} = E^2/2$ y $V(r)$ es el **potencial efectivo**:

$$V(r) = \frac{\varepsilon}{2} - \varepsilon \frac{GM}{r} + \frac{L_z^2}{2r^2} - \frac{L_z^2 GM}{r^3},$$

con $-\varepsilon GM/r$ el potencial newtoniano, $L_z^2/2r^2$ el potencial
centrífugo y $-L_z^2 GM/r^3$ la corrección de la relatividad general.

## Órbitas circulares

Una partícula se mueve en una órbita circular $r = r_c$ cuando
$\mathrm{d}V/\mathrm{d}r = 0$.

- Partículas sin masa ($\varepsilon =
  0$): $$V(r) = \frac{L_z^2}{2r^2} - \frac{L_z^2 GM}{r^3} \quad\Rightarrow\quad \frac{dV}{dr} = -\frac{L_z^2}{r^3} + \frac{3L_z^2 GM}{r^4} = 0,$$
  de donde $r_c = 3GM$ (la **esfera de fotones**).

  Nótese que no hay órbitas circulares para la luz en gravedad newtoniana. La
  evolución depende de cómo se compara $\mathcal{E}$ con $V_{\max} = V(r_c)$:

  - Para $\mathcal{E} < V_{\max}$, la luz emitida en $r < r_c$ no puede escapar
    a infinito, mientras que para $r \gg r_c$ la luz rebota en la barrera de
    potencial y regresa a infinito.
  - Para $\mathcal{E} > V_{\max}$, la energía supera la barrera: la luz emitida
    en $r < r_c$ puede escapar, y la emitida desde $r \gg r_c$ puede alcanzar
    $r = 0$.

- Partículas con masa ($\varepsilon =
  1$): $$V(r) = \frac{1}{2} - \frac{GM}{r} + \frac{L_z^2}{2r^2} - \frac{L_z^2 GM}{r^3} \quad\Rightarrow\quad \frac{dV}{dr} = \frac{GM}{r^2} - \frac{L_z^2}{r^3} + \frac{3L_z^2 GM}{r^4} = 0,$$
  entonces $$GM r_c^2 - L_z^2 r_c + 3GM L_z^2 = 0,\quad r_c^\pm(L) = \frac{L_z^2 \pm \sqrt{L_z^4 - 12(GM)^2 L_z^2}}{2GM}.$$

  Las soluciones dependen de $L_z^2$:

  - Para $L_z > \sqrt{12}\, GM$: órbitas estables en $r_c^+$ e inestables en
    $r_c^-$.
  - Para $L_z = \sqrt{12}\, GM$: las dos soluciones se reducen a una, $r_c =
    6GM$ (la órbita circular más interna).
  - Para $L_z < \sqrt{12}\, GM$: no hay órbitas circulares.

{{< svg src="orbitas-circulares.typ" alt="Radios de las órbitas circulares r_{c,+} (estable) y r_{c,-} (inestable) en función del momento angular L, que existen solo para L mayor que √12 GM." caption="Radios de las órbitas circulares de una partícula con masa en función de L." >}}

## Precesión de la órbita de Mercurio

La Relatividad General explica la precesión del perihelio de Mercurio.

{{< svg src="precesion-mercurio.typ" alt="Órbitas elípticas sucesivas de Mercurio alrededor del Sol, cada una con el perihelio girado respecto de la anterior (precesión exagerada)." caption="Precesión del perihelio: cada órbita gira un pequeño ángulo respecto de la anterior." >}}

Para expresar $r$ en función de $\varphi$ usamos

$$\frac{1}{2}\left(\frac{dr}{d\lambda}\right)^2 + \left(\frac{1}{2} - \frac{GM}{r} + \frac{L_z^2}{2r^2} - \frac{L_z^2 GM}{r^3}\right) = \mathcal{E}.$$

Con la regla de la cadena,

$$\left(\frac{dr}{d\lambda}\right)^2 = \left(\frac{d\varphi}{d\lambda}\right)^2 \left(\frac{dr}{d\varphi}\right)^2 = \frac{L_z^2}{r^4}\left(\frac{dr}{d\varphi}\right)^2,$$

la ecuación queda

$$\left(\frac{dr}{d\varphi}\right)^2 + \frac{r^4}{L_z^2} - \frac{2GM}{L_z^2}r^3 + r^2 - 2GMr = \frac{2\mathcal{E} r^4}{L_z^2}.$$

Cambiando variables a $u = \frac{L_z^2}{GMr}$, un radio inverso sin dimensiones
(en el límite newtoniano, $u = 1$ para una órbita circular):

$$\left(\frac{du}{d\varphi}\right)^2 + \frac{L_z^2}{(GM)^2} - 2u + u^2 - \frac{2(GM)^2 u^3}{L_z^2} = \frac{2\mathcal{E}L_z^2}{(GM)^2}.$$

Derivando respecto a $\varphi$:

$$\frac{d^2 u}{d\varphi^2} - 1 + u = \frac{3(GM)^2 u^2}{L_z^2},$$

que tiene la solución particular

$$u_1 = \frac{3(GM)^2}{L_z^2}\left[\left(1 + \frac{1}{2}e^2\right) + e\varphi\sin\varphi - \frac{1}{6}e^2\cos(2\varphi)\right].$$

Tenemos entonces

$$u = 1 + e\cos\varphi + \alpha e\varphi\sin\varphi \quad\Rightarrow\quad \alpha = \frac{3(GM)^2}{L_z^2} \ll 1,$$

esto es,

$$u \simeq 1 + e\cos\bigl((1 - \alpha)\varphi\bigr).$$

Durante cada órbita, el perihelio avanza $\Delta\varphi$:

$$\Delta\varphi = 2\pi\alpha = 6\pi \frac{(GM)^2}{L_z^2},$$

y para una órbita elíptica $L_z^2 \simeq GM(1 - e^2)a$:

$$\Delta\varphi = \frac{6\pi GM}{(1 - e^2)a}.$$

Para Mercurio, los parámetros relevantes son $GM_\odot =
1{,}48\times10^3\ \mathrm{m}$, $a = 5{,}79\times10^{10}\
\mathrm{m}$ y $e = 0{,}2056$:

$$\Delta\varphi_{\text{Mercurio}} = 5{,}01\times10^{-7}\ \mathrm{rad}/\text{órbita} = 0{,}103''/\text{órbita}.$$

Con el período $T = 88$ días, $\Delta\varphi_{\text{Mercurio}} =
43{,}0''$/siglo. La precesión total observada es de $574''$/siglo; de ella,
$532''$/siglo se debe a la atracción de los demás planetas. El exceso de
$574'' - 532'' \approx 43''$/siglo coincide con la predicción de la Relatividad
General.

## Desviación de la luz

La primera evidencia experimental de la Relatividad General provino de la
desviación de la luz de las estrellas de fondo al pasar cerca del Sol.

Para Schwarzschild tenemos la ecuación radial

$$\frac{1}{2}\dot{r}^2 + \frac{L_z^2}{2r^2}\left(1 - \frac{2GM}{r}\right) = \frac{E^2}{2}.$$

{{< svg src="deflexion-luz.typ" alt="Un rayo de luz llega desde la derecha a distancia b del Sol y se desvía hacia él; φ es el ángulo polar del fotón y φ∞ el ángulo de salida respecto del eje." caption="Geometría de la desviación de la luz por el Sol." >}}

Cambiando variables a $u = 1/r$ obtenemos la ecuación diferencial no homogénea

$$\frac{d^2 u}{d\varphi^2} + u = 3GM u^2,$$

cuya solución a primer orden es

$$u = \frac{1}{b}\sin\varphi + \frac{GM}{2b^2} (3 + 4\cos\varphi + \cos 2\varphi).$$

Para $\varphi = \varphi_\infty$ la luz escapa a $r = \infty$ ($u = 0$);
asumiendo que la desviación es pequeña,

$$\varphi_\infty \approx -\frac{4GM}{b}\quad\text{para el Sol}\quad b \approx R_\odot,$$

que corresponde a una desviación total de $\Delta\varphi \approx
8{,}5\times10^{-6}\ \mathrm{rad} \simeq 1{,}75''$. Eddington la midió en 1919
con una precisión baja: sus resultados iban de $1{,}6''$ a $2{,}0''$.

## Problemas

1. **Derivada covariante.**

   1. Sea $$T = T^{j_1 \cdots j_s}_{i_1 \cdots i_r}\, \mathrm{d}x^{i_1} \otimes \cdots \otimes \mathrm{d}x^{i_r} \otimes \frac{\partial}{\partial x^{j_1}} \otimes \cdots \otimes \frac{\partial}{\partial x^{j_s}}.$$
      Entonces $\nabla T$ puede escribirse localmente
      como $$\nabla T = W^{j_1 \cdots j_s}_{i\, i_1 \cdots i_r}\, \mathrm{d}x^i \otimes \mathrm{d}x^{i_1} \otimes \cdots \otimes \mathrm{d}x^{i_r} \otimes \frac{\partial}{\partial x^{j_1}} \otimes \cdots \otimes \frac{\partial}{\partial x^{j_s}}.$$
      Demuestre
      que $$W^{j_1 \cdots j_s}_{i\, i_1 \cdots i_r} = \frac{\partial T^{j_1 \cdots j_s}_{i_1 \cdots i_r}}{\partial x^i} +\sum_{m=1}^s \Gamma^{j_m}_{iq}\, T^{j_1 \cdots j_{m-1} q \cdots j_s}_{i_1 \cdots i_r} -\sum_{l=1}^r \Gamma^{p}_{i i_l}\, T^{j_1 \cdots j_s}_{i_1 \cdots i_{l-1} p\, i_{l+1} \cdots i_r}.$$
   2. Si escribimos $g = g_{ij}\, \mathrm{d}x^i \otimes \mathrm{d}x^j$, la
      métrica inducida sobre $T^{\ast}M$ es $g^{-1} = g^{ij}
      \frac{\partial}{\partial x^i} \otimes \frac{\partial}{\partial x^j}$,
      donde $(g^{ij})$ es la inversa de $(g_{ij})$. Para $S = S_{ij}\,
      \mathrm{d}x^i \otimes \mathrm{d}x^j$ y $T = T_{kl}\, \mathrm{d}x^k \otimes
      \mathrm{d}x^l$, su producto interno
      es $$\langle S, T \rangle_g = g(S, T) = S_{ij} T_{kl}\, g(\mathrm{d}x^i \otimes \mathrm{d}x^j, \mathrm{d}x^k \otimes \mathrm{d}x^l) = g^{ik} g^{jl} S_{ij} T_{kl}.$$
      Para cualquier tensor $T \in \Gamma(M, T^{\ast}M \otimes T^{\ast}M)$, la
      **traza** se define como $\operatorname{tr}_g T := g^{ij} T_{ij}$. Para
      $S, T \in \Gamma(M, T^{\ast}M \otimes T^{\ast}M)$ y $X \in \Gamma(M, TM)$,
      demuestre
      que $$X\bigl(g(S, T)\bigr) = g(\nabla_X S, T) + g(S, \nabla_X T).$$ En
      particular, si $S = g$, demuestre que $X(\operatorname{tr}_g T) = \langle
      g, \nabla_X T \rangle_g$, que localmente
      es $$\nabla_{\partial/\partial x^i}(\operatorname{tr}_g T) = g^{kl}(\nabla_i T_{kl}).$$
   3. Sea $\mathrm{d}\,\mathrm{vol} = \sqrt{\det(g_{mn})}\, \mathrm{d}x^1 \cdots
      \mathrm{d}x^n$ la forma de volumen. Demuestre
      que $$\frac{\partial\sqrt{\det(g_{mn})}}{\partial x^j} = \frac{\sqrt{\det(g_{mn})}}{2} g^{pq} \frac{\partial g_{pq}}{\partial x^j},\quad \frac{\partial \log\det(g_{mn})}{\partial x^j} = g^{pq} \frac{\partial g_{pq}}{\partial x^j},$$
      es decir, el elemento de volumen
      satisface $$\frac{\partial}{\partial x^j}\, \mathrm{d}\,\mathrm{vol} = \frac{1}{2}\frac{\partial \log\det(g_{mn})}{\partial x^j}\, \mathrm{d}\,\mathrm{vol} = \frac{1}{2}g^{pq} \frac{\partial g_{pq}}{\partial x^j}\, \mathrm{d}\,\mathrm{vol}.$$

2. **Tensor de Riemann.**

   1. Demuestre la expresión del tensor de Riemann en términos de los símbolos
      de Christoffel usando dos métodos distintos (por ejemplo, el conmutador de
      derivadas covariantes y la variación de la conexión).
   2. Demuestre las propiedades de simetría del tensor de curvatura de Riemann.
   3. Demuestre
      que $$R_{ijkl} = \frac{1}{2}\left( \frac{\partial^2 g_{jl}}{\partial x^i \partial x^k} + \frac{\partial^2 g_{ik}}{\partial x^j \partial x^l} - \frac{\partial^2 g_{il}}{\partial x^j \partial x^k} - \frac{\partial^2 g_{jk}}{\partial x^i \partial x^l}\right) + g_{pq}(\Gamma^p_{ik} \Gamma^q_{jl} - \Gamma^p_{il} \Gamma^q_{jk}).$$
   4. Demuestre la identidad de Ricci para $T = T^{j_1 \cdots j_s}_{i_1 \cdots
      i_r}\, \mathrm{d}x^{i_1} \otimes \cdots \otimes \mathrm{d}x^{i_r} \otimes
      \partial_{j_1} \otimes \cdots \otimes
      \partial_{j_s}$: $$\begin{aligned} \nabla_k \nabla_l T^{j_1 \cdots j_s}_{i_1 \cdots i_r} - \nabla_l \nabla_k T^{j_1 \cdots j_s}_{i_1 \cdots i_r} ={}& \sum_{m=1}^s R^{j_m}_{klp}\, T^{j_1 \cdots j_{m-1} p\, j_{m+1} \cdots j_s}_{i_1 \cdots i_r} \\ &- \sum_{t=1}^r R^{q}_{kl i_t}\, T^{j_1 \cdots j_s}_{i_1 \cdots i_{t-1} q\, i_{t+1} \cdots i_r}. \end{aligned}$$

3. **Cálculos en coordenadas locales.** Sea $M$ una variedad suave de dimensión
   $n$ con métrica riemanniana $g$ dada en coordenadas locales $(x^1, \dots,
   x^n)$
   por $$g = \sum_{i,j=1}^n g_{ij}\, \mathrm{d}x^i \otimes \mathrm{d}x^j, \quad g_{ij} = \delta_{ij} + \frac{x_i x_j}{K^2 - \sum_{i=1}^n (x^i)^2},$$
   donde $K^2 - \sum_{i=1}^n (x^i)^2 > 0$ y $K$ es una constante. Calcule
   $\Gamma^k_{ij}$, $R_{ijkl}$, $R_{ij}$ y la curvatura escalar $R$ de $(M, g)$.
   Use $R_{ij} = R^k_{ikj} = g^{kl} R_{likj}$ y $R = g^{ij} R_{ij}$.

4. **Geodésicas sobre $S^2$.** El tensor métrico sobre una 2-esfera de radio $R$
   es $$\mathrm{d}s^2 = R^2(\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2).$$

   1. Determine todos los símbolos de Christoffel.
   2. Demuestre que las ecuaciones geodésicas concuerdan con las ecuaciones de
      Euler-Lagrange del
      lagrangiano $$\mathcal{L} = \frac{1}{2}(\dot{\theta}^2 + \sin^2\theta\, \dot{\varphi}^2).$$
   3. Demuestre que el círculo máximo $(\theta(\tau), \varphi(\tau)) = (\tau,
      \varphi_0)$ satisface la ecuación de las geodésicas.

5. **Vectores de Killing.** Considere una transformación infinitesimal $x^\mu
   \to x^\mu + \xi^\mu$. Demuestre que si el generador $\xi^\mu$ satisface la
   ecuación (el punto y coma denota derivada
   covariante) $$\xi^{\mu;\nu} + \xi^{\nu;\mu} = 0,$$ entonces la métrica es
   invariante bajo la transformación. Esta es la **ecuación de Killing** y sus
   soluciones son los **vectores de Killing**.

   1. Argumente por qué la existencia de vectores de Killing en un
      espacio-tiempo implica la presencia de una simetría. _Sugerencia:_
      considere sistemas de coordenadas adecuados donde la simetría se
      manifieste.
   2. Sea $\mathbf{g} = g_{\mu\nu}\, \mathrm{d}x^\mu \otimes \mathrm{d}x^\nu$ un
      tensor métrico. Suponga que todas las componentes $g_{\mu\nu}$ son
      independientes de una coordenada, $\partial_\kappa g_{\mu\nu} = 0$ para
      algún $\kappa \in [0, 3]$. Muestre que $\xi^\mu \partial_\mu :=
      \partial_\kappa$ es un vector de Killing.
   3. Considere la métrica de Minkowski en coordenadas
      cartesianas, $$g_{\mu\nu}\, \mathrm{d}x^\mu \mathrm{d}x^\nu = -\mathrm{d}t^2 + \mathrm{d}x^2 + \mathrm{d}y^2 + \mathrm{d}z^2.$$
      Sea $f_{\mu\nu} := \xi_{\mu;\nu} = \xi_{\mu,\nu}$ un tensor. Pruebe que es
      antisimétrico, $f_{\mu\nu} = -f_{\nu\mu}$, y que satisface
      $f_{\mu\nu,\sigma} = -f_{\sigma\mu,\nu}$. Usando permutaciones cíclicas de
      los índices, muestre que $f_{\mu\nu,\sigma} = 0$ y por lo tanto
      $f_{\mu\nu}$ es constante. A partir de esto, muestre que los vectores de
      Killing son de la forma $\xi_\mu = f_{\mu\nu} x^\nu + b_\mu$, con
      $f_{\mu\nu}$ y $b_\mu$ constantes. ¿Cuántos vectores de Killing
      independientes pueden construirse? ¿Puede identificar las simetrías
      asociadas a cada uno?
   4. Considere la métrica de
      Schwarzschild, $$g_{\mu\nu}\, \mathrm{d}x^\mu \mathrm{d}x^\nu = -\left(1 - \frac{2M}{r}\right)\mathrm{d}t^2 + \left(1 - \frac{2M}{r}\right)^{-1}\mathrm{d}r^2 + r^2(\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2),$$
      donde $M$ es la masa del objeto central (en unidades con $G = 1$).
      Identifique por inspección al menos dos vectores de Killing, determine sus
      componentes covariantes $\xi_\mu$ y contravariantes $\xi^\mu$, calcule sus
      normas y explique a qué simetrías están asociados.
