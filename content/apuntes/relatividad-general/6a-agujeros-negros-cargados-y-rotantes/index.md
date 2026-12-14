---
title: "Agujeros negros cargados y rotantes"
description:
  "Los agujeros negros de Reissner-Nordström y de Kerr, los agujeros negros
  estelares, las condiciones de energía y los teoremas de singularidad, la
  ecuación de Raychaudhuri, el proceso de Penrose y la primera ley de los
  agujeros negros."
lead:
  "Los agujeros negros de Reissner-Nordström y de Kerr, los agujeros negros
  estelares, las condiciones de energía y los teoremas de singularidad, la
  ecuación de Raychaudhuri, el proceso de Penrose y la primera ley de los
  agujeros negros."
date: 2023-05-06T00:00:00
draft: false
weight: 65
label: "6a"
contributors: ["richard-avalos"]
types: ["física"]
---

Este capítulo continúa el [capítulo de agujeros
negros]({{< relref "/apuntes/relatividad-general/6-agujeros-negros" >}}), que
trata la solución de Schwarzschild. Aquí agregamos carga y rotación, y
estudiamos los teoremas y los procesos que describen a los agujeros negros en
general. Usamos unidades con $c = 1$.

## Agujeros negros cargados

Esta solución proviene de la acción

$$S = \int \mathrm{d}^4 x \sqrt{-g} \left(\frac{1}{16\pi G}R - \frac{1}{4}F_{\mu\nu}F^{\mu\nu}\right),$$

donde $F_{\mu\nu} = \nabla_\mu A_\nu - \nabla_\nu A_\mu$. Las variaciones dan

$$\begin{aligned} \delta S_{A_\mu} &\Rightarrow \nabla_\mu F^{\mu\nu} = 0 \\ \delta S_{g_{\mu\nu}} &\Rightarrow R_{\mu\nu} - \frac{1}{2}g_{\mu\nu}R = 8\pi G\, T^{(A)}_{\mu\nu}, \end{aligned}$$

donde $T^{(A)}_{\mu\nu} = F_\mu{}^\rho F_{\nu\rho} -
\frac{1}{4}F_{\alpha\beta}F^{\alpha\beta}g_{\mu\nu}$ es el tensor de
energía-momento de $A^\mu$.

Escogiendo

$$A = -\frac{Q_e}{4\pi r}\mathrm{d}t - \frac{Q_m}{4\pi}\cos\theta\, \mathrm{d}\varphi,$$

donde $Q_e$ y $Q_m$ son las cargas eléctrica y magnética, encontramos una
solución del sistema $\delta S_A = 0$, $\delta S_g = 0$ de la forma

$$\mathrm{d}s^2 = -\Delta(r)\mathrm{d}t^2 + \Delta^{-1}(r)\mathrm{d}r^2 + r^2\mathrm{d}\Omega^2,$$

donde

$$\Delta(r) = 1 - \frac{2GM}{r} + \frac{Q^2}{r^2},\quad Q^2 = \frac{G}{4\pi}(Q_e^2 + Q_m^2).$$

Definiendo $r_\pm = GM \pm \sqrt{G^2M^2 - Q^2}$, tenemos $\Delta(r) =
\frac{1}{r^2}(r - r_+)(r - r_-)$.

Según el valor de la carga $Q$ hay tres casos:

- $|Q| > GM$: no existe horizonte de eventos. La singularidad $r = 0$ es una
  **singularidad desnuda**. La **conjetura de censura cósmica** propone que
  estas singularidades no se forman a partir de condiciones iniciales regulares;
  sigue sin demostrarse. En los agujeros negros rotantes, la conjetura impone un
  límite al momento angular.

  {{< svg src="penrose-singularidad-desnuda.typ" alt="Diagrama de Penrose de una singularidad desnuda: la línea vertical de la singularidad queda expuesta sin horizonte." caption="Diagrama de Penrose para una singularidad desnuda." >}}

- $|Q| < GM$: hay dos horizontes, $r_+$ y $r_-$, ambos superficies nulas. Para
  $Q = 0$ se tiene $r_- = 0$ y $r_+ = 2GM$, el horizonte de Schwarzschild. Si $Q
  \neq 0$, la singularidad en $r = 0$ es tipo tiempo.

  {{< svg src="penrose-reissner-nordstrom.typ" alt="Diagrama conformal del agujero negro cargado: una torre infinita de regiones separadas por horizontes, con singularidades verticales evitables." caption="Diagrama conformal para un agujero negro cargado. La curva naranja es una trayectoria tipo tiempo que cruza ambos horizontes y evita la singularidad." >}}

  Para $r > r_+$, la coordenada $r$ es tipo espacio. En $r_- < r < r_+$ cambia a
  tipo tiempo, por lo que todo observador alcanza $r = r_-$ de forma inevitable.
  Para $r < r_-$ vuelve a ser tipo espacio, y la singularidad tipo tiempo en
  $r = 0$ puede evitarse. El diagrama conformal repite hacia arriba y hacia
  abajo esta secuencia de regiones.

