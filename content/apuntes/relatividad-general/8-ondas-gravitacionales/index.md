---
title: "Ondas gravitacionales"
description:
  "Gravedad linealizada, el gauge de de Donder, las soluciones de onda plana con
  sus dos polarizaciones, la desviación geodésica y la radiación por una fuente."
lead:
  "Gravedad linealizada, el gauge de de Donder, las soluciones de onda plana con
  sus dos polarizaciones, la desviación geodésica y la radiación por una fuente."
date: 2023-05-06T00:00:00
draft: false
weight: 80
contributors: ["richard-avalos"]
types: ["física"]
---

## Gravedad linealizada

La expansión a primer orden sobre una métrica plana se escribe como

$$g_{\mu\nu} = \eta_{\mu\nu} + h_{\mu\nu}\quad\text{con}\quad \|h_{\mu\nu}\| \ll 1,$$

donde $h_{\mu\nu}$ es la perturbación sobre $\eta_{\mu\nu}$. La inversa de
$g_{\mu\nu}$ viene dada por

$$\begin{aligned} g^{\mu\nu} &= \eta^{\mu\nu} - h^{\mu\nu}, \\ g^{\mu\alpha}g_{\mu\beta} &= (\eta^{\mu\alpha} - h^{\mu\alpha}) (\eta_{\mu\beta} + h_{\mu\beta}), \\ \delta^\alpha_\beta &= \delta^\alpha_\beta + \eta^{\mu\alpha}h_{\mu\beta} - h^{\mu\alpha}\eta_{\mu\beta} + \mathcal{O}(h^2), \\ \eta^{\mu\alpha}h_{\mu\beta} &\equiv h^{\mu\alpha}\eta_{\mu\beta}. \end{aligned}$$

Vemos que $\eta^{\mu\alpha}$ mapea las componentes covariantes de $h_{\mu\beta}$
en sus componentes contravariantes a primer orden en $h$: $h^\alpha_\beta \equiv
\eta^{\alpha\mu}h_{\mu\beta}$. Por lo tanto, la métrica $\eta_{\mu\nu}$ puede
usarse para subir los índices de la perturbación $h_{\mu\nu}$.

Los símbolos de Christoffel son

$$\Gamma^\alpha_{\beta\gamma} = \frac{1}{2}\eta^{\alpha\lambda} (\partial_\beta h_{\lambda\gamma} + \partial_\gamma h_{\beta\lambda} -\partial_\lambda h_{\beta\gamma}),$$

y el tensor de Riemann a primer orden en $h$:

$$\begin{aligned} R^\sigma_{\mu\rho\nu} &= \partial_\rho\Gamma^\sigma_{\mu\nu} - \partial_\nu\Gamma^\sigma_{\mu\rho} + \underbrace{\Gamma^\lambda_{\mu\nu}\Gamma^\sigma_{\rho\lambda} - \Gamma^\lambda_{\rho\mu}\Gamma^\sigma_{\nu\lambda}}_{\mathcal{O}(h^2)} \\ &= \frac{1}{2}\eta^{\sigma\lambda} (\partial_\rho\partial_\mu h_{\nu\lambda} - \partial_\rho\partial_\lambda h_{\mu\nu} - \partial_\nu\partial_\mu h_{\rho\lambda} + \partial_\nu\partial_\lambda h_{\mu\rho}), \end{aligned}$$

de donde el tensor de Ricci y el escalar de Ricci:

$$\begin{aligned} R_{\mu\nu} &= \frac{1}{2}(\partial^\lambda\partial_\mu h_{\nu\lambda} -\square h_{\mu\nu} + \partial^\lambda\partial_\nu h_{\mu\lambda} -\partial_\mu\partial_\nu h^\lambda_\lambda), \\ R &= \partial^\mu\partial^\nu h_{\mu\nu} - \square h^\lambda_\lambda. \end{aligned}$$

Las ecuaciones de Einstein se reducen a

