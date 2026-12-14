---
title: "Cosmología"
description:
  "Espacios máximalmente simétricos, la métrica de Friedmann-Robertson- Walker,
  las geodésicas, el desplazamiento al rojo y la ley de Hubble."
lead:
  "Espacios máximalmente simétricos, la métrica de Friedmann-Robertson- Walker,
  las geodésicas, el desplazamiento al rojo y la ley de Hubble."
date: 2023-05-06T00:00:00
draft: false
weight: 70
contributors: ["richard-avalos"]
types: ["física"]
---

## Espacios máximalmente simétricos

Si en una variedad $\mathcal{M}$ de dimensión $N$ existen $N(N+1)/2$ vectores de
Killing, el tensor de Riemann satisface

$$R_{\alpha\beta\gamma\delta} = \frac{R}{N(N-1)} (g_{\alpha\gamma}g_{\beta\delta} - g_{\alpha\delta}g_{\beta\gamma}).$$

_Demostración._ Usamos la identidad

$$\nabla_\sigma\nabla_\mu\nabla_\nu\xi_\rho - \nabla_\mu\nabla_\sigma\nabla_\nu\xi_\rho = -R^\lambda_{\rho\mu\sigma}\nabla_\nu\xi_\lambda - R^\lambda_{\nu\mu\sigma}\nabla_\lambda\xi_\rho.$$

Un vector de Killing $\xi_\mu$ puede escribirse como

$$\nabla_\mu\nabla_\nu\xi_\rho = -R^\lambda_{\mu\nu\rho}\xi_\lambda.$$

Tomando la derivada covariante de esta expresión:

$$\nabla_\sigma\nabla_\mu\nabla_\nu\xi_\rho = -\nabla_\sigma R^\lambda_{\mu\nu\rho}\xi_\lambda - R^\lambda_{\mu\nu\rho}\nabla_\sigma\xi_\lambda,$$

y análogamente con $\mu \leftrightarrow \sigma$ (nótese que $\nabla^3\xi \propto
\xi + \nabla\xi$):

$$\nabla_\mu\nabla_\sigma\nabla_\nu\xi_\rho = -\nabla_\mu R^\lambda_{\sigma\nu\rho}\xi_\lambda - R^\lambda_{\sigma\nu\rho}\nabla_\mu\xi_\lambda.$$

Usando esto en la identidad inicial:

$$\begin{aligned} &(-\nabla_\sigma R^\lambda_{\mu\nu\rho}\xi_\lambda - R^\lambda_{\mu\nu\rho}\nabla_\sigma\xi_\lambda) - (-\nabla_\mu R^\lambda_{\sigma\nu\rho}\xi_\lambda - R^\lambda_{\sigma\nu\rho}\nabla_\mu\xi_\lambda) \\ &\quad = -R^\lambda_{\rho\mu\sigma}\nabla_\nu\xi_\lambda - R^\lambda_{\nu\mu\sigma}\nabla_\lambda\xi_\rho. \end{aligned}$$

Reagrupando los términos:

$$(R^\lambda_{\mu\nu\rho}\delta^k_\sigma - R^\lambda_{\sigma\nu\rho}\delta^k_\mu - R^\lambda_{\rho\mu\sigma}\delta^k_\nu + R^\lambda_{\nu\mu\sigma}\delta^k_\rho)\nabla_k\xi_\lambda = (\nabla_\mu R^\lambda_{\sigma\nu\rho} - \nabla_\sigma R^\lambda_{\mu\nu\rho})\xi_\lambda.$$

Escogiendo un $\xi_\lambda = 0$ con $\nabla_k\xi_\lambda \neq 0$ (condición de
isotropía), y si $\nabla_k\xi_\lambda = 0$ con $\xi_\lambda \neq 0$ (condición
de homogeneidad), obtenemos

$$R^\lambda_{\mu\nu\rho}\delta^k_\sigma - R^\lambda_{\sigma\nu\rho}\delta^k_\mu - R^\lambda_{\rho\mu\sigma}\delta^k_\nu + R^\lambda_{\nu\mu\sigma}\delta^k_\rho = 0,$$

y

