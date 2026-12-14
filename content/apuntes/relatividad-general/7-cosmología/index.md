---
title: "Cosmología"
description:
  "Espacios máximamente simétricos, la métrica de
  Friedmann-Lemaître-Robertson-Walker, las geodésicas, el desplazamiento al
  rojo, la ley de Hubble y las ecuaciones de Friedmann."
lead:
  "Espacios máximamente simétricos, la métrica de
  Friedmann-Lemaître-Robertson-Walker, las geodésicas, el desplazamiento al
  rojo, la ley de Hubble y las ecuaciones de Friedmann."
date: 2023-05-06T00:00:00
draft: false
weight: 70
contributors: ["richard-avalos"]
types: ["física"]
---

En todo el capítulo $c = 1$ y la signatura es $(-,+,+,+)$, como en los capítulos
anteriores. El tensor de Ricci es $R_{\mu\nu} = R^\lambda_{\mu\lambda\nu}$.

## Espacios máximamente simétricos

Si en una variedad $\mathcal{M}$ de dimensión $N$ existen $N(N+1)/2$ vectores de
Killing, el tensor de Riemann satisface

$$R_{\alpha\beta\gamma\delta} = \frac{R}{N(N-1)} (g_{\alpha\gamma}g_{\beta\delta} - g_{\alpha\delta}g_{\beta\gamma}).$$

_Demostración._ Para un campo vectorial $\xi_\rho$, el conmutador de derivadas
covariantes da la identidad

$$\nabla_\sigma\nabla_\mu\nabla_\nu\xi_\rho - \nabla_\mu\nabla_\sigma\nabla_\nu\xi_\rho = -R^\lambda_{\nu\sigma\mu}\nabla_\lambda\xi_\rho - R^\lambda_{\rho\sigma\mu}\nabla_\nu\xi_\lambda.$$

Un vector de Killing $\xi_\mu$ satisface

$$\nabla_\mu\nabla_\nu\xi_\rho = R^\lambda_{\mu\nu\rho}\xi_\lambda.$$

Tomando la derivada covariante de esta expresión:

$$\nabla_\sigma\nabla_\mu\nabla_\nu\xi_\rho = \nabla_\sigma R^\lambda_{\mu\nu\rho}\,\xi_\lambda + R^\lambda_{\mu\nu\rho}\nabla_\sigma\xi_\lambda,$$

y análogamente con $\mu \leftrightarrow \sigma$. Así, las terceras derivadas de
$\xi$ quedan escritas solo con $\xi$ y $\nabla\xi$. Usando esto en la identidad
inicial:

$$\begin{aligned} &(\nabla_\sigma R^\lambda_{\mu\nu\rho}\,\xi_\lambda + R^\lambda_{\mu\nu\rho}\nabla_\sigma\xi_\lambda) - (\nabla_\mu R^\lambda_{\sigma\nu\rho}\,\xi_\lambda + R^\lambda_{\sigma\nu\rho}\nabla_\mu\xi_\lambda) \\ &\quad = -R^\lambda_{\nu\sigma\mu}\nabla_\lambda\xi_\rho - R^\lambda_{\rho\sigma\mu}\nabla_\nu\xi_\lambda. \end{aligned}$$

Reagrupando los términos, con $R^\lambda_{\rho\sigma\mu} =
-R^\lambda_{\rho\mu\sigma}$ y la antisimetría de $\nabla_k\xi_\lambda$:

$$B^{k\lambda}\,\nabla_k\xi_\lambda = (\nabla_\mu R^\lambda_{\sigma\nu\rho} - \nabla_\sigma R^\lambda_{\mu\nu\rho})\,\xi_\lambda,$$

con

$$B^{k\lambda} = R^\lambda_{\mu\nu\rho}\delta^k_\sigma - R^\lambda_{\sigma\nu\rho}\delta^k_\mu - R^\lambda_{\rho\mu\sigma}\delta^k_\nu + R^\lambda_{\nu\mu\sigma}\delta^k_\rho.$$