$$\frac{1}{2}\left\{\partial^\lambda\partial_\mu h_{\nu\lambda} + \partial^\lambda\partial_\nu h_{\mu\lambda} - \square h_{\mu\nu} - \partial_\mu\partial_\nu h - (\partial^\rho\partial^\sigma h_{\rho\sigma} - \square h^\lambda_\lambda)\eta_{\mu\nu}\right\} = 8\pi G\, T_{\mu\nu}(\vec{x}, t),$$

para una fuente de energía $T_{\mu\nu}$ que varía con $t$.

### Simetría de gauge

Bajo transformaciones infinitesimales $x^\mu \to x^\mu + \xi^\mu$, la métrica
$g_{\mu\nu}$ cambia por

$$\begin{aligned} \delta g_{\mu\nu} &= \nabla_\mu\xi_\nu + \nabla_\nu\xi_\mu \\ \delta(\eta_{\mu\nu} + h_{\mu\nu}) &= \partial_\mu\xi_\nu + \partial_\nu\xi_\mu - \underbrace{\Gamma^\alpha_{\mu\nu}\xi_\alpha}_{\mathcal{O}(h\xi)} - \underbrace{\Gamma^\alpha_{\nu\mu}\xi_\alpha}_{\mathcal{O}(h\xi)} \\ \delta h_{\mu\nu} &= \partial_\mu\xi_\nu + \partial_\nu\xi_\mu. \end{aligned}$$

Luego:

$$h_{\mu\nu} \to h_{\mu\nu} + \partial_\mu\xi_\nu + \partial_\nu\xi_\mu.$$

En analogía con el electromagnetismo, se puede imponer un gauge para fijar las
componentes de $h_{\mu\nu}$. Usando el **gauge de de Donder**:

$$\begin{aligned} g^{\mu\nu}\Gamma^\sigma_{\mu\nu} &= 0 \\ \eta^{\mu\nu}\left\{\frac{1}{2}\eta^{\sigma\rho} (\partial_\mu h_{\rho\nu} + \partial_\nu h_{\rho\mu} -\partial_\rho h_{\mu\nu})\right\} &= 0 \\ \partial^\nu h^\sigma_\nu + \partial^\mu h^\sigma_\mu - \partial^\sigma h^\lambda_\lambda &= 0 \\ \partial^\nu h_{\nu\sigma} - \frac{1}{2}\partial_\sigma h &= 0. \end{aligned}$$

Las ecuaciones de Einstein en este gauge se reducen a

$$\square h_{\mu\nu} - \frac{1}{2}\square h\, \eta_{\mu\nu} = -16\pi G\, T_{\mu\nu}.$$

Definiendo la **perturbación de traza inversa** $\bar{h}_{\mu\nu} = h_{\mu\nu} -
\frac{1}{2}h\eta_{\mu\nu}$:

$$\square\bar{h}_{\mu\nu} = -16\pi G\, T_{\mu\nu},$$

una ecuación de onda.

### Límite newtoniano

En este límite $h_{\mu\nu}(\vec{x}, t) = h(\vec{x})$ (fuente estática):

$$\square\bar{h}_{\mu\nu} = -16\pi G\, T_{\mu\nu} \quad\Rightarrow\quad \nabla^2\bar{h}_{\mu\nu} = -16\pi G\, T_{\mu\nu}.$$

Escogiendo $\bar{h}_{00} = -4\Phi(\vec{x})$ y $\bar{h}_{0i} = h_{ij} = 0$:

$$-4\nabla^2\Phi(\vec{x}) = -16\pi G\rho \quad\Rightarrow\quad \nabla^2\Phi(\vec{x}) = 4\pi G\rho,$$

que es la ecuación de Poisson. El elemento de línea en este límite,

$$\mathrm{d}s^2 = -(1 + 2\Phi(\vec{x}))\mathrm{d}t^2 + (1 - 2\Phi(\vec{x}))\mathrm{d}\vec{x}^2,$$

coincide con el caso de la gravedad newtoniana.

## Soluciones de la ecuación de onda