- $|Q| = GM$: el **agujero negro extremal**, con un solo horizonte en $r = GM$.
  La métrica
  queda $$\mathrm{d}s^2 = -\left(1 - \frac{GM}{r}\right)^2 \mathrm{d}t^2 + \left(1 - \frac{GM}{r}\right)^{-2} \mathrm{d}r^2 + r^2 \mathrm{d}\Omega^2.$$
  Para $r = GM + \eta$ (cerca del horizonte), con $\eta \ll
  GM$: $$\mathrm{d}s^2 = \underbrace{-\frac{\eta^2}{(GM)^2}\mathrm{d}t^2 + \frac{(GM)^2}{\eta^2}\mathrm{d}\eta^2}_{AdS_2} + \underbrace{(GM)^2 \mathrm{d}\Omega^2}_{S^2}.$$
  Esta es la métrica de **Robinson-Bertotti**, $AdS_2 \times S^2$, con geometría
  anti-de Sitter. El diagrama conformal repite indefinidamente la pareja de
  regiones $r > GM$ y $r < GM$, separadas por horizontes degenerados.

  {{< svg src="penrose-extremal.typ" alt="Diagrama conformal del agujero negro extremal: la sucesión infinita de regiones separadas por horizontes coincidentes." caption="Diagrama conformal para el agujero negro cargado extremal." >}}

## Agujeros negros rotantes

El agujero negro de Kerr viene dado por la métrica

$$\begin{aligned} \mathrm{d}s^2 &= -\left(1 - \frac{2GMr}{\rho^2}\right)\mathrm{d}t^2 - \frac{2GMar\sin^2\theta}{\rho^2} (\mathrm{d}t\, \mathrm{d}\varphi + \mathrm{d}\varphi\, \mathrm{d}t) + \frac{\rho^2}{\Delta}\mathrm{d}r^2 \\ &\quad + \rho^2 \mathrm{d}\theta^2 + \frac{\sin^2\theta}{\rho^2} \left[(r^2 + a^2)^2 - a^2\Delta\sin^2\theta\right] \mathrm{d}\varphi^2, \end{aligned}$$

donde

$$\Delta(r) = r^2 - 2GMr + a^2,\quad \rho^2(r, \theta) = r^2 + a^2\cos^2\theta,$$

y $a = J/M$ es el momento angular por unidad de masa. Los parámetros $M$ y $J$
son la masa y el momento angular de Komar, definidos en el infinito sobre la
2-esfera $\partial\Sigma$:

$$M = \frac{1}{4\pi G}\int_{\partial\Sigma} \mathrm{d}^2 x\, \sqrt{g^{(2)}}\, \eta_\mu \sigma_\nu \nabla^\mu K^\nu,\quad J = -\frac{1}{8\pi G}\int_{\partial\Sigma} \mathrm{d}^2 x\, \sqrt{g^{(2)}}\, \eta_\mu \sigma_\nu \nabla^\mu \Psi^{\nu}.$$

Aquí $g^{(2)}$ es el determinante de la métrica inducida en $\partial\Sigma$,
$K^\mu = (\partial_t)^\mu$ y $\Psi^\mu = (\partial_\varphi)^\mu$ son los
vectores de Killing de traslación temporal y de rotación, $\eta_\mu$ es el
vector normal unitario tipo tiempo a la hipersuperficie $\Sigma$ que encierra
$\partial\Sigma$ ($\eta_\mu\eta^\mu = -1$) y $\sigma_\mu$ es el vector normal
unitario tipo espacio a $\partial\Sigma$ dentro de $\Sigma$
($\sigma^\mu\sigma_\mu = +1$). Para Schwarzschild, la primera integral da $M$.

Las coordenadas $(t, r, \theta, \varphi)$ se conocen como coordenadas de
Boyer-Lindquist. Como en el caso cargado:

- $a > GM$: singularidad desnuda.
- $a = GM$: agujero negro extremal.
- $a < GM$: agujero negro rotante, con dos horizontes de
  eventos: $$r_\pm = GM \pm \sqrt{G^2M^2 - a^2}.$$ Como la solución es
  estacionaria pero no estática, el horizonte de eventos no coincide con la
  superficie donde $\partial_t$ se vuelve nulo. La norma de $\partial_t$
  es $$K_\mu K^\mu = -\frac{1}{\rho^2}(\Delta - a^2\sin^2\theta).$$

  La superficie con $K_\mu K^\mu = 0$ es la **superficie estacionaria límite**,
  dada por $$(r - GM)^2 = G^2M^2 - a^2\cos^2\theta,$$ y $r_+$
  satisface $$(r_+ - GM)^2 = G^2M^2 - a^2.$$ La región entre estas dos
  superficies es la **ergosfera**, donde las partículas pueden tener energía
  negativa: $$E = -K_\mu p^\mu < 0 \quad\text{(energía total conservada)}.$$ El
  escalar de Kretschmann
  es $$R_{\mu\nu\rho\sigma}R^{\mu\nu\rho\sigma} = \frac{48G^2M^2\left(r^6 - 15r^4a^2\cos^2\theta + 15r^2a^4\cos^4\theta - a^6\cos^6\theta\right)}{\rho^{12}},$$
  y diverge solo donde $\rho^2 = 0$, es decir, en $r = 0$ y $\theta = \pi/2$. La
  singularidad es un anillo.

  {{< svg src="ergosfera-kerr.typ" alt="Corte del agujero negro de Kerr: el horizonte externo esférico dentro de la superficie estacionaria límite achatada, y la ergosfera entre ambas." caption="Agujero negro de Kerr: horizontes y ergosfera." >}}

## Agujeros negros reales

Un agujero negro estelar se forma por el colapso gravitacional de una estrella
cuyo remanente supera el límite de Tolman-Oppenheimer-Volkoff, $M \approx
2$--$3\,M_\odot$. Una estrella de masa menor termina como enana blanca,
sostenida por la presión de degeneración de los electrones (límite de
Chandrasekhar, $M \approx 1{,}4\,M_\odot$), o como estrella de neutrones,
sostenida por la presión de degeneración de los neutrones. Por encima del límite
no se conoce ninguna presión que detenga el colapso.

{{< svg src="colapso-estrella.typ" alt="Diagrama de Penrose del colapso gravitacional de una estrella: la superficie de la estrella se encoge, se forma el horizonte y la singularidad." caption="Diagrama de Penrose para el colapso gravitacional de una estrella." >}}

La métrica dentro de la estrella es una solución distinta de la solución en el
vacío de las ecuaciones de Einstein, y el colapso puede no ser homogéneo. Solo
el exterior es Schwarzschild.

{{< svg src="colapso-cauchy.typ" alt="Diagrama del colapso con simetría esférica: la superficie de la estrella colapsando, la superficie de Cauchy y la región atrapada." caption="Colapso gravitacional con simetría esférica." >}}

El diagrama describe el colapso de la materia y la formación de la singularidad.
En él, $C_3$ es una superficie de Cauchy: una hipersuperficie tipo espacio ($t$
constante) que da las condiciones iniciales a las ecuaciones de Einstein. Es no
compacta, y el colapso forma una región atrapada, cuyo borde es la superficie
$T$. El teorema de singularidad de Penrose (1965), que se enuncia más abajo,
muestra que una singularidad es inevitable cuando existe una superficie atrapada
y se cumple la condición de energía nula.

## Teoremas para agujeros negros

En esta sección revisamos algunas condiciones y teoremas que involucran agujeros
negros.

### Condiciones de energía

Para $T^{\mu\nu} = (\rho + p)u^\mu u^\nu + pg^{\mu\nu}$:

- **Condición de energía débil:** $T_{\mu\nu}t^\mu t^\nu \geq 0$ para cualquier
  vector tipo tiempo $t^\mu$. Para un fluido perfecto: $\rho \geq 0$ y $\rho + p
  \geq 0$.
- **Condición de energía nula:** $T_{\mu\nu}k^\mu k^\nu \geq 0$ para cualquier
  vector nulo $k^\mu$. Para un fluido perfecto: $\rho + p \geq 0$.
- **Condición de energía fuerte:** $(T_{\mu\nu} -
  \frac{1}{2}g_{\mu\nu}T^\alpha_\alpha)t^\mu t^\nu \geq 0$ para cualquier vector
  tipo tiempo $t^\mu$. Para un fluido perfecto: $\rho + p \geq 0$ y $\rho + 3p
  \geq 0$.