En un punto fijo, la isotropía permite escoger un vector de Killing con
$\xi_\lambda = 0$ y $\nabla_k\xi_\lambda$ antisimétrico arbitrario. Entonces
$B^{k\lambda}\nabla_k\xi_\lambda = 0$ para todo antisimétrico, es decir, la
parte antisimétrica de $B^{k\lambda}$ en $(k, \lambda)$ se anula. La
homogeneidad permite escoger $\xi_\lambda$ arbitrario en el punto, y el lado
derecho exige

$$\nabla_\mu R^\lambda_{\sigma\nu\rho} - \nabla_\sigma R^\lambda_{\mu\nu\rho} = 0.$$

Como $B^{[k\lambda]} = 0$, se cumple $B^{k\lambda} = B^{\lambda k}$:

$$\begin{aligned} &R^\lambda_{\mu\nu\rho}\delta^k_\sigma - R^\lambda_{\sigma\nu\rho}\delta^k_\mu - R^\lambda_{\rho\mu\sigma}\delta^k_\nu + R^\lambda_{\nu\mu\sigma}\delta^k_\rho \\ &\quad = R^k_{\mu\nu\rho}\delta^\lambda_\sigma - R^k_{\sigma\nu\rho}\delta^\lambda_\mu - R^k_{\rho\mu\sigma}\delta^\lambda_\nu + R^k_{\nu\mu\sigma}\delta^\lambda_\rho. \end{aligned}$$

Contrayendo $k$ y $\sigma$, con $R^\sigma_{\sigma\nu\rho} = 0$ y
$R^\sigma_{\rho\mu\sigma} = -R_{\rho\mu}$:

$$N R^\lambda_{\mu\nu\rho} - R^\lambda_{\mu\nu\rho} - R^\lambda_{\rho\mu\nu} + R^\lambda_{\nu\mu\rho} = R^\lambda_{\mu\nu\rho} + R_{\rho\mu}\delta^\lambda_\nu - R_{\nu\mu}\delta^\lambda_\rho.$$

La identidad de Bianchi, $R^\lambda_{\rho\mu\nu} + R^\lambda_{\mu\nu\rho} +
R^\lambda_{\nu\rho\mu} = 0$, y la antisimetría $R^\lambda_{\nu\mu\rho} =
-R^\lambda_{\nu\rho\mu}$ dan $-R^\lambda_{\rho\mu\nu} + R^\lambda_{\nu\mu\rho} =
R^\lambda_{\mu\nu\rho}$. Entonces, bajando $\lambda \to k$:

$$(N - 1)R_{k\mu\nu\rho} = R_{\rho\mu}g_{k\nu} - R_{\nu\mu}g_{k\rho}.$$

Como $R_{k\mu\nu\rho}$ es antisimétrico en $k$ y $\mu$, el lado derecho también
lo es:

$$R_{\rho\mu}g_{k\nu} - R_{\nu\mu}g_{k\rho} = -R_{\rho k}g_{\mu\nu} + R_{\nu k}g_{\mu\rho}.$$

Contrayendo con $g^{k\nu}$ se obtiene $(N-1)R_{\rho\mu} = -R_{\rho\mu} +
Rg_{\mu\rho}$, es decir, $NR_{\mu\nu} = Rg_{\mu\nu}$. Colocando esto de nuevo en
la ecuación anterior:

$$(N - 1)R_{k\mu\nu\rho} = \frac{R}{N}\left(g_{\rho\mu}g_{k\nu} - g_{\nu\mu}g_{k\rho}\right),$$

de donde obtenemos la expresión del tensor de Riemann para un espacio homogéneo
e isótropo:

$$R_{k\mu\nu\rho} = \frac{R}{N(N-1)} (g_{k\nu}g_{\mu\rho} - g_{k\rho}g_{\mu\nu}).$$