Para la ecuación en el vacío $\square\bar{h}_{\mu\nu} = 0$, las soluciones son

$$\bar{h}_{\mu\nu} = \mathrm{Re}\left(A_{\mu\nu} e^{ik_\mu x^\mu}\right),$$

donde $k_\mu$ debe ser un vector nulo:

$$k_\mu k^\mu = 0,$$

con $k^\mu = (\omega, \vec{k})$ y $\omega$ la frecuencia de las ondas
gravitacionales:

$$\omega = \pm|\vec{k}|\quad\text{y}\quad \frac{d\omega}{d|\vec{k}|} = 1,$$

por lo que las ondas gravitacionales viajan a la velocidad de la luz.

La matriz $A_{\mu\nu}$ define la amplitud de la onda gravitacional con 10
componentes, reducibles a 2 componentes independientes que definen la
polarización de las ondas gravitacionales.

En el gauge de de Donder, la condición $\partial^\mu\bar{h}_{\mu\nu} = 0$
implica

$$k^\mu A_{\mu\nu} = 0,$$

que define la polarización como transversal a la dirección de propagación: 4
vínculos sobre $A_{\mu\nu}$. Sin embargo, $A_{\mu\nu}$ todavía satisface la
libertad de gauge

$$\bar{h}_{\mu\nu} \to \bar{h}_{\mu\nu} + \partial_\mu\xi_\nu + \partial_\nu\xi_\mu,$$

y para $\partial^\mu h_{\mu\nu} = 0$, $\xi_\mu$ satisface $\square\xi_\mu = 0$,
con $\xi_\mu = \varepsilon_\mu e^{i\tilde{k}_\mu x^\mu}$. Entonces, para
$\bar{h}_{\mu\nu} = A_{\mu\nu}e^{ik_\mu x^\mu}$, en el plano transverso:

$$A_{\mu\nu} \to A_{\mu\nu} + i(\tilde{k}_\mu\varepsilon_\nu + \tilde{k}_\nu\varepsilon_\mu - \tilde{k}^\sigma\varepsilon_\sigma\eta_{\mu\nu}),$$

por lo que podemos escoger $A_{0\mu} = 0$ y $A^\mu_\mu = 0$, condiciones que
dejan a $A_{\mu\nu}$ en el **gauge transverso y sin traza** (TT).

Las soluciones para $\bar{h}_{\mu\nu}$ en este gauge, en la dirección $\hat{z}$,
se escriben como

$$\bar{h}^{TT}_{\mu\nu}(t, z) = \begin{pmatrix} 0 & 0 & 0 & 0 \\ 0 & h_+ & h_\times & 0 \\ 0 & h_\times & -h_+ & 0 \\ 0 & 0 & 0 & 0 \end{pmatrix}\cos\bigl(\omega(t - z)\bigr).$$

En términos del elemento de línea $\mathrm{d}s^2$:

$$\begin{aligned} \mathrm{d}s^2 &= -\mathrm{d}t^2 + \mathrm{d}z^2 + \bigl[1 + h_+\cos(\omega t - \omega z)\bigr]\mathrm{d}x^2 + \bigl[1 - h_+\cos(\omega(t - z))\bigr]\mathrm{d}y^2 \\ &\quad + 2h_\times\cos\bigl(\omega(t - z)\bigr) \mathrm{d}x\, \mathrm{d}y. \end{aligned}$$

En general, podemos introducir el proyector $\Lambda_{ijkl}$ de la forma

$$\Lambda_{ijkl}(\hat{n}) = P_{ik}P_{jl} - \frac{1}{2}P_{ij}P_{kl},\quad P_{il} = \delta_{il} - n_i n_l.$$

Este proyector permite encontrar $\bar{h}^{TT}_{ij}$ en el gauge transverso sin
traza dada una solución de onda plana $h_{\mu\nu}$ en el gauge de de Donder:

$$h^{TT}_{ij} = \Lambda_{ijkl}h_{kl}.$$

