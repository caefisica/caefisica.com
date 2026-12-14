---
title: "Ondas gravitacionales"
description:
  "Gravedad linealizada, el gauge de de Donder, las soluciones de onda plana con
  sus dos polarizaciones, la desviación geodésica, la radiación por una fuente,
  la fórmula del cuadrupolo y la potencia radiada."
lead:
  "Gravedad linealizada, el gauge de de Donder, las soluciones de onda plana con
  sus dos polarizaciones, la desviación geodésica, la radiación por una fuente,
  la fórmula del cuadrupolo y la potencia radiada."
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

En este límite $h_{\mu\nu}(\vec{x}, t) = h_{\mu\nu}(\vec{x})$ (fuente estática):

$$\square\bar{h}_{\mu\nu} = -16\pi G\, T_{\mu\nu} \quad\Rightarrow\quad \nabla^2\bar{h}_{\mu\nu} = -16\pi G\, T_{\mu\nu}.$$

Escogiendo $\bar{h}_{00} = -4\Phi(\vec{x})$ y $\bar{h}_{0i} = \bar{h}_{ij} = 0$:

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

y para conservar $\partial^\mu\bar{h}_{\mu\nu} = 0$, $\xi_\mu$ satisface
$\square\xi_\mu = 0$, con $\xi_\mu = \varepsilon_\mu e^{i\tilde{k}_\mu x^\mu}$.
Entonces, para $\bar{h}_{\mu\nu} = A_{\mu\nu}e^{ik_\mu x^\mu}$, en el plano
transverso:

$$A_{\mu\nu} \to A_{\mu\nu} + i(\tilde{k}_\mu\varepsilon_\nu + \tilde{k}_\nu\varepsilon_\mu - \tilde{k}^\sigma\varepsilon_\sigma\eta_{\mu\nu}),$$

por lo que podemos escoger $A_{0\mu} = 0$ y $A^\mu_\mu = 0$, condiciones que
dejan a $A_{\mu\nu}$ en el **gauge transverso y sin traza** (TT).

En este gauge $\bar{h}_{\mu\nu} = h_{\mu\nu}$, porque la traza es nula. Las
soluciones en la dirección $\hat{z}$ se escriben como

$$h^{TT}_{\mu\nu}(t, z) = \begin{pmatrix} 0 & 0 & 0 & 0 \\ 0 & h_+ & h_\times & 0 \\ 0 & h_\times & -h_+ & 0 \\ 0 & 0 & 0 & 0 \end{pmatrix}\cos\bigl(\omega(t - z)\bigr).$$

En términos del elemento de línea $\mathrm{d}s^2$:

$$\begin{aligned} \mathrm{d}s^2 &= -\mathrm{d}t^2 + \mathrm{d}z^2 + \bigl[1 + h_+\cos(\omega t - \omega z)\bigr]\mathrm{d}x^2 + \bigl[1 - h_+\cos(\omega(t - z))\bigr]\mathrm{d}y^2 \\ &\quad + 2h_\times\cos\bigl(\omega(t - z)\bigr) \mathrm{d}x\, \mathrm{d}y. \end{aligned}$$

En general, podemos introducir el proyector $\Lambda_{ijkl}$ de la forma

$$\Lambda_{ijkl}(\hat{n}) = P_{ik}P_{jl} - \frac{1}{2}P_{ij}P_{kl},\quad P_{il} = \delta_{il} - n_i n_l.$$

Este proyector permite encontrar $h^{TT}_{ij}$ en el gauge transverso sin traza
dada una solución de onda plana $\bar{h}_{\mu\nu}$ en el gauge de de Donder:

$$h^{TT}_{ij} = \Lambda_{ijkl}\bar{h}_{kl}.$$

$\Lambda_{ijkl}$ satisface las siguientes propiedades:

- $\Lambda_{ijkl}\Lambda_{klmn} = \Lambda_{ijmn}$.
- $n^i\Lambda_{ijkl} = 0$; $n^j\Lambda_{ijkl} = 0$.
- $\Lambda_{iikl} = 0$; $\Lambda_{ijkk} = 0$.

Para estudiar el efecto de una onda gravitacional sobre varias partículas usamos
la ecuación de la desviación geodésica:

$$\frac{D^2 B^\mu}{D\tau^2} = -R^\mu_{\nu\rho\sigma}U^\nu U^\sigma B^\rho \quad\text{con}\quad \frac{D}{D\tau} = U^\alpha\nabla_\alpha,$$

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

En el plano $z = 0$, para $h_{\mu\rho} = A^{(+)}_{\mu\rho}e^{i\omega t}$, donde
$A^{(+)}_{\mu\rho}$ es la amplitud de la polarización más: sus únicas
componentes no nulas son $A^{(+)}_{11} = -A^{(+)}_{22} = h_+$:

$$\begin{aligned} \frac{d^2 B^1}{dt^2} &= -\frac{\omega^2}{2}h_+ e^{i\omega t}B^1, \\ \frac{d^2 B^2}{dt^2} &= +\frac{\omega^2}{2}h_+ e^{i\omega t}B^2, \end{aligned}$$

que tiene soluciones para $h_+ \ll 1$ (primer orden en $h$), donde hemos usado
la forma matricial de $h_{\mu\nu}$ después de fijar el calibre:

$$\begin{aligned} B^1(t) &= B^1(0)\left(1 + \frac{1}{2}h_+ e^{i\omega t} + \mathcal{O}(h^2)\right), \\ B^2(t) &= B^2(0)\left(1 - \frac{1}{2}h_+ e^{i\omega t} + \mathcal{O}(h^2)\right). \end{aligned}$$

Si en $t = 0$ las geodésicas con separación $B^\mu$ forman un círculo,
$(B^1(0))^2 + (B^2(0))^2 = R^2$, entonces, como $B^1$ y $B^2$ son separables en
la ecuación de la desviación geodésica, el modo $h_+$ corresponde a oscilaciones
de estas geodésicas de la forma:

{{< svg src="polarizacion-onda.typ" alt="Un anillo de partículas de prueba que se deforma en elipses alternadas cuando pasa una onda gravitacional de polarización más." caption="Anillo de partículas de prueba en siete instantes sucesivos al pasar una onda gravitacional de polarización más." >}}

Adicionalmente, como en electromagnetismo, es posible definir la polarización
circular derecha o izquierda usando

$$h_R = \frac{1}{\sqrt{2}}(h_+ + ih_\times),\quad h_L = \frac{1}{\sqrt{2}}(h_+ - ih_\times).$$

## Producción de ondas gravitacionales

Para estudiar la producción de ondas gravitacionales consideramos la ecuación no
homogénea de $h_{\mu\nu}$:

$$\square\bar{h}_{\mu\nu} = -16\pi G\, T_{\mu\nu},\quad \bar{h}_{\mu\nu} = h_{\mu\nu} - \frac{1}{2}\eta_{\mu\nu}h.$$

La solución retardada viene dada por

$$\bar{h}_{\mu\nu}(t, \vec{x}) = 4G\int_\Sigma \mathrm{d}^3 y\, \frac{T_{\mu\nu}(t_r, \vec{y})}{|\vec{x} - \vec{y}|},$$

donde $\Sigma$ es la región donde $T_{\mu\nu}$ no se anula y $t_r$ es el
**tiempo retardado**, que aparece al encontrar la función de Green del operador
$\square$:

$$t_r = t - |\vec{x} - \vec{y}|.$$

{{< svg src="cono-retardado.typ" alt="Cono de luz pasado del punto de observación P: corta el cilindro de la región fuente Σ en el tiempo retardado t_r." caption="Cono de luz pasado del punto P y su corte con la región fuente en el tiempo retardado." >}}

La función de Green retardada, con la convención $\square G(x - y) =
\delta^4(x - y)$, es

$$G(x - y) = -\frac{1}{4\pi}\frac{\delta(t' - t_r)}{|\vec{x} - \vec{y}|},$$

donde $t'$ es el tiempo de la fuente. Integrando $-16\pi G\, T_{\mu\nu}(t',
\vec{y})$ contra $G$ sobre $t'$ y $\vec{y}$ se obtiene la solución anterior. (En
el límite estático, $G \to -1/(4\pi|\vec{x} - \vec{y}|)$ y $\nabla^2 G =
\delta^3$.)

Sea $d$ el tamaño de la fuente y $r = |\vec{x}| \gg d$. Con $\hat{n} =
\vec{x}/r$, la cantidad $|\vec{x} - \vec{y}|$ se puede expandir:

$$\begin{aligned} |\vec{x} - \vec{y}| &= r - \hat{n}\cdot\vec{y} + \mathcal{O}\left(\frac{d^2}{r}\right), \\ \frac{1}{|\vec{x} - \vec{y}|} &= \frac{1}{r}\left[1 + \mathcal{O}\left(\frac{d}{r}\right)\right]. \end{aligned}$$

Además, a primer orden en $d$,

$$T_{\mu\nu}(t_r, \vec{y}) = T_{\mu\nu}(t - r, \vec{y}) + \dot{T}_{\mu\nu}(t - r, \vec{y})\, \hat{n}\cdot\vec{y} + \cdots,$$

expansión válida si $\dot{T}_{\mu\nu}\, d \ll T_{\mu\nu}$, es decir, si la
fuente se mueve con velocidades $v \ll 1$. Al orden dominante en $d/r$ y en $v$:

$$\bar{h}_{\mu\nu}(t, \vec{x}) = \frac{4G}{r}\int_\Sigma \mathrm{d}^3 y\, T_{\mu\nu}(t - r, \vec{y}),$$

y las componentes espaciales de $\bar{h}_{\mu\nu}$ son

$$\bar{h}_{ij}(t, \vec{x}) = \frac{4G}{r}\int_\Sigma \mathrm{d}^3 y\, T_{ij}(t - r, \vec{y}).$$

Para escribir $\int T^{ij}$ en términos de la densidad de energía, derivamos
respecto a $y^k$:

$$\partial_k(T^{ik}y^j) = T^{ij} + y^j\partial_k T^{ik}.$$

La conservación $\partial_\mu T^{\mu\nu} = 0$ da $\partial_k T^{ik} =
-\partial_t T^{0i}$. Como la fuente es compacta, el término de superficie de
$\partial_k(T^{ik}y^j)$ se anula al integrar sobre $\Sigma$ y

$$\int_\Sigma T^{ij}\, \mathrm{d}^3 y = \int_\Sigma y^j\,\partial_t T^{0i}\, \mathrm{d}^3 y = \frac{d}{dt}\int_\Sigma T^{0i}y^j\, \mathrm{d}^3 y.$$

Como $T^{ij}$ es simétrico, podemos simetrizar en $ij$. Repitiendo el argumento
con $\partial_k(T^{0k}y^iy^j) = T^{0i}y^j + T^{0j}y^i + y^iy^j\partial_k T^{0k}$
y $\partial_k T^{0k} = -\partial_t T^{00}$:

$$\int_\Sigma T^{ij}\, \mathrm{d}^3 y = \frac{1}{2}\frac{d}{dt}\int_\Sigma\left(T^{0i}y^j + T^{0j}y^i\right)\mathrm{d}^3 y = \frac{1}{2}\frac{d^2}{dt^2}\int_\Sigma T^{00}y^iy^j\, \mathrm{d}^3 y.$$

### Fórmula del cuadrupolo

Definimos el segundo momento de la densidad de energía

$$I_{ij}(t) = \int_\Sigma T^{00}(t, \vec{y})\, y^iy^j\, \mathrm{d}^3 y.$$

Entonces

$$\bar{h}_{ij}(t, \vec{x}) = \frac{2G}{r}\,\ddot{I}_{ij}(t_r), \qquad t_r = t - r.$$

Proyectando con $\Lambda_{ijkl}(\hat{n})$, que elimina la traza, se obtiene la
**fórmula del cuadrupolo**:

$$h^{TT}_{ij}(t, \vec{x}) = \frac{2G}{r}\,\ddot{I}^{TT}_{ij}(t_r).$$

La onda tiene amplitud $\propto 1/r$ y su fuente es la variación del cuadrupolo
de masa. La conservación de la energía y del momento impide la radiación de
monopolo y de dipolo.

La potencia total radiada, promediada sobre varios periodos, es

$$P = \frac{G}{5}\left\langle \frac{d^3Q_{ij}}{dt^3}\frac{d^3Q^{ij}}{dt^3}\right\rangle,$$

con el cuadrupolo reducido $Q_{ij} = I_{ij} - \frac{1}{3}\delta_{ij}I$ e $I =
I_{kk}$. Se obtiene integrando el flujo de energía de la onda sobre una esfera
de radio $r$.