- **Condición de energía dominante:** $T_{\mu\nu}t^\mu t^\nu \geq 0$ para
  $t^\mu$ tipo tiempo, y además $T_{\mu\nu}t^\nu$ no puede ser tipo espacio; de
  aquí se extrae $\rho \geq |p|$ en un fluido perfecto.

### La ecuación de Landau-Raychaudhuri

Describe cómo evoluciona una congruencia de geodésicas. Sea $u^\mu$ el campo
tangente a la congruencia y $\theta = \nabla_\mu u^\mu$ su **expansión**: el
cambio fraccional del volumen que ocupan las geodésicas. Definimos $B_{\mu\nu} =
\nabla_\nu u_\mu$ y la descomponemos en tres partes: la expansión $\theta$, el
**cizallamiento** $\sigma_{\mu\nu}$ (la parte simétrica sin traza) y la
**vorticidad** $\omega_{\mu\nu}$ (la parte antisimétrica).

Para una congruencia tipo tiempo en cuatro dimensiones, con parámetro afín
$\tau$,

$$\frac{d\theta}{d\tau} = -\frac{\theta^2}{3} - \sigma_{\mu\nu}\sigma^{\mu\nu} + \omega_{\mu\nu}\omega^{\mu\nu} - R_{\mu\nu}u^\mu u^\nu.$$

Para una congruencia nula con vector tangente $k^\mu$ y parámetro afín
$\lambda$, las cantidades se definen sobre el espacio transverso de dimensión 2,
y el coeficiente de $\theta^2$ cambia:

$$\frac{d\theta}{d\lambda} = -\frac{\theta^2}{2} - \hat{\sigma}_{\mu\nu}\hat{\sigma}^{\mu\nu} + \hat{\omega}_{\mu\nu}\hat{\omega}^{\mu\nu} - R_{\mu\nu}k^\mu k^\nu.$$

Para una congruencia ortogonal a una hipersuperficie, $\omega = 0$. Los
cuadrados del cizallamiento son no negativos, y la condición de energía nula
junto con las ecuaciones de Einstein da $R_{\mu\nu}k^\mu k^\nu \geq 0$. Entonces

$$\frac{d\theta}{d\lambda} \leq -\frac{1}{2}\theta^2.$$

Si $\theta = \theta_0 < 0$ en $\lambda = 0$, la expansión diverge a $-\infty$
antes de $\lambda = 2/|\theta_0|$: las geodésicas convergen en un punto focal.
Este resultado es la base del teorema de Penrose.

### Teoremas

**Teorema de la singularidad de Penrose (1965).** Sea $(\mathcal{M}, g)$ una
variedad globalmente hiperbólica con una superficie de Cauchy no compacta, que
cumple las ecuaciones de Einstein y la condición de energía nula. Suponga que
$\mathcal{M}$ contiene una superficie atrapada compacta $T$ de dimensión 2: las
dos familias de geodésicas nulas ortogonales a $T$ tienen expansión negativa.
Sea $\theta_0 < 0$ el valor máximo de la expansión sobre $T$. Entonces al menos
una de esas geodésicas no puede extenderse más allá del parámetro afín
$\lambda = 2/|\theta_0|$.

**Teorema de Hawking-Penrose (1970).** Sea $\mathcal{M}$ una variedad que cumple
las ecuaciones de Einstein, la condición de energía fuerte y una condición de
genericidad sobre la curvatura. Si $\mathcal{M}$ contiene una superficie
atrapada, entonces contiene una curva cerrada tipo tiempo o es geodésicamente
incompleto, es decir, tiene una singularidad.

**Teorema de no pelo.** Las soluciones estacionarias y asintóticamente planas
sin singularidades fuera del horizonte de eventos están completamente
caracterizadas por la masa, la carga eléctrica, la carga magnética y el momento
angular.

**Conjetura de la censura cósmica.** Las singularidades desnudas no pueden
formarse en el colapso gravitacional de un espacio-tiempo genérico
asintóticamente plano que obedezca la condición de energía dominante. Sigue sin
demostrarse.

**Teorema del área de Hawking.** Asumiendo la condición de energía nula y la
conjetura de censura cósmica, el área de un horizonte de eventos futuro en un
espacio-tiempo asintóticamente plano no decrece.

## Procesos en agujeros negros

### Horizonte de Killing