$\Lambda_{ijkl}$ satisface las siguientes propiedades:

- $\Lambda_{ijkl}\Lambda_{klmn} = \Lambda_{ijmn}$.
- $n^i\Lambda_{ijkl} = 0$; $n^j\Lambda_{ijkl} = 0$.
- $\Lambda_{iikl} = 0$; $\Lambda_{ijkk} = 0$.

Para estudiar el efecto de una onda gravitacional sobre varias partículas usamos
la ecuación de la desviación geodésica:

$$\frac{D^2 B^\mu}{D\tau^2} = -R^\mu_{\nu\rho\sigma}U^\nu U^\sigma B^\rho \quad\text{con}\quad \frac{D}{D\tau} = T^\alpha\nabla_\alpha,$$

donde $B^\mu$ es el vector de separación entre geodésicas vecinas. A primer
orden en $h$, aproximamos $U^\mu \simeq (1, 0, 0, 0)$ y $\mathrm{d}\tau \approx
\mathrm{d}t$:

$$\frac{d^2 B^\mu}{dt^2} = -R^\mu_{0\rho 0}B^\rho.$$

Usando la condición $h_{\mu 0} = 0$, las componentes no nulas del tensor de
Riemann son

$$R^\mu_{0\rho 0} = -\frac{1}{2}\partial_0^2 h^\mu_\rho,$$

y la ecuación de la desviación geodésica para $B^\mu$ queda, a primer orden en
$h_{\mu\nu}$:

$$\frac{d^2 B^\mu}{dt^2} = \frac{1}{2}\frac{d^2 h^\mu_\rho}{dt^2}B^\rho.$$

En el plano $z = 0$, para $h_{\mu\rho} = A^{(+)}_{\mu\rho}e^{i\omega t}$:

$$\begin{aligned} \frac{d^2 B^1}{dt^2} &= -\frac{\omega^2}{2}h_+ e^{i\omega t}B^1, \\ \frac{d^2 B^2}{dt^2} &= +\frac{\omega^2}{2}h_+ e^{i\omega t}B^2, \end{aligned}$$

que tiene soluciones para $h_+ \ll 1$ (primer orden en $h$), donde hemos usado
la forma matricial de $h_{\mu\nu}$ después de fijar el calibre:

$$\begin{aligned} B^1(t) &= B^1(0)\left(1 + \frac{1}{2}h_+ e^{i\omega t} + \mathcal{O}(h^2)\right), \\ B^2(t) &= B^2(0)\left(1 - \frac{1}{2}h_+ e^{i\omega t} + \mathcal{O}(h^2)\right). \end{aligned}$$

Si en $t = 0$ las geodésicas con separación $B^\mu$ forman un círculo,
$(B^1(0))^2 + (B^2(0))^2 = R^2$, entonces, como $B^1$ y $B^2$ son separables en
la ecuación de la desviación geodésica, el modo $h_+$ corresponde a oscilaciones
de estas geodésicas de la forma:

{{< img src="polarizacion-onda.png" alt="Un anillo de partículas de prueba que se deforma en elipses alternadas cuando pasa una onda gravitacional de polarización más." caption="Oscilación de un anillo de partículas al pasar una onda gravitacional. (Sean Carroll)" class="mx-auto block w-2/3" >}}

Adicionalmente, como en electromagnetismo, es posible definir la polarización
circular derecha o izquierda usando

$$h_R = \frac{1}{\sqrt{2}}(h_+ + ih_\times),\quad h_L = \frac{1}{\sqrt{2}}(h_+ - ih_\times).$$

## Producción de ondas gravitacionales

Para estudiar la producción de ondas gravitacionales consideramos la ecuación no
homogénea de $h_{\mu\nu}$:

$$\square\bar{h}_{\mu\nu} = -16\pi G\, T_{\mu\nu},\quad \bar{h}_{\mu\nu} = h_{\mu\nu} - \frac{1}{2}\eta_{\mu\nu}h.$$