Con $(k, \mu, \nu, \rho) = (\alpha, \beta, \gamma, \delta)$ es la expresión del
enunciado. Como comprobación, contraer $k$ con $\nu$ devuelve $R_{\mu\rho} =
\frac{R}{N}g_{\mu\rho}$.

Un ejemplo de estos espacio-tiempos es la métrica de FLRW (Friedmann, Lemaître,
Robertson, Walker).

## Métrica de FLRW

Se define como un espacio-tiempo homogéneo e isótropo:

$$\mathrm{d}s^2 = -\mathrm{d}t^2 + a^2(t)\, y_{ij}\, \mathrm{d}x^i \mathrm{d}x^j,$$

con

$$y_{ij} = \delta_{ij} + \frac{k\,x_i x_j}{1 - k(x_l x^l)},$$

donde $k$ parametriza la curvatura de la subvariedad de métrica $y_{ij}$:

$$k = \begin{cases} 0 & \text{euclídeo}, \\ +1 & \text{esférico}, \\ -1 & \text{hiperbólico}. \end{cases}$$

En coordenadas polares la métrica se escribe

$$\mathrm{d}s^2 = -\mathrm{d}t^2 + a^2(t) \left[\frac{\mathrm{d}r^2}{1 - kr^2} + r^2\, \mathrm{d}\Omega^2\right].$$

Definimos la coordenada radial comóvil $\chi$ y la función $\delta_k$:

$$\delta_k(\chi) = \begin{cases} \sinh(\chi) & \text{si } k = -1, \\ \chi & \text{si } k = 0, \\ \sin(\chi) & \text{si } k = +1, \end{cases} \qquad \chi = \int \frac{\mathrm{d}r}{\sqrt{1 - kr^2}}.$$

Entonces $r = \delta_k(\chi)$ y

$$\mathrm{d}s^2 = -\mathrm{d}t^2 + a^2(t) \left[\mathrm{d}\chi^2 + \delta_k^2(\chi)\, \mathrm{d}\Omega^2\right].$$

Nótese que $a \to \lambda a$, $r \to r/\lambda$ y $k \to \lambda^2 k$ dejan
invariante la métrica. Esta libertad de escala permite fijar $a(t_0) = 1$ (es
decir, el factor de escala hoy), donde $a$ es adimensional, y $r$ y $\sqrt{k}$
tienen dimensiones de longitud y de longitud inversa.

### Geodésicas en FLRW

Los símbolos de Christoffel son

$$\begin{aligned} \Gamma^0_{ij} &= a\dot{a}\,y_{ij}, & \Gamma^i_{0j} &= \frac{\dot{a}}{a}\delta^i_j, & \Gamma^\mu_{00} &= 0, \\ \Gamma^0_{0\mu} &= 0, & \Gamma^i_{jk} &= \frac{1}{2}y^{il} [\partial_j y_{kl} + \partial_k y_{jl} - \partial_l y_{jk}]. && \end{aligned}$$

con $\dot{a} = \frac{da}{dt}$.

Sea $x^\mu(\lambda)$ una geodésica con parámetro afín $\lambda$ y $P^\mu =
\mathrm{d}x^\mu/\mathrm{d}\lambda$ su cuadrimomento (para una partícula masiva,
$\lambda = \tau/m$). La ecuación geodésica es

$$\frac{dP^\mu}{d\lambda} + \Gamma^\mu_{\rho\nu}P^\rho P^\nu = 0.$$

Como $\mathrm{d}/\mathrm{d}\lambda = P^0\,\mathrm{d}/\mathrm{d}t$, queda

$$P^0 \frac{dP^\mu}{dt} + \Gamma^\mu_{\rho\nu}P^\rho P^\nu = 0.$$

Escribimos $P^\mu = (E, P^i)$ y definimos la magnitud del momento propio $p^2 =
a^2 y_{ij}P^iP^j$. La condición $P_\mu P^\mu = -m^2$ da $E^2 - p^2 = m^2$ y, por
lo tanto,

$$E\,\mathrm{d}E = p\,\mathrm{d}p,$$