$$\nabla_\mu R^\lambda_{\sigma\nu\rho} - \nabla_\sigma R^\lambda_{\mu\nu\rho} = 0.$$

Como $\nabla_k\xi_\lambda$ es antisimétrica por la ecuación de Killing,
intercambiando $k \leftrightarrow \lambda$:

$$\begin{aligned} &R^\lambda_{\mu\nu\rho}\delta^k_\sigma - R^\lambda_{\sigma\nu\rho}\delta^k_\mu - R^\lambda_{\rho\mu\sigma}\delta^k_\nu + R^\lambda_{\nu\mu\sigma}\delta^k_\rho \\ &\quad = R^k_{\mu\nu\rho}\delta^\lambda_\sigma - R^k_{\sigma\nu\rho}\delta^\lambda_\mu + R^k_{\rho\mu\sigma}\delta^\lambda_\nu + R^k_{\nu\mu\sigma}\delta^\lambda_\rho. \end{aligned}$$

Contrayendo $k$ y $\sigma$:

$$R^\lambda_{\mu\nu\rho}\underbrace{\delta^\sigma_\sigma}_{N} - R^\lambda_{\nu\rho\mu} - R^\lambda_{\rho\mu\nu} + R^\lambda_{\nu\mu\rho} = R^\sigma_{\mu\nu\rho}\delta^\lambda_\sigma - R^\sigma_{\rho\mu\nu} + R^\sigma_{\nu\mu\rho}.$$

Usando la identidad de Bianchi y las propiedades del tensor de Riemann:

$$(N - 1)R_{k\mu\nu\rho} = -R_{\rho\mu}g_{k\nu} + R_{\nu\mu}g_{k\rho}.$$

Como $k$ y $\mu$ hacen antisimétrica esta ecuación, podemos escribir $R$ en
función de $g$:

$$-R_{\rho\mu}g_{k\nu} + R_{\nu\mu}g_{k\rho} = R_{\rho k}g_{\mu\nu} - R_{\nu k}g_{\mu\rho}.$$

Contrayendo índices: $NR_{\mu\nu} = Rg_{\mu\nu}$. Colocando esto de nuevo en la
ecuación anterior:

$$(N - 1)R_{k\mu\nu\rho} = -\frac{R}{N}g_{\rho\mu}g_{k\nu} + \frac{R}{N}g_{\mu\nu}g_{k\rho},$$

de donde obtenemos la expresión del tensor de Riemann para un espacio homogéneo
e isotrópico:

$$R_{k\mu\nu\rho} = \frac{R}{N(N-1)} (g_{\mu\nu}g_{k\rho} - g_{\rho\mu}g_{k\nu}).$$

Un ejemplo de estos espacio-tiempos es la métrica de FLRW (Friedmann, Lemaître,
Robertson, Walker).

## Métrica de FLRW

Se define como un espacio-tiempo homogéneo e isotrópico:

$$\mathrm{d}s^2 = \mathrm{d}t^2 - a^2(t)\, y_{ij}\, \mathrm{d}x^i \mathrm{d}x^j,$$

con

$$y_{ij} = \delta_{ij} + \frac{k\,x_i x_j}{1 - k(x_l x^l)},$$

donde $k$ parametriza la curvatura de la subvariedad de métrica $y_{ij}$:

$$k = \begin{cases} 0 & \text{euclídeo}, \\ +1 & \text{esférico}, \\ -1 & \text{hiperbólico}. \end{cases}$$

En coordenadas polares la métrica se escribe

$$\mathrm{d}s^2 = \mathrm{d}t^2 - a^2(t) \left[\frac{\mathrm{d}r^2}{1 - kr^2} + \delta_k^2(x)\, \mathrm{d}\Omega^2\right].$$

Nótese que $a \to \lambda a$, $r \to r/\lambda$ y $k \to \lambda^2 k$ dejan
invariante la métrica. Esta libertad de escala permite fijar $a(0) = 1$ (es
decir, el factor de escala hoy), donde $a$ es adimensional, y $r$ y $\sqrt{k}$
tienen dimensiones de longitud y de longitud inversa. Definimos:

$$\delta_k(x) = \begin{cases} \sinh(x) & \text{si } k = -1, \\ x & \text{si } k = 0, \\ \sin(x) & \text{si } k = +1, \end{cases} \qquad x = \int \frac{\mathrm{d}r}{\sqrt{1 - kr^2}}.$$

### Geodésicas en FLRW

Los símbolos de Christoffel son

$$\begin{aligned} \Gamma^0_{ij} &= a\dot{a}\,y_{ij}, & \Gamma^i_{0j} &= \frac{\dot{a}}{a}\delta^i_j, & \Gamma^\mu_{00} &= 0, \\ \Gamma^0_{0\mu} &= 0, & \Gamma^i_{jk} &= \frac{1}{2}y^{il} [\partial_j y_{kl} + \partial_k y_{jl} - \partial_l y_{jk}]. && \end{aligned}$$

con $\dot{a} = \frac{da}{dt}$.

En la métrica de FLRW, el cuadrimomento $P^\mu$ satisface, a lo largo de una
geodésica $x^\mu(\lambda)$:

$$\frac{dU^\mu}{d\lambda} + \Gamma^\mu_{\rho\nu}U^\rho U^\nu = 0,\quad U^\mu = \frac{dx^\mu(\lambda)}{d\lambda}.$$

En general $P^\mu = mU^\mu$, y la ecuación geodésica queda

$$P_\lambda \frac{dP^\mu}{dx^\lambda} + \Gamma^\mu_{\rho\nu}P^\rho P^\nu = 0.$$

Para una partícula **sin masa**, $P_\mu P^\mu = 0$ y

$$E\,\mathrm{d}E = p\,\mathrm{d}p \quad\text{con}\quad P^\mu = (E, p).$$

De la componente $\mu = 0$ de la ecuación geodésica:

$$E\frac{dE}{dt} = -\frac{\dot{a}}{a}p^2 \quad\Rightarrow\quad \frac{\dot{p}}{p} = -\frac{\dot{a}}{a},$$

donde $\dot{p}$, $\dot{a}$ denotan derivadas totales respecto a $t$. Integrando:

$$p = E = \frac{C}{a},\quad C = \text{constante}.$$

Para partículas masivas:

$$p = \frac{mv}{\sqrt{1 - v^2}} = \frac{C}{a},$$

donde $v$ es la velocidad peculiar relativa al marco comóvil, definida a partir
de la velocidad física:

$$\begin{aligned} \vec{v}_{\text{física}} &= \frac{d\vec{s}}{dt} = \frac{d}{dt}(a(t)\vec{x}) = H\vec{s} + a(t)\vec{v}, \quad H = \frac{\dot{a}}{a}, \end{aligned}$$

donde $H$ es el parámetro de Hubble. Es decir:

$$\vec{v}_{\text{física}} = \underbrace{H\vec{s}}_{\text{flujo de Hubble}} + \underbrace{a(t)\vec{v}}_{\text{velocidad peculiar}}.$$

### Desplazamiento al rojo

Dado que para la luz $P \propto a^{-1}$, la longitud de onda $\lambda$ cambia
con el factor de escala:

$$\lambda_0 = \frac{a(t_0)}{a(t_1)}\lambda_1,\quad \lambda_0 > \lambda_1.$$

Definimos $z$ como el desplazamiento al rojo de la longitud de onda:

$$\begin{aligned} z &= \frac{\lambda_0 - \lambda_1}{\lambda_1} = \frac{a(t_0)}{a(t_1)} - 1 \\ 1 + z &= \frac{1}{a(t)},\quad a(t_0) = 1, \end{aligned}$$

donde $z > 0$ para partículas en el pasado del cono de luz ($a(t) < a(0)$).

### Ley de Hubble

Al expandir el factor de escala $a(t)$, $H(t)$ parametriza la expansión:

$$a(t) = a(t_0)\left[1 + (t - t_0)H_0 + \cdots\right] \quad\text{con}\quad H_0 = \left.\frac{\dot{a}}{a}\right|_{t=0},$$

de donde $z \approx H_0 d$, con $t - t_0 \sim d$. La constante de Hubble en $t =
0$ (hoy) se parametriza como