Para una fuente de materia moviéndose a velocidades no relativistas, la solución
viene dada por

$$\bar{h}_{\mu\nu}(t, \vec{x}) = 4G\int_\Sigma \mathrm{d}^3 y\, \frac{T_{\mu\nu}(t_r, \vec{y})}{|\vec{x} - \vec{y}|},$$

donde $\Sigma$ es la región donde $T_{\mu\nu}$ está definido y $t_r$ es el
**tiempo retardado**, que aparece al encontrar la función de Green del problema
homogéneo:

$$t_r = t - |\vec{x} - \vec{y}|.$$

{{< img src="cono-retardado.png" alt="Geometría del cono de luz pasado del punto de observación: la fuente se integra sobre la sección del cono retardado." caption="Geometría del cono de luz en el pasado del punto de observación. (Michele Maggiore)" class="mx-auto block w-2/3" >}}

La función de Green del problema homogéneo es

$$G(x - y) = -\frac{1}{4\pi}\frac{1}{|\vec{x} - \vec{y}|}\, \delta(t_r - t).$$

La cantidad $|\vec{x} - \vec{y}|$ se puede expandir:

$$\begin{aligned} |\vec{x} - \vec{y}| &= r - \frac{\vec{x}\cdot\vec{y}}{r} \quad\text{con}\quad r = |\vec{x}| \gg d, \\ \frac{1}{|\vec{x} - \vec{y}|} &= \frac{1}{r} + \frac{\vec{x}\cdot\vec{y}}{r^3} + \mathcal{O}\left(\frac{d^2}{r}\right), \end{aligned}$$

donde $d$ es el tamaño de la fuente. Además,

$$T_{\mu\nu}(t_r, \vec{y}) = T_{\mu\nu}(t - r, \vec{y}) + \frac{d}{dt}T_{\mu\nu}(t - r, \vec{y})\, \frac{\vec{x}\cdot\vec{y}}{r},$$

expansión válida si $\dot{T}_{\mu\nu} \ll T_{\mu\nu}$. A primer orden:

$$\bar{h}_{\mu\nu}(t, \vec{x}) = \frac{4G}{r}\int_\Sigma \mathrm{d}^3 y\, T_{\mu\nu}(t - r, \vec{y}) + \mathcal{O}\left(\left(\frac{d}{r}\right)^2\right),$$

y las componentes espaciales de $\bar{h}_{\mu\nu}$ son

$$\bar{h}_{ij}(t, \vec{x}) \approx \frac{4G}{r}\int_\Sigma \mathrm{d}^3 y\, T_{ij}(t - r, \vec{y}).$$

Escribiendo $T_{ij}$ en términos de derivadas:

$$\begin{aligned} T_{ij} &= T_{ik}\delta^k_j + \partial^k T_{ik}\, y_j - \partial^k T_{ik}\, y_j \\ &= T_{ik}\partial^k y_j + \partial^k T_{ik}\, y_j - \partial^k T_{ik}\, y_j \\ &= \partial^k(T_{ik}y_j) - \partial^k T_{ik}\, y_j. \end{aligned}$$

## Problemas