tanto para partículas masivas como para partículas **sin masa** ($m = 0$). De la
componente $\mu = 0$ de la ecuación geodésica, con $\Gamma^0_{ij}P^iP^j =
\frac{\dot{a}}{a}p^2$:

$$E\frac{dE}{dt} = -\frac{\dot{a}}{a}p^2 \quad\Rightarrow\quad \frac{\dot{p}}{p} = -\frac{\dot{a}}{a},$$

donde $\dot{p}$, $\dot{a}$ denotan derivadas totales respecto a $t$. Integrando:

$$p = \frac{C}{a},\quad C = \text{constante}.$$

Para la luz, $p = E$. Para partículas masivas:

$$p = \frac{mv}{\sqrt{1 - v^2}} = \frac{C}{a},$$

donde $v$ es la velocidad peculiar relativa al marco comóvil, definida a partir
de la velocidad física. Con $\vec{s} = a(t)\vec{x}$:

$$\begin{aligned} \vec{v}_{\text{física}} &= \frac{d\vec{s}}{dt} = \frac{d}{dt}(a(t)\vec{x}) = H\vec{s} + a(t)\vec{v}, \quad H = \frac{\dot{a}}{a}, \end{aligned}$$

donde $H$ es el parámetro de Hubble. Es decir:

$$\vec{v}_{\text{física}} = \underbrace{H\vec{s}}_{\text{flujo de Hubble}} + \underbrace{a(t)\vec{v}}_{\text{velocidad peculiar}}.$$

### Desplazamiento al rojo

Dado que para la luz $p \propto a^{-1}$, la longitud de onda $\lambda$ cambia
con el factor de escala:

$$\lambda_0 = \frac{a(t_0)}{a(t_1)}\lambda_1,\quad \lambda_0 > \lambda_1.$$

Definimos $z$ como el desplazamiento al rojo de la longitud de onda:

$$\begin{aligned} z &= \frac{\lambda_0 - \lambda_1}{\lambda_1} = \frac{a(t_0)}{a(t_1)} - 1 \\ 1 + z &= \frac{1}{a(t_1)},\quad a(t_0) = 1, \end{aligned}$$

donde $z > 0$ para luz emitida en el pasado del cono de luz ($a(t_1) < a(t_0)$).

### Ley de Hubble

Al expandir el factor de escala $a(t)$, $H(t)$ parametriza la expansión:

$$a(t) = a(t_0)\left[1 + (t - t_0)H_0 + \cdots\right] \quad\text{con}\quad H_0 = \left.\frac{\dot{a}}{a}\right|_{t=t_0},$$

de donde $z \approx H_0 d$, con $t_0 - t_1 \simeq d$. La constante de Hubble en
$t_0$ (hoy) se parametriza como

$$H_0 = 100\,h\ \mathrm{km}\,\mathrm{s}^{-1}\,\mathrm{Mpc}^{-1}.$$

### Tiempo conforme

La métrica de FLRW puede reescribirse de forma conforme definiendo el tiempo
conforme $\tau$, con $\mathrm{d}\tau = \frac{\mathrm{d}t}{a(t)}$:

$$\mathrm{d}s^2 = a^2(\tau)\left[-\mathrm{d}\tau^2 + \mathrm{d}\chi^2 + \delta_k^2(\chi)\, \mathrm{d}\Omega^2\right].$$

En tiempo conforme, los conos de luz tienen la forma de los de Minkowski: los
rayos radiales cumplen $\mathrm{d}\chi = \pm\mathrm{d}\tau$. El rango de $\chi$
depende de $k$: es $[0, \infty)$ para $k = 0, -1$ y $[0, \pi]$ para $k = +1$.

## Ecuaciones de Friedmann

Las ecuaciones de Einstein son

$$G_{\mu\nu} = 8\pi G\, T_{\mu\nu}.$$

Como fuente tomamos un fluido perfecto con densidad de energía $\rho(t)$ y
presión $p(t)$, en reposo en las coordenadas comóviles, $U^\mu = (1, 0, 0, 0)$:

$$T_{\mu\nu} = (\rho + p)U_\mu U_\nu + p\, g_{\mu\nu}.$$

Sus componentes son $T_{00} = \rho$ y $T_{ij} = p\, a^2 y_{ij}$. A partir de los
símbolos de Christoffel anteriores, el tensor de Ricci tiene las componentes no
nulas

$$R_{00} = -3\frac{\ddot{a}}{a}, \qquad R_{ij} = \left(a\ddot{a} + 2\dot{a}^2 + 2k\right)y_{ij},$$

y el escalar de Ricci es $R = 6\left(\frac{\ddot{a}}{a} +
\frac{\dot{a}^2}{a^2} + \frac{k}{a^2}\right)$. El tensor de Einstein
$G_{\mu\nu} = R_{\mu\nu} - \frac{1}{2}Rg_{\mu\nu}$ resulta

$$G_{00} = \frac{3(\dot{a}^2 + k)}{a^2}, \qquad G_{ij} = -\left(2a\ddot{a} + \dot{a}^2 + k\right)y_{ij}.$$

La componente $00$ da la **primera ecuación de Friedmann**:

$$H^2 = \frac{8\pi G}{3}\rho - \frac{k}{a^2}.$$

La componente $ij$ da

$$2\frac{\ddot{a}}{a} + H^2 + \frac{k}{a^2} = -8\pi G\, p.$$

Restando la primera ecuación, se obtiene la **ecuación de aceleración**:

$$\frac{\ddot{a}}{a} = -\frac{4\pi G}{3}(\rho + 3p).$$

Derivando la primera ecuación respecto a $t$ y usando la de aceleración, resulta
la **ecuación de continuidad**

$$\dot{\rho} + 3H(\rho + p) = 0,$$

que también sigue de $\nabla_\mu T^{\mu 0} = 0$. Para una ecuación de estado
$p = w\rho$, la continuidad da $\rho \propto a^{-3(1+w)}$: materia sin presión
($w = 0$), $\rho \propto a^{-3}$; radiación ($w = 1/3$), $\rho \propto a^{-4}$;
constante cosmológica ($w = -1$), $\rho$ constante.

## Problemas

1. **Curvatura en FLRW.** En cosmología, la métrica de
   Friedmann-Lemaître-Robertson-Walker en coordenadas comóviles $(t, r, \theta,
   \varphi)$
   es $$\mathrm{d}s^2 = -\mathrm{d}t^2 + a(t)^2 \left[\frac{\mathrm{d}r^2}{1 - kr^2} + r^2(\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2)\right],$$
   donde $a(t)$ es el factor de escala y $k$ la constante de curvatura ($k = 0,
   \pm 1$).

   1. Calcule los símbolos de Christoffel no nulos para esta métrica.
   2. Utilizando los símbolos de Christoffel calculados, encuentre las
      componentes no nulas del tensor de Riemann $R^\rho_{\sigma\mu\nu}$.
   3. A partir del tensor de Riemann, calcule las componentes del tensor de
      Ricci $R_{\mu\nu}$ y el escalar de Ricci $R$.
   4. Escriba las ecuaciones de Einstein usando estas cantidades y compruebe que
      reproducen las ecuaciones de Friedmann del capítulo.

2. **Universo en aceleración.** Considere métricas FLRW planas ($k = 0$) con
   materia sin presión ($p_m = 0$) y una constante cosmológica no nula $\Lambda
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