Un **horizonte de Killing** es una hipersuperficie nula $\Sigma$ cuya normal es
un vector de Killing $\xi^\mu$, de modo que $\xi^\mu\xi_\mu = 0$ sobre $\Sigma$.
Un horizonte de eventos puede ser un horizonte de Killing:

- Si el espacio-tiempo es estático, $\xi^\mu = (\partial_t)^\mu$ es el vector de
  Killing que representa las traslaciones temporales en el infinito. El
  horizonte de eventos de Schwarzschild es un horizonte de Killing de este
  vector.
- Si el espacio-tiempo es estacionario pero no estático, el vector de Killing es
  una combinación lineal de $(\partial_t)^\mu$ y
  $(\partial_\varphi)^\mu$: $$\xi^\mu = (\partial_t)^\mu + \Omega_H (\partial_\varphi)^\mu, \quad \Omega_H = \text{constante}.$$

### El proceso de Penrose

Para un agujero negro de Kerr podemos calcular la energía y el momento angular
de una partícula de masa $m$ en una geodésica:

$$\begin{aligned} E &= -(\partial_t)_\mu p^\mu = m\left(1 - \frac{2GMr}{\rho^2}\right)\frac{dt}{d\tau} + \frac{2mGMar}{\rho^2}\sin^2\theta \frac{d\varphi}{d\tau}, \\ L &= (\partial_\varphi)_\mu p^\mu = -\frac{2mGMar}{\rho^2}\sin^2\theta \frac{dt}{d\tau} + \frac{m(r^2 + a^2)^2 - m\Delta a^2\sin^2\theta}{\rho^2} \sin^2\theta \frac{d\varphi}{d\tau}. \end{aligned}$$

El signo de $E$ se escoge para que sea positiva fuera de la ergosfera.

Dentro de la ergosfera $\partial_t$ es tipo espacio, por lo que $E$ puede ser
negativa para una partícula tipo tiempo. Una partícula con $E < 0$ no puede
escapar al infinito, pero sí puede ser el producto de un decaimiento que aumenta
la energía del otro producto:

$$p^\mu = p_1^\mu + p_2^\mu,\quad E = E_1 + E_2.$$

{{< svg src="proceso-penrose.typ" alt="Esquema del proceso de Penrose: una partícula entra en la ergosfera, se divide en dos y una parte con energía negativa cae al agujero negro mientras la otra escapa con más energía." caption="Proceso de Penrose: la partícula $P$ se divide en la ergosfera; $P_1$ cae al horizonte con energía negativa y $P_2$ escapa." >}}

Si la partícula 1 tiene $E_1 < 0$ y cae al agujero negro, y la partícula 2
escapa al infinito, entonces

$$E_2 = E + |E_1| > E.$$

El agujero negro pierde energía. La extracción de energía de este tipo se llama
**proceso de Penrose**.

El momento angular del agujero negro también cambia. Como $\xi^\mu$ es tipo
tiempo o nulo en el horizonte, la partícula que cae cumple $E_1 - \Omega_H L_1
\geq 0$. Con $\delta M = E_1$ y $\delta J = L_1$ resulta

$$\delta J \leq \frac{\delta M}{\Omega_H} = \frac{2GMr_+}{a}\,\delta M,\quad \Omega_H = \left.\frac{d\varphi}{dt}\right|_{r_+} = \frac{a}{2GMr_+}.$$

Como $\delta M < 0$, el proceso reduce también $J$. Existe un límite a la masa
que puede extraerse. En unidades con $G = 1$,

$$M^2 = M_{irr}^2 + \frac{J^2}{4M_{irr}^2} \geq M_{irr}^2,$$

donde $M_{irr}$ es la **masa irreducible**:

$$M_{irr} = \sqrt{\frac{1}{2}\left(M^2 + \sqrt{M^4 - J^2}\right)}.$$

### La primera ley de los agujeros negros

Con la definición del área $A = \int \sqrt{|\gamma|}\, \mathrm{d}\theta\,
\mathrm{d}\varphi$, donde $\gamma$ es la métrica con $\mathrm{d}t = 0$,
$\mathrm{d}r = 0$ y $r = r_+$, para la solución de Kerr:

$$\gamma_{ij}\, \mathrm{d}x^i \mathrm{d}x^j = (r_+^2 + a^2\cos^2\theta)\mathrm{d}\theta^2 + \frac{(r_+^2 + a^2)^2\sin^2\theta}{r_+^2 + a^2\cos^2\theta}\, \mathrm{d}\varphi^2.$$