1. **Parámetros en inflación.** Derive algunas identidades útiles que involucran
   los parámetros de desaceleración durante la inflación en tiempo conforme
   $\tau$.

   1. Demuestre que $\frac{d}{d\tau}\left(\frac{1}{aH}\right) = \varepsilon -
      1$.
   2. Muestre que el factor de Hubble satisface $4\pi G\dot{\varphi}^2 =
      \varepsilon H^2$.
   3. Usando las definiciones de $\varepsilon$ y $\delta$, demuestre que
      $\frac{d\varepsilon}{dt} = -2aH\varepsilon(\varepsilon + \delta)$.
   4. Exprese los parámetros de desaceleración $\varepsilon$ y $\delta$ en
      términos del potencial $V$ y sus derivadas respecto a $\varphi$. Demuestre
      que $$\varepsilon = \frac{1}{16\pi G}\left(\frac{V'}{V}\right)^2, \quad \delta = -\varepsilon + \frac{1}{8\pi G}\frac{V''}{V},$$
      donde las primas denotan derivadas respecto a $\varphi$.

2. **Usando el campo de Higgs como inflatón.** Estudiemos si el campo de Higgs
   puede usarse para inflación.

   1. Sea el potencial del bosón de
      Higgs $$V(\varphi) = \lambda(\varphi^2 - v^2)^2,$$ donde $v =
      246\ \mathrm{GeV}$. Dibuje el potencial e indique las regiones donde
      podría ocurrir la inflación de lento decaimiento (_slow-roll_). Calcule
      los parámetros de lento decaimiento $\varepsilon_V \equiv
      \frac{1}{2}M_{pl}^2(V'/V)^2$ y $\eta_V \equiv M_{pl}^2(V''/V)$.
   2. Considere la región $0 < \varphi < v$. Dibuje $\varepsilon_V(\varphi)$ y
      $\eta_V(\varphi)$ entre $\varphi = 0$ y $\varphi = v$. ¿Existe una región
      donde ambas condiciones de lento decaimiento se cumplen simultáneamente?
   3. Ahora observe el régimen $\varphi \gg v$. Demuestre que
      $\varepsilon_V(\varphi)$ y $\eta_V(\varphi)$ se vuelven independientes de
      $v$. ¿Para qué valores de campo ocurre la inflación? Determine los valores
      de campo al final de la inflación ($\varphi_E$) y $N_* \simeq 60$ e-dobles
      antes ($\varphi_*$). Puede asumir que $\varphi_* \gg \varphi_E$.
   4. Calcule la amplitud del espectro de potencia de las fluctuaciones
      escalares en $\varphi_*$. Exprese su respuesta en términos de $N_*$ y la
      masa del bosón de Higgs $m_H$.
   5. Estime el valor de $m_H$ requerido para igualar la amplitud escalar
      observada $\Delta_s^2 = 2\times10^{-9}$. Compárelo con la masa anunciada
      del bosón de Higgs, $m_H = 125\ \mathrm{GeV}$.

3. **Ondas gravitacionales en el vacío.** Para una descripción perturbativa de
   la gravedad, considere un sistema de coordenadas $(U, x)$ del espacio-tiempo
   $M$ en el que la métrica toma la forma $g_{\mu\nu} = \eta_{\mu\nu} +
   h_{\mu\nu}$, donde $\eta$ es la métrica plana de Minkowski, y limitemos
   nuestro interés a un sistema de coordenadas donde el régimen de gravedad
   débil se traduce en $\|h_{\mu\nu}\| \ll 1$.

   1. Muestre que $g^{\mu\nu} = \eta^{\mu\nu} - h^{\mu\nu}$.
   2. Muestre que los símbolos de Christoffel se
      leen $$\Gamma^\rho_{\mu\nu} = \frac{1}{2}\eta^{\rho\lambda} (\partial_\mu h_{\nu\lambda} + \partial_\nu h_{\lambda\mu} -\partial_\lambda h_{\mu\nu}).$$
   3. Muestre luego que, al orden en el que
      trabajamos, $$R_{\mu\nu} = \frac{1}{2}(\partial_\sigma\partial_\nu h^\sigma_\mu +\partial_\sigma\partial_\mu h^\sigma_\nu - \partial_\mu\partial_\nu h -\square h_{\mu\nu}),$$
      con $h = \eta^{\mu\nu}h_{\mu\nu} = h^\mu_\mu$ y $\square$ el
      D'Alambertiano del espacio plano, $\square = -\partial_t^2 +
      \partial_x^2 + \partial_y^2 + \partial_z^2$.
   4. Demuestre que esto puede reescribirse
      como $$R_{\mu\nu} = \frac{1}{2}(\partial_\mu\partial^\lambda \bar{h}_{\lambda\nu} + \partial_\nu\partial^\lambda \bar{h}_{\lambda\mu} - \square h_{\mu\nu}),$$
      con $\bar{h}_{\mu\nu} = h_{\mu\nu} - \frac{1}{2}h\eta_{\mu\nu}$, la
      perturbación de traza inversa.
   5. Para lidiar con la libertad de calibre, haga una transformación de
      coordenadas $x^\mu \to y^\mu(x) = x^\mu + \varepsilon^\mu(x)$, con
      $\|\varepsilon^\mu\| \ll 1$ y $\|\partial_\sigma\varepsilon^\mu\| \ll 1$,
      y demuestre
      que $$g_{\mu\nu}(y) = \eta_{\mu\nu} + h_{\mu\nu}(y) - \partial_\mu\varepsilon_\nu(y) - \partial_\nu\varepsilon_\mu(y).$$
   6. Si $\partial^\mu\bar{h}_{\mu\nu} = 0$, hay una notable simplificación en
      el tensor de Ricci. Muestre que, para una perturbación dada $h$, una
      transformación de coordenadas por $\varepsilon$
      con $$\square\varepsilon^\nu = \partial_\mu\bar{h}^{\mu\nu}$$ nos lleva al
      calibre de Lorenz.
   7. Una vez en el calibre de Lorenz, demuestre que la ecuación de Einstein
      linealizada se lee $$\square\bar{h}_{\mu\nu} = -16\pi G\, T_{\mu\nu}.$$
   8. Verifique que la onda
      plana $$\bar{h}_{\mu\nu}(x) = a_{\mu\nu} \exp\bigl(i(k^\lambda x_\lambda + \varphi)\bigr),$$
      con $k$ constante, $a$ simétrica constante y fase constante $\varphi$, es
      una solución de la ecuación de Einstein linealizada en el vacío si $k$ es
      tipo luz.

4. **Radiación cuadrupolar en órbitas circulares.** Consideramos un sistema
   binario con masas $m_1$ y $m_2$, donde la coordenada relativa realiza un
   movimiento circular. Asumimos que el movimiento orbital está dado y
   descuidamos la retroacción (_backreaction_) debida a la emisión de ondas
   gravitacionales. Dadas las ecuaciones paramétricas de la órbita en el plano
   $(x,
   y)$: $$\begin{aligned} x_0(t) &= R\cos\left(\omega_s t + \frac{\pi}{2}\right), \\ y_0(t) &= R\sin\left(\omega_s t + \frac{\pi}{2}\right), \\ z_0(t) &= 0, \end{aligned}$$
   encuentre:

5. Las componentes del tensor segundo momento de masa $M^{ij}$.
6. Las amplitudes de polarización de las ondas gravitacionales $h_\times$,
   $h_+$.

7. **Momento angular de las ondas gravitacionales.** A partir de la acción de
   Einstein-Hilbert, obtenga para una perturbación de la métrica $g_{\mu\nu} =
   \eta_{\mu\nu} +
   h_{\mu\nu}$: $$S_E = -\frac{c^3}{64\pi G}\int \mathrm{d}^4 x\, \bigl[\partial_\mu h_{\alpha\beta}\partial^\mu h^{\alpha\beta} - \partial_\mu h\, \partial^\mu h + 2\partial_\mu h^{\mu\nu}\partial_\nu h - 2\partial_\mu h^{\mu\nu}\partial_\rho h^\rho_\nu\bigr].$$
   Extraiga la siguiente expresión usando los grados de libertad
   físicos: $$\mathcal{L} = -\frac{c^4}{64\pi G}\, \partial_\mu h^{TT}_{ij}\, \partial^\mu h^{TT}_{ij}.$$
   Usando el teorema de Noether, derive la expresión para el momento angular de
   una onda
   gravitacional: $$J^i = \frac{c^2}{32\pi G}\int \mathrm{d}^3 x \left[-\varepsilon^{ikl}h^{TT}_{ab}x^k\partial^l h^{TT}_{ab} + 2\varepsilon^{ikl}h^{TT}_{ak}\dot{h}^{TT}_{al}\right].$$