$$H_0 = 100\,h\ \mathrm{km}\,\mathrm{s}^{-1}\,\mathrm{Mpc}^{-1}.$$

### Tiempo conforme

La métrica de FLRW puede reescribirse de forma conformal definiendo el tiempo
conforme $\tau$, con $\mathrm{d}\tau = \frac{\mathrm{d}t}{a(t)}$:

$$\mathrm{d}s^2 = a^2(\tau)\left[\mathrm{d}\tau^2 + \frac{\mathrm{d}r^2}{1 - kr^2} + \delta_k^2(x)\, \mathrm{d}\Omega^2\right].$$

En tiempo conforme, los conos de luz (y por tanto los diagramas de
espacio-tiempo) mantienen la estructura causal de Minkowski.

## Problemas

1. **Curvatura en FRW.** En cosmología, la métrica de Friedmann-Robertson-Walker
   (FRW) en coordenadas comóviles $(t, r, \theta, \varphi)$
   es $$\mathrm{d}s^2 = -c^2\mathrm{d}t^2 + a(t)^2 \left[\frac{\mathrm{d}r^2}{1 - kr^2} + r^2(\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2)\right],$$
   donde $c$ es la velocidad de la luz, $a(t)$ el factor de escala y $k$ la
   constante de curvatura ($k = 0, \pm 1$).

   1. Encuentre las ecuaciones de campo de Einstein, paso a paso, a partir de la
      acción de Einstein-Hilbert.
   2. Calcule los símbolos de Christoffel no nulos para la métrica de FRW.
   3. Utilizando los símbolos de Christoffel calculados, encuentre las
      componentes no nulas del tensor de Riemann $R^\rho_{\sigma\mu\nu}$.
   4. A partir del tensor de Riemann, calcule las componentes del tensor de
      Ricci $R_{\mu\nu}$ y el escalar de Ricci $R$.
   5. Escriba las ecuaciones de Einstein usando estas cantidades.

2. **Universo en aceleración.** Considere métricas FRW planas ($k = 0$) con
   materia sin presión ($P_m = 0$) y una constante cosmológica no nula $\Lambda
   \neq 0$, es decir, con $\Omega_{m,0} + \Omega_{\Lambda,0} = 1$.

   1. Demuestre que la solución normalizada ($a_0 \equiv 1$), para $\Omega_{m,0}
      \neq 0$, puede escribirse
      como $$a(t) = \left(\frac{\Omega_{m,0}}{1 - \Omega_{m,0}}\right)^{1/3} \left(\sinh\left[\frac{3}{2}H_0 (1 - \Omega_{m,0})^{1/2}t\right]\right)^{2/3},$$
      y verifique que $a(t)$ tiene los límites esperados en tiempos tempranos
      ($H_0t \ll 1$) y tardíos ($H_0t \gg 1$). Muestre que la edad del universo
      $t_0$ en estos modelos
      es $$t_0 = \frac{2}{3}H_0^{-1}(1 - \Omega_{m,0})^{-1/2}\, \sinh^{-1}\left[\left(\frac{1}{\Omega_{m,0}} - 1\right)^{1/2} \right],$$
      y dibújela aproximadamente como función de $\Omega_{m,0}$.
   2. Demuestre que la densidad de energía del universo pasa a estar dominada
      por la constante cosmológica en el corrimiento al
      rojo $$1 + z_\Lambda = \left(\frac{1 - \Omega_{m,0}}{\Omega_{m,0}}\right)^{1/3},$$
      pero que el universo comienza a acelerarse antes, en $1 + z_a =
      2^{1/3}(1 + z_\Lambda)$.