El área en $r_+$ es

$$A = 4\pi(r_+^2 + a^2),$$

y con $G = 1$ cumple $M_{irr}^2 = A/16\pi$. La **gravedad superficial** es

$$\kappa = \frac{\sqrt{G^2M^2 - a^2}}{2GM\left(GM + \sqrt{G^2M^2 - a^2}\right)}.$$

Variando $M_{irr}$ y $J$ se obtiene

$$\delta A = \frac{8\pi G}{\kappa}\left(\delta M - \Omega_H \delta J\right),$$

es decir,

$$\delta M = \frac{\kappa}{8\pi G}\delta A + \Omega_H \delta J.$$

Esta ecuación tiene la forma de la primera ley de la termodinámica,
$\mathrm{d}E = T\mathrm{d}S + \Omega\, \mathrm{d}J$, con $E \to M$, $S \to A/4G$
y $T \to \kappa/2\pi$ (en unidades $\hbar = k_B = 1$). Según Hawking, el agujero
negro radia con temperatura $\kappa/2\pi$, lo que permite interpretar $A/4G$
como su entropía.

Bekenstein propuso una segunda ley generalizada:

$$\delta\left(S_m + \frac{A}{4G}\right) \geq 0,$$

donde $S_m$ es la entropía de la materia fuera del horizonte.

## Problemas

1. **Agujero negro de Reissner-Nordström.** En presencia de un campo
   electromagnético, una partícula de carga $e$ y masa $m$ obedece la versión
   relativista de la segunda ley de Newton, $f^\mu = ma^\mu$, o
   explícitamente: $$\frac{d^2 x^\mu}{d\tau^2} + \Gamma^\mu_{\rho\sigma} \frac{dx^\rho}{d\tau}\frac{dx^\sigma}{d\tau} = \frac{e}{m}F^\mu{}_\nu \frac{dx^\nu}{d\tau},$$
   donde $F_{\mu\nu}$ son las componentes del tensor de Maxwell, $F_{\mu\nu} =
   \partial_\mu A_\nu - \partial_\nu A_\mu$. Imagine que la partícula se mueve
   en un espacio-tiempo de
   Reissner-Nordström: $$g_{\mu\nu}\, \mathrm{d}x^\mu \mathrm{d}x^\nu = -\left(1 - \frac{r_s}{r} + \frac{r_Q^2}{r^2}\right)\mathrm{d}t^2 + \left(1 - \frac{r_s}{r} + \frac{r_Q^2}{r^2}\right)^{-1} \mathrm{d}r^2 + r^2[\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2],$$
   donde $r_s = 2GM$ y $r_Q^2 = GQ^2/4\pi$, en unidades de Heaviside-Lorentz con
   $c = 1$, y el potencial es $A = -\frac{Q}{4\pi r}\mathrm{d}t$.

   1. Muestre que la energía de la
      partícula, $$E = m\left(1 - \frac{2GM}{r} + \frac{r_Q^2}{r^2}\right) \frac{dt}{d\tau} + \frac{eQ}{4\pi r},$$
      es una cantidad conservada.
   2. ¿Puede un proceso tipo Penrose extraer energía de un agujero negro
      cargado? ¿Cuál es el cambio máximo en la masa del agujero negro, $\delta
      M$, para el proceso físico?

2. **Agujero negro BTZ.** Este problema usa un espacio-tiempo de tres
   dimensiones, donde la rotación aparece sin el resto de la estructura de Kerr.
   Considere la métrica de un espacio-tiempo $(2 +
   1)$-dimensional: $$g_{\mu\nu}\, \mathrm{d}x^\mu \mathrm{d}x^\nu = -f(r)\mathrm{d}t^2 + \frac{1}{f(r)}\mathrm{d}r^2 + r^2\left(\mathrm{d}\varphi - \frac{r_+ r_-}{\ell r^2}\mathrm{d}t\right)^2,\quad f(r) = \frac{(r^2 - r_+^2)(r^2 - r_-^2)}{\ell^2 r^2}.$$

   1. Para una partícula de prueba en esta geometría, escriba explícitamente las
      dos cantidades conservadas asociadas a las simetrías de la métrica.
   2. Muestre que si $r_+ r_- \neq 0$, el agujero negro está rotando.
   3. Suponga que existe un observador que se mantiene a una distancia radial
      fija $r = R$. Muestre que por debajo de cierto radio es imposible
      mantenerse a un ángulo fijo: los observadores están forzados a rotar junto
      con el agujero negro.