4. **Temperatura de desacoplamiento de los neutrinos.** Para este cálculo
   también debe calcular la densidad numérica de fotones; ambas se expresan en
   términos de funciones zeta de Riemann (véase Dodelson, _Modern Cosmology_).

   1. Demuestre que la densidad numérica de una generación de neutrinos y
      antineutrinos en el universo actual
      es $$n_\nu = \frac{3}{11}n_\gamma = 112\ \mathrm{cm}^{-3}.$$ Use las
      definiciones de $n$ con las distribuciones de probabilidad apropiadas
      según el espín de las partículas.
   2. Encuentre una relación entre la temperatura de los neutrinos en el
      desacoplamiento: muestre que los neutrinos tienen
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
      desacoplamiento.
   5. Resuelva numéricamente la ecuación diferencial para $Y$ con $\lambda =
      10^{10}$ (materia oscura) y $\lambda = 10^{20}$ (materia bariónica),
      realice un gráfico en escala log-log como función de $x$ para cada caso y
      determine el valor numérico de $Y_\infty$ integrando la ecuación para
      valores de $x$ muy grandes. ¿Cuál es la densidad de energía reliquia en
      cada caso?

6. **Parámetros en inflación.** Derive algunas identidades útiles que involucran
   los parámetros de rodadura lenta durante la inflación en tiempo conforme
   $\tau$. Con $t$ el tiempo cósmico y $\varphi$ el inflatón, se definen

   $$\varepsilon \equiv \frac{d}{dt}\left(\frac{1}{H}\right) = -\frac{\dot{H}}{H^2}, \qquad \delta \equiv -\frac{\ddot{\varphi}}{H\dot{\varphi}}.$$

   1. Demuestre que $\frac{d}{d\tau}\left(\frac{1}{aH}\right) = \varepsilon -
      1$.
   2. Muestre que el factor de Hubble satisface $4\pi G\dot{\varphi}^2 =
      \varepsilon H^2$.
   3. Usando las definiciones de $\varepsilon$ y $\delta$, demuestre que
      $\frac{d\varepsilon}{d\tau} = 2aH\varepsilon(\varepsilon - \delta)$.
   4. Exprese $\varepsilon$ y $\delta$ en términos del potencial $V$ y sus
      derivadas respecto a $\varphi$. Demuestre que, en la aproximación de
      rodadura
      lenta, $$\varepsilon = \frac{1}{16\pi G}\left(\frac{V'}{V}\right)^2, \quad \delta = -\varepsilon + \frac{1}{8\pi G}\frac{V''}{V},$$
      donde las primas denotan derivadas respecto a $\varphi$.

7. **Usando el campo de Higgs como inflatón.** Estudie si el campo de Higgs
   puede usarse para la inflación.

   1. Sea el potencial del bosón de
      Higgs $$V(\varphi) = \lambda(\varphi^2 - v^2)^2,$$ donde $v =
      246\ \mathrm{GeV}$. Dibuje el potencial e indique las regiones donde
      podría ocurrir la inflación de rodadura lenta. Calcule los parámetros de
      rodadura lenta $\varepsilon_V \equiv \frac{1}{2}M_{pl}^2(V'/V)^2$ y
      $\eta_V \equiv M_{pl}^2(V''/V)$.
   2. Considere la región $0 < \varphi < v$. Dibuje $\varepsilon_V(\varphi)$ y
      $\eta_V(\varphi)$ entre $\varphi = 0$ y $\varphi = v$. ¿Existe una región
      donde ambas condiciones de rodadura lenta se cumplen simultáneamente?
   3. Ahora observe el régimen $\varphi \gg v$. Demuestre que
      $\varepsilon_V(\varphi)$ y $\eta_V(\varphi)$ se vuelven independientes de
      $v$. ¿Para qué valores de campo ocurre la inflación? Determine los valores
      de campo al final de la inflación ($\varphi_E$) y $N_* \simeq 60$
      e-pliegues antes ($\varphi_*$). Puede asumir que $\varphi_* \gg
      \varphi_E$.
   4. Calcule la amplitud del espectro de potencia de las fluctuaciones
      escalares en $\varphi_*$. Exprese su respuesta en términos de $N_*$ y la
      masa del bosón de Higgs $m_H$.
   5. Estime el valor de $m_H$ requerido para igualar la amplitud escalar
      observada $\Delta_s^2 = 2\times10^{-9}$. Compárelo con la masa anunciada
      del bosón de Higgs, $m_H = 125\ \mathrm{GeV}$.