### Evidencia observacional

En 1974, Hulse y Taylor descubrieron el púlsar binario PSR B1913+16. El
acortamiento de su período orbital, medido durante décadas, coincide con la
pérdida de energía por ondas gravitacionales que predice la fórmula del
cuadrupolo. En 2015, el observatorio LIGO detectó por primera vez una onda
gravitacional directamente, la señal GW150914 de la fusión de dos agujeros
negros.

## Problemas

1. **Ondas gravitacionales en el vacío.** Para una descripción perturbativa de
   la gravedad, considere un sistema de coordenadas $x^\mu$ del espacio-tiempo
   $M$ en el que la métrica toma la forma $g_{\mu\nu} = \eta_{\mu\nu} +
   h_{\mu\nu}$, donde $\eta$ es la métrica plana de Minkowski, y limite su
   interés a un sistema de coordenadas donde el régimen de gravedad débil se
   traduce en $\|h_{\mu\nu}\| \ll 1$.

   1. Muestre que $g^{\mu\nu} = \eta^{\mu\nu} - h^{\mu\nu}$.
   2. Muestre que los símbolos de Christoffel se
      leen $$\Gamma^\rho_{\mu\nu} = \frac{1}{2}\eta^{\rho\lambda} (\partial_\mu h_{\nu\lambda} + \partial_\nu h_{\lambda\mu} -\partial_\lambda h_{\mu\nu}).$$
   3. Muestre luego que, al orden en el que
      trabajamos, $$R_{\mu\nu} = \frac{1}{2}(\partial_\sigma\partial_\nu h^\sigma_\mu +\partial_\sigma\partial_\mu h^\sigma_\nu - \partial_\mu\partial_\nu h -\square h_{\mu\nu}),$$
      con $h = \eta^{\mu\nu}h_{\mu\nu} = h^\mu_\mu$ y $\square$ el
      d'alembertiano del espacio plano, $\square = -\partial_t^2 +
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

2. **Radiación cuadrupolar en órbitas circulares.** Considere un sistema binario
   con masas $m_1$ y $m_2$, donde la coordenada relativa realiza un movimiento
   circular. Suponga que el movimiento orbital está dado y desprecie la reacción
   de la emisión de ondas gravitacionales sobre la órbita. Dadas las ecuaciones
   paramétricas de la órbita en el plano $(x,
   y)$: $$\begin{aligned} x_0(t) &= R\cos\left(\omega_s t + \frac{\pi}{2}\right), \\ y_0(t) &= R\sin\left(\omega_s t + \frac{\pi}{2}\right), \\ z_0(t) &= 0, \end{aligned}$$
   encuentre:

   1. Las componentes del tensor segundo momento de masa $I_{ij}$.
   2. Las amplitudes de polarización de las ondas gravitacionales $h_\times$,
      $h_+$.

3. **Momento angular de las ondas gravitacionales.** A partir de la acción de
   Einstein-Hilbert, obtenga para una perturbación de la métrica $g_{\mu\nu} =
   \eta_{\mu\nu} + h_{\mu\nu}$ (con $c =
   1$): $$S_E = -\frac{1}{64\pi G}\int \mathrm{d}^4 x\, \bigl[\partial_\mu h_{\alpha\beta}\partial^\mu h^{\alpha\beta} - \partial_\mu h\, \partial^\mu h + 2\partial_\mu h^{\mu\nu}\partial_\nu h - 2\partial_\mu h^{\mu\nu}\partial_\rho h^\rho_\nu\bigr].$$
   Extraiga la siguiente expresión usando los grados de libertad
   físicos: $$\mathcal{L} = -\frac{1}{64\pi G}\, \partial_\mu h^{TT}_{ij}\, \partial^\mu h^{TT}_{ij}.$$
   Usando el teorema de Noether, derive la expresión para el momento angular de
   una onda
   gravitacional: $$J^i = \frac{1}{32\pi G}\int \mathrm{d}^3 x \left[-\varepsilon^{ikl}h^{TT}_{ab}x^k\partial^l h^{TT}_{ab} + 2\varepsilon^{ikl}h^{TT}_{ak}\dot{h}^{TT}_{al}\right].$$