3. **Tensor energía-momento.** La expresión relativista general del tensor de
   energía-momento en términos de las funciones de distribución
   es $$T^\mu_\nu(\vec{x}, t)\big|_{\text{especie } i} = g_i\int \frac{\mathrm{d}P_1\, \mathrm{d}P_2\, \mathrm{d}P_3}{(2\pi)^3}(-\det[g_{\alpha\beta}])^{-1/2} \frac{P^\mu P_\nu}{P^0}f_i(\vec{x}, \vec{p}, t),$$
   donde $P^\mu = \frac{dx^\mu}{d\lambda}$, $g_i$ es el número de estados de
   espín de la especie $i$ y $\det[g_{\mu\nu}]$ el determinante de la métrica.
   Elimine los momentos comóviles $P_i$ a favor de la magnitud del momento
   propio $p^2 \equiv g^{ij}P_iP_j$ y el vector de dirección $\hat{p}$. Observe
   que, mientras los momentos comóviles $P_i$ permanecen constantes cuando el
   universo se expande, $p$ decrece como $a^{-1}$. Demuestre que la componente
   $T^0_0(\vec{x}, t)$ coincide con la expresión de la densidad de
   energía: $$\rho_i = g_i\int \frac{\mathrm{d}^3 p}{(2\pi)^3} f_i(\vec{x}, \vec{p})\,E(p).$$
   Use que $P^2 \equiv g_{\mu\nu}P^\mu P^\nu = -m^2$ para una partícula de masa
   $m$.

4. **Temperatura de desacople de los neutrinos.** Para este cálculo también debe
   calcular la densidad numérica de fotones; ambas se expresan en términos de
   funciones zeta de Riemann (véase Dodelson, _Modern Cosmology_).

   1. Demuestre que la densidad numérica de una generación de neutrinos y
      antineutrinos en el universo actual
      es $$n_\nu = \frac{3}{11}n_\gamma = 112\ \mathrm{cm}^{-3}.$$ Use las
      definiciones de $n$ con las distribuciones de probabilidad apropiadas
      según el espín de las partículas.
   2. Encuentre una relación entre la temperatura de los neutrinos en el
      desacople: muestre que los neutrinos tienen
      temperatura $$T_\nu = \left(\frac{4}{11}\right)^{1/3}T_\gamma.$$
   3. Calcule la época de igualdad entre materia y radiación $a_{eq}$ cuando los
      tres neutrinos no tienen masa.
   4. Determine la época de igualdad entre materia y radiación cuando dos
      neutrinos no tienen masa pero el tercero tiene $m = 0{,}1\ \mathrm{eV}$.
      ¿Cuál es $a_{eq}$ en este caso?

5. **Integrando las ecuaciones de Boltzmann.** Considere partículas masivas y
   antipartículas con masa $m$ y densidades numéricas $n(m, t)$ y $\bar{n}(m,
   t)$, que interactúan con sección eficaz $\sigma$ a velocidad $v$.

   1. Explique por qué la evolución de $n(m, t)$ está descrita
      por $$\frac{\partial n}{\partial t} = -3\frac{\dot{a}}{a}n - n\bar{n}\langle\sigma v\rangle + P(t),$$
      e identifique el significado físico de cada término.
   2. Considerando la evolución de las antipartículas, muestre
      que $$(n - \bar{n})a^3 = \mathrm{const}.$$
   3. Suponiendo simetría inicial entre partículas y antipartículas, muestre
      que $$\frac{1}{a^3}\frac{d(na^3)}{dt} = -\langle\sigma v\rangle\left[n^2 - n_{eq}^2\right],$$
      donde $n_{eq}$ denota la densidad numérica de equilibrio.
   4. Defina $Y \equiv n/T^3$ y $x \equiv m/T$ y muestre que la ecuación
      diferencial
      queda $$\frac{dY}{dx} = -\frac{\lambda}{x^2}[Y^2 - Y_{eq}^2],$$ donde
      $\lambda \equiv m^3\langle\sigma v\rangle/H(T = m)$. Si $\lambda$ es
      constante, muestre que en tiempos tardíos $Y$ se acerca
      a $$Y_\infty = \frac{x_f}{\lambda},$$ donde $x_f$ es el valor de $x$ en el
      freeze-out.
   5. Resuelva numéricamente la ecuación diferencial para $Y$ con $\lambda =
      10^{10}$ (materia oscura) y $\lambda = 10^{20}$ (materia bariónica),
      realice un gráfico en escala log-log como función de $x$ para cada caso y
      determine el valor numérico de $Y_\infty$ integrando la ecuación para
      valores de $x$ muy grandes. ¿Cuál es la densidad de energía reliquia en
      cada caso?
