---
title: "Curvatura"
description:
  "La métrica riemanniana, la derivada covariante y la conexión de Levi-Civita,
  el transporte paralelo y el tensor de curvatura de Riemann."
lead:
  "La métrica riemanniana, la derivada covariante y la conexión de Levi-Civita,
  el transporte paralelo y el tensor de curvatura de Riemann."
date: 2023-05-06T00:00:00
draft: false
weight: 40
contributors: ["richard-avalos"]
types: ["física"]
---

## Geometría riemanniana

Sobre una variedad de Riemann $(M, g)$ podemos introducir el concepto de
curvatura. En esta sección estudiamos las bases de la geometría riemanniana,
sobre las que se construye la teoría de la Relatividad de Einstein. Hasta ahora
las variedades se definieron con las nociones de derivadas e integrales; ahora
introducimos una métrica para definir el concepto de longitud.

**Definición (métrica de Riemann).** Una métrica de Riemann $g$ sobre una
variedad suave $\mathcal{M}$ es una forma bilineal $g : T_p\mathcal{M} \times
T_p\mathcal{M} \to \mathbb{R}$ para cualquier $p \in \mathcal{M}$, con las
siguientes propiedades:

- Simétrica: $g(X_p, Y_p) = g(Y_p, X_p)$ para todo $X_p, Y_p \in
  T_p\mathcal{M}$.
- Definida positiva: $g(X_p, X_p) \geq 0$ para todo $X_p \in T_p\mathcal{M}$.
- No degenerada: $g(X_p, X_p) = 0$ si y solo si $X_p = 0$.

Además, $g$ es suave en el sentido de que para cualesquiera campos vectoriales
suaves $X$ e $Y$, la función $p \mapsto g_p(X_p, Y_p)$ es suave.

**Proposición (existencia de métricas de Riemann).** Toda variedad suave admite
una métrica de Riemann.

_Demostración._ Sea $\{(U_\alpha, \phi_\alpha)\}$ un atlas de $\mathcal{M}$. En
cada dominio de coordenadas existe una métrica $g_\alpha$ dada por la métrica
euclidiana $\delta_{ij}\, \mathrm{d}x^i \mathrm{d}x^j$ en coordenadas locales.
Sea $\{\psi_\alpha\}$ una partición de la unidad suave subordinada a
$\{U_\alpha\}$ y definamos

$$g = \sum_\alpha \psi_\alpha g_\alpha.$$

Gracias a la condición de finitud local de la partición de la unidad, en cada
vecindad solo hay un número finito de términos, así que la expresión define un
campo tensorial suave. Es simétrico, así que solo falta ver que es definido
positivo. Si $x \in T_p\mathcal{M}$ es un vector no nulo:

$$g(x, x) = \sum_\alpha \psi_\alpha(p)\, g_\alpha(x, x)\big|_p.$$

La suma es positiva ya que $g_\alpha(x, x) > 0$, luego $g_p(x, x) > 0$.

En física usamos variedades **pseudoriemannianas**, donde la métrica no es
definida positiva; el número de autovalores negativos se llama la **signatura**.
Para $\mathbb{R}^{1,3}$:

$$\begin{pmatrix} -1 & 0 & 0 & 0 \\ 0 & +1 & 0 & 0 \\ 0 & 0 & +1 & 0 \\ 0 & 0 & 0 & +1 \end{pmatrix} \quad\text{o, según la convención,}\quad \begin{pmatrix} +1 & 0 & 0 & 0 \\ 0 & -1 & 0 & 0 \\ 0 & 0 & -1 & 0 \\ 0 & 0 & 0 & -1 \end{pmatrix}.$$

Para un mapa suave $f : \mathcal{M} \to \mathcal{N}$, la métrica $g$ sobre
$\mathcal{N}$ puede traerse a $\mathcal{M}$ como el pull-back $f^{\ast}g$, de
modo que para $X_p, Y_p \in T_p\mathcal{M}$:

$$f^*g(X_p, Y_p) = g(f_*X_p, f_*Y_p).$$

## Derivada covariante

Consideremos cómo transforma la derivada parcial de un vector:

$$\begin{aligned} \partial_{\lambda'} T^{\mu'} = \frac{\partial T^{\mu'}}{\partial x^{\lambda'}} &= \frac{\partial x^\sigma}{\partial x^{\lambda'}}\, \frac{\partial}{\partial x^\sigma} \left(\frac{\partial x^{\mu'}}{\partial x^\nu} T^\nu(x)\right) \\ &= \frac{\partial x^\sigma}{\partial x^{\lambda'}} \frac{\partial x^{\mu'}}{\partial x^\nu}\, \partial_\sigma T^\nu + \underbrace{\frac{\partial x^\sigma}{\partial x^{\lambda'}} \frac{\partial^2 x^{\mu'}}{\partial x^\sigma \partial x^\nu} T^\nu}_{\text{no tensorial}}. \end{aligned}$$

Buscamos una "derivada covariante" $\nabla_\lambda T^\mu$ que transforme como un
tensor:

$$\nabla_{\lambda'} T^{\mu'} = \frac{\partial x^\sigma}{\partial x^{\lambda'}} \frac{\partial x^{\mu'}}{\partial x^\nu}\, \nabla_\sigma T^\nu.$$

Sea $V$ un vector tangente a lo largo de una curva $\gamma$. La derivada
covariante de un tensor a lo largo de una curva satisface:

- Linealidad: $\nabla_V(T + S) = \nabla_V T + \nabla_V S$.
- Leibniz: $\nabla_V(T \otimes S) = (\nabla_V T) \otimes S + T \otimes (\nabla_V
  S)$.
- Aditividad: $\nabla_{fV + gW} T = f\nabla_V T + g\nabla_W T$.
- Acción sobre escalares: $\nabla_V(f) = V(f)$.
- Acción sobre vectores: $\nabla_\beta e_\alpha = \Gamma^\mu_{\beta\alpha}
  e_\mu$, donde $\nabla_\beta \equiv \nabla_{e_\beta}$ y los
  $\Gamma^\mu_{\beta\alpha}$ son los coeficientes de conexión (o símbolos de
  Christoffel).

Sea $T = T^\mu e_\mu$ y $V = V^\nu e_\nu$. La derivada covariante de $T$ es

$$\begin{aligned} \nabla_V T = \nabla_V(T^\mu e_\mu) &= (\nabla_V T^\mu) e_\mu + T^\mu (\nabla_V e_\mu) \\ &= V(T^\mu) e_\mu + T^\mu \nabla_{V^\nu e_\nu} e_\mu \\ &= V^\nu (\partial_\nu T^\mu) e_\mu + T^\mu V^\nu \Gamma^\lambda_{\nu\mu} e_\lambda \\ &= V^\nu (\partial_\nu T^\mu + \Gamma^\mu_{\nu\beta} T^\beta) e_\mu. \end{aligned}$$

Así, las componentes del tensor $(1,1)$ resultante son $\nabla_\nu T^\mu =
\partial_\nu T^\mu + \Gamma^\mu_{\nu\lambda} T^\lambda$, donde definimos
$(\nabla T)^\mu_\nu := \nabla_\nu T^\mu$.

Bajo una transformación de coordenadas:

$$\begin{aligned} \nabla_{\mu'} T^{\nu'} &= \partial_{\mu'} T^{\nu'} + \Gamma^{\nu'}_{\mu'\alpha'} T^{\alpha'} \\ &= \frac{\partial x^\mu}{\partial x^{\mu'}} \partial_\mu \left(\frac{\partial x^{\nu'}}{\partial x^\nu} T^\nu\right) + \Gamma^{\nu'}_{\mu'\alpha'} \frac{\partial x^{\alpha'}}{\partial x^\alpha} T^\alpha \\ &= \frac{\partial x^\mu}{\partial x^{\mu'}} \frac{\partial x^{\nu'}}{\partial x^\nu}\, \partial_\mu T^\nu + \frac{\partial x^\mu}{\partial x^{\mu'}} \frac{\partial^2 x^{\nu'}}{\partial x^\mu \partial x^\nu} T^\nu + \Gamma^{\nu'}_{\mu'\alpha'} \frac{\partial x^{\alpha'}}{\partial x^\alpha} T^\alpha \\ &= \frac{\partial x^\mu}{\partial x^{\mu'}} \frac{\partial x^{\nu'}}{\partial x^\nu}\, \nabla_\mu T^\nu + \underbrace{\left(\frac{\partial x^\mu}{\partial x^{\mu'}} \frac{\partial x^{\nu'}}{\partial x^\nu}\, \Gamma^\nu_{\mu\alpha} - \frac{\partial x^\mu}{\partial x^{\mu'}} \frac{\partial^2 x^{\nu'}}{\partial x^\mu \partial x^\alpha} - \Gamma^{\nu'}_{\mu'\alpha'} \frac{\partial x^{\alpha'}}{\partial x^\alpha}\right)}_{0} T^\alpha. \end{aligned}$$

Es decir, $\nabla_\mu T^\nu$ es un tensor si los coeficientes de conexión
transforman como

$$\Gamma^{\nu'}_{\mu'\alpha'} = \frac{\partial x^\mu}{\partial x^{\mu'}} \frac{\partial x^\alpha}{\partial x^{\alpha'}} \frac{\partial x^{\nu'}}{\partial x^\nu}\, \Gamma^\nu_{\mu\alpha} + \frac{\partial x^{\nu'}}{\partial x^\mu} \frac{\partial^2 x^\mu}{\partial x^{\mu'} \partial x^{\alpha'}}.$$

Por lo tanto, $\Gamma^\nu_{\mu\alpha}$ no son las componentes de un tensor
$(1,2)$.

### Derivada covariante de un covector

Consideremos $f \equiv \omega_\nu T^\nu$; como $\nabla_\mu f = \partial_\mu f$:

$$\nabla_\mu(\omega_\nu T^\nu) = \partial_\mu(\omega_\nu T^\nu) = (\partial_\mu \omega_\nu) T^\nu + \omega_\nu(\partial_\mu T^\nu),$$

y también

$$\nabla_\mu(\omega_\nu T^\nu) = (\nabla_\mu \omega_\nu) T^\nu + \omega_\nu(\nabla_\mu T^\nu) = (\nabla_\mu \omega_\nu) T^\nu + \omega_\nu(\partial_\mu T^\nu + \Gamma^\nu_{\mu\alpha} T^\alpha).$$

Comparando ambas ecuaciones:

$$\nabla_\mu \omega_\nu = \partial_\mu \omega_\nu - \Gamma^\alpha_{\mu\nu} \omega_\alpha.$$

Esto se generaliza a tensores arbitrarios; por ejemplo:

$$\nabla_\mu T^\gamma_{\alpha\beta} = \partial_\mu T^\gamma_{\alpha\beta} + \Gamma^\gamma_{\mu\lambda} T^\lambda_{\alpha\beta} - \Gamma^\lambda_{\mu\alpha} T^\gamma_{\lambda\beta} - \Gamma^\lambda_{\mu\beta} T^\gamma_{\alpha\lambda}.$$

Hasta ahora no hemos usado el tensor métrico para definir $\nabla$.

**Definición (conexión).** Sean $X$ e $Y$ campos vectoriales sobre
$\mathcal{M}$. El símbolo $\nabla_X Y$ denota la derivada del campo $Y$ a lo
largo del flujo de $X$. De hecho, $\nabla$ es un mapa

$$\begin{aligned} \nabla :\ &\mathfrak{X}(\mathcal{M}) \times \mathfrak{X}(\mathcal{M}) \to \mathfrak{X}(\mathcal{M}) \\ &(X, Y) \mapsto \nabla_X Y \end{aligned}$$

que satisface:

- $\nabla$ es lineal en la primera variable y aditivo en la
  segunda: $$\nabla_{fX + hY} Z = f\nabla_X Z + h\nabla_Y Z,\quad \nabla_X(Y + Z) = \nabla_X Y + \nabla_X Z,$$
  donde $f, h \in \mathcal{C}^\infty(\mathcal{M})$ son funciones y $X, Y, Z \in
  \mathfrak{X}(\mathcal{M})$ son campos vectoriales.
- $\nabla$ obedece la regla de Leibniz en la segunda
  variable: $$\nabla_X(fY) = X(f)Y + f\nabla_X Y.$$

El operador $\nabla$ es llamado una **conexión**. Existe un número infinito de
conexiones sobre una variedad $\mathcal{M}$; sin embargo, dada una métrica de
Riemann $g$ sobre $\mathcal{M}$, hay una elección natural: la conexión de
Levi-Civita.

**Definición (conexión de Levi-Civita).** Es la conexión única tal que:

- Libre de torsión: $T^\alpha_{\mu\nu} \equiv \Gamma^\alpha_{\mu\nu} -
  \Gamma^\alpha_{\nu\mu} = 0$.
- Compatible con la métrica: $\nabla_\lambda g_{\mu\nu} = 0$.

Construyamos la conexión de Levi-Civita escribiendo $\nabla_\lambda g_{\mu\nu} =
0$ tres veces:

$$\begin{aligned} \nabla_\lambda g_{\mu\nu} &= \partial_\lambda g_{\mu\nu} - \Gamma^\sigma_{\lambda\mu} g_{\sigma\nu} - \Gamma^\sigma_{\lambda\nu} g_{\mu\sigma} = 0 &&(a) \\ \nabla_\mu g_{\nu\lambda} &= \partial_\mu g_{\nu\lambda} - \Gamma^\sigma_{\mu\nu} g_{\sigma\lambda} - \Gamma^\sigma_{\mu\lambda} g_{\nu\sigma} = 0 &&(b) \\ \nabla_\nu g_{\lambda\mu} &= \partial_\nu g_{\lambda\mu} - \Gamma^\sigma_{\nu\lambda} g_{\sigma\mu} - \Gamma^\sigma_{\nu\mu} g_{\lambda\sigma} = 0 &&(c) \end{aligned}$$

La combinación $(a) - (b) - (c)$ da

$$\partial_\lambda g_{\mu\nu} - \partial_\mu g_{\nu\lambda} -\partial_\nu g_{\lambda\mu} + 2\Gamma^\sigma_{\mu\nu} g_{\sigma\lambda} = 0 \quad\Rightarrow\quad \Gamma^\alpha_{\mu\nu} = \frac{1}{2}g^{\alpha\lambda} (\partial_\mu g_{\nu\lambda} + \partial_\nu g_{\lambda\mu} -\partial_\lambda g_{\mu\nu}).$$

**Nota.** De espacio-tiempo plano a curvo: las ecuaciones relativistas deben
construirse con derivadas covariantes, no parciales; al pasar de la Relatividad
Especial a la General, $\partial_\mu \to \nabla_\mu$. Por ejemplo:

$$\begin{aligned} \partial_\nu F^{\mu\nu} = J^\mu &\quad\to\quad \nabla_\nu F^{\mu\nu} = J^\mu \\ \partial_\nu T^{\mu\nu} = 0 &\quad\to\quad \nabla_\nu T^{\mu\nu} = 0 \end{aligned}$$

## Transporte paralelo y geodésicas

Dada una conexión $\nabla$ sobre un fibrado vectorial $E$, podemos definir
direcciones horizontales en el espacio $\Gamma(E)$ de secciones. Una sección $s
\in \Gamma(E)$ es **paralela** a lo largo de un camino $\gamma : I \to
\mathcal{M}$ si

$$\nabla_{\dot{\gamma}(t)} s = 0\quad\text{para } t \in I.$$

En coordenadas locales:

$$\frac{ds_i}{dt} + \sum_{j=1}^n s_j (A_\mu)_i^j \frac{dx^\mu}{dt} = 0.$$

Un teorema de ecuaciones diferenciales ordinarias dice que, dadas condiciones
iniciales $s(t = 0) \in E_{\gamma(0)}$, podemos transportar paralelamente a lo
largo de $\gamma(t)$, obteniendo el mapa

$$E_{\gamma(0)} \ni s(t = 0) \mapsto s(t = 1) \in E_{\gamma(1)}.$$

En particular, para una curva cerrada $p = \gamma(0) = \gamma(1)$, obtenemos un
mapa $\tau_\gamma : E_p \to E_p$. Para dos curvas $\gamma_1, \gamma_2$ tenemos
la composición $\tau_{\gamma_1 \circ \gamma_2} = \tau_{\gamma_1} \circ
\tau_{\gamma_2}$ y la inversa $\tau_{\gamma^{-1}} = \tau_\gamma^{-1}$; estos
mapas forman un grupo llamado **grupo de holonomía**.

En geometría euclidiana, las líneas paralelas se mantienen paralelas. ¿Cómo se
generaliza esto a espacios curvos? En espacio-tiempo plano, el transporte
paralelo de un vector $v^\mu$ a lo largo de una curva $x^\mu(\lambda)$ significa

$$\frac{dv^\mu}{d\lambda} = \frac{dx^\nu}{d\lambda}\, \partial_\nu v^\mu = 0 \quad\text{(espacio-tiempo plano)}.$$

Generalizamos al espacio-tiempo curvo cambiando $\partial \to \nabla$:

$$\begin{aligned} \frac{Dv^\mu}{D\lambda} = \frac{dx^\nu}{d\lambda}\, \nabla_\nu v^\mu &= 0 \quad\text{(espacio-tiempo curvo)} \\ \frac{dv^\mu}{d\lambda} + \Gamma^\mu_{\sigma\nu} \frac{dx^\sigma}{d\lambda} v^\nu &= 0, \end{aligned}$$

donde $\Gamma^\mu_{\sigma\nu}$ determina cómo las componentes de un vector
cambian a lo largo de una curva.

Una **geodésica** es una curva a lo largo de la cual el vector tangente
$\frac{dx^\mu}{d\lambda}$ se transporta en paralelo:

$$v^\mu = \frac{dx^\mu}{d\lambda} \quad\Rightarrow\quad v^\nu \nabla_\nu v^\mu = 0 \quad\Rightarrow\quad \frac{d^2 x^\mu}{d\lambda^2} + \Gamma^\mu_{\sigma\nu} \frac{dx^\sigma}{d\lambda} \frac{dx^\nu}{d\lambda} = 0,$$

que coincide con la ecuación geodésica al identificar $\Gamma^\mu_{\sigma\nu}$
con la conexión de Levi-Civita.

## Simetrías y vectores de Killing

Un campo vectorial $X$ sobre una variedad riemanniana $(\mathcal{M}, g)$ es un
**vector de Killing** si su flujo preserva la métrica, $\phi_t^{\ast} g = g$, o
equivalentemente si la derivada de Lie de la métrica se anula:

$$\mathcal{L}_X g = 0.$$

Escribiendo la métrica $\mathrm{d}s^2 = g_{ij}\, \mathrm{d}x^i \mathrm{d}x^j$ y
el campo $X = X^k \partial_k$ en coordenadas locales $(u; x^1, \dots, x^n)$, la
ecuación de Killing queda

$$X^k \partial_k g_{ij} + g_{kj} \partial_i X^k + g_{ik} \partial_j X^k = 0.$$

Con la métrica $g$ tenemos un isomorfismo entre campos vectoriales y 1-formas,
$\hat{g} : \mathfrak{X}(\mathcal{M}) \simeq \Omega^1(\mathcal{M})$, dado por
$\hat{g}(X)(Y) = g(X, Y)$ para $X, Y \in \mathfrak{X}(\mathcal{M})$. Usando este
isomorfismo $T_p\mathcal{M} \simeq T_p^{\ast}\mathcal{M}$ podemos inducir un
producto interno sobre $T_p^{\ast}\mathcal{M}$.

Consideremos $x^\mu \to \tilde{x}^\mu(x)$ como una transformación activa entre
puntos de la variedad. Puntos vecinos se conectan por transformaciones
infinitesimales:

$$\tilde{x}^\mu(x) = x^\mu + \delta x^\mu = x^\mu - v^\mu.$$

**Proposición.** La métrica cambia como $\delta g_{\mu\nu} = \nabla_\mu v_\nu +
\nabla_\nu v_\mu$.

_Demostración._ Recordemos que

$$g_{\mu\nu}(x) \to \tilde{g}_{\mu\nu}(\tilde{x}) = \frac{\partial x^\rho}{\partial \tilde{x}^\mu} \frac{\partial x^\lambda}{\partial \tilde{x}^\nu}\, g_{\rho\lambda}(x),$$

donde

$$\frac{\partial \tilde{x}^\mu}{\partial x^\rho} = \delta^\mu_\rho -\partial_\rho v^\mu \quad\Rightarrow\quad \frac{\partial x^\rho}{\partial \tilde{x}^\mu} = \delta^\rho_\mu +\partial_\mu v^\rho.$$

Así obtenemos

$$\tilde{g}_{\mu\nu}(\tilde{x}) = (\delta^\rho_\mu + \partial_\mu v^\rho) (\delta^\lambda_\nu + \partial_\nu v^\lambda) g_{\rho\lambda}(x) = g_{\mu\nu}(x) + \partial_\mu v^\rho g_{\rho\nu}(x) + \partial_\nu v^\lambda g_{\mu\lambda}(x).$$

Escribiendo $g_{\mu\nu}(x) = g_{\mu\nu}(\tilde{x} + v) = g_{\mu\nu}(\tilde{x}) +
v^\lambda \partial_\lambda g_{\mu\nu}$, obtenemos

$$\begin{aligned} \delta g_{\mu\nu} &= \tilde{g}_{\mu\nu}(\tilde{x}) - g_{\mu\nu}(\tilde{x}) \\ &= v^\lambda \partial_\lambda g_{\mu\nu} + \partial_\mu v^\rho g_{\rho\nu} + \partial_\nu v^\lambda g_{\mu\lambda} \\ &= \nabla_\mu v_\nu + \nabla_\nu v_\mu. \end{aligned}$$

Para una transformación de simetría, $\delta g_{\mu\nu} = 0$ y por tanto

$$\nabla_\mu v_\nu + \nabla_\nu v_\mu = 0$$

(la **ecuación de Killing**), donde $v^\mu$ es un vector de Killing. Algunas
propiedades:

- Si $\partial_\alpha g_{\mu\nu} = 0$, entonces $\partial_\alpha$ es un vector
  de Killing.
- Si $K$ y $Z$ son vectores de Killing, entonces $\alpha K + \beta Z$ lo es.
- Si $K$ y $Z$ son vectores de Killing, entonces $[K, Z]$ lo es.

**Ejemplo.** Consideremos $\mathbb{R}^3$: $\mathrm{d}x^2 + \mathrm{d}y^2 +
\mathrm{d}z^2$. Tres vectores de Killing son $X = \partial_x$, $Y = \partial_y$
y $Z = \partial_z$, con componentes $X^\mu = (1, 0, 0)$, $Y^\mu = (0, 1, 0)$,
$Z^\mu = (0, 0, 1)$: son las traslaciones a lo largo de $x$, $y$, $z$. Cambiando
a coordenadas polares

$$x = r\sin\theta\cos\varphi,\quad y = r\sin\theta\sin\varphi,\quad z = r\cos\theta,$$

obtenemos $\mathrm{d}s^2 = \mathrm{d}r^2 + r^2\mathrm{d}\theta^2 +
r^2\sin^2\theta\, \mathrm{d}\varphi^2$. Otro vector de Killing es

$$R = \partial_\varphi = -y\, \partial_x + x\, \partial_y \quad\Rightarrow\quad R^\mu = (-y, x, 0).$$

Permutando coordenadas obtenemos $R^\mu = (-y, x, 0)$, $S^\mu = (z, 0, -x)$,
$T^\mu = (0, -z, y)$: las rotaciones alrededor de $z$, $y$ y $x$
respectivamente.

**Teorema de Noether.** Simetrías $\Rightarrow$ cantidades conservadas.

**Proposición.** Consideremos una geodésica con vector tangente $P^\mu =
\frac{dx^\mu}{d\lambda}$. Entonces $Q = K^\mu P_\mu$ es conservada a lo largo de
la geodésica.

_Demostración._ Tomemos la derivada direccional de $Q$:

$$\begin{aligned} \frac{D(K^\nu P_\nu)}{D\lambda} &= P^\mu \nabla_\mu(K^\nu P_\nu) = P^\mu P^\nu \nabla_\mu K_\nu + (P^\mu \nabla_\mu P^\nu) K_\nu \\ &= \frac{1}{2}P^\mu P^\nu (\nabla_\mu K_\nu + \nabla_\nu K_\mu) = 0. \end{aligned}$$

**Ejemplo.**

- Traslaciones temporales $K = \partial_t$: $Q = K^\mu P_\mu = P_0$ (energía).
- Traslaciones espaciales $K = \partial_i$: $Q = P_i$ (momentum).
- Rotaciones $K = \partial_\varphi$: $Q = P_\varphi$ (momento angular).

Sea $(u, \{x^i\})$ un sistema de coordenadas locales sobre $\mathcal{M}$. Ya que
$\nabla_{\partial/\partial x^j} \frac{\partial}{\partial x^k}$ es un campo
vectorial, puede expresarse como combinación lineal de los campos de la base
sobre $u$:

$$\nabla_{\frac{\partial}{\partial x^j}} \frac{\partial}{\partial x^k} := \Gamma^i_{jk} \frac{\partial}{\partial x^i},$$

donde $\Gamma^i_{jk}$ son los símbolos de Christoffel. Si escribimos los campos
$X = X^i \frac{\partial}{\partial x^i}$, $Y = Y^i \frac{\partial}{\partial x^i}$
en esta base, la derivada covariante se expresa como

$$\nabla_X Y = X^i \left(\frac{\partial Y^k}{\partial x^i} + \Gamma^k_{ij} Y^j\right) \frac{\partial}{\partial x^k}.$$

Sea $\gamma : I \to \mathcal{M}$ una curva sobre $\mathcal{M}$ y definamos

$$J(\gamma) = \{\text{campos vectoriales a lo largo de } \gamma\}.$$

Dada la conexión $\nabla$, podemos definir la derivada covariante a lo largo de
$\gamma$, un mapa $\frac{D}{dt} : J(\gamma) \to J(\gamma)$ tal que:

- $\frac{D(x + y)}{dt} = \frac{Dx}{dt} + \frac{Dy}{dt}$.
- $\frac{D(fx)}{dt} = \frac{df}{dt}x + f\frac{Dx}{dt}$ para todo $f \in
  \mathcal{C}^\infty(I)$.
- Si $x \in J(\gamma)$ es inducido por un campo vectorial $\tilde{x}$
  ($\tilde{x}|_{\gamma(t)} = x(t)$ para todo $t \in I$), entonces
  $\frac{Dx}{dt}\big|_{t=0} = \nabla_{\dot{\gamma}(0)} \tilde{x}$.

En coordenadas locales:

$$\frac{Dx}{dt} = \left(\frac{dx^k}{dt} + \Gamma^k_{ij} \frac{dx^i}{dt} x^j\right) \frac{\partial}{\partial x^k},$$

donde $\gamma(t) = (x^1(t), \dots, x^n(t))$.

Dado un camino $\gamma(t)$ (no necesariamente geodésica), un campo vectorial $X$
es un **campo paralelo** a lo largo de $\gamma$ si $\frac{DX}{dt} = 0$. Los
símbolos de Christoffel $\Gamma^k_{ij}$, el camino $\gamma$ y las derivadas
$\frac{dx^i}{dt}$ son conocidos, así que esto es un sistema de $n$ ecuaciones
diferenciales lineales de primer orden:

$$\frac{dx^k}{dt} + \Gamma^k_{ij} x^j \frac{dx^i}{dt} = 0 \quad\text{para } k = 1, \dots, n,$$

con una única solución $x(t)$ para condiciones iniciales $x(0) \in
T_{\gamma(0)}\mathcal{M}$. El vector $x(t)$ se obtiene de $x(0)$ por transporte
paralelo a lo largo de $\gamma$.

## Curvatura de Riemann

Consideremos un paralelogramo infinitesimal:

{{< img src="transporte-paralelo-esfera.png" alt="Un vector transportado paralelamente a lo largo de una curva sobre una esfera." caption="" class="mx-auto block w-1/2" >}}
{{< img src="transporte-paralelogramo.png" alt="Paralelogramo infinitesimal con lados A y B y los dos caminos alternativos de transporte paralelo entre esquinas opuestas." caption="" class="mx-auto block w-2/3" >}}

El cambio del vector a lo largo de un lado $\delta x^\rho$ es

$$\begin{aligned} \delta V^\mu &= \frac{dV^\mu}{d\lambda}\delta\lambda = -\Gamma^\mu_{\nu\rho} V^\nu \frac{dx^\rho}{d\lambda}\delta\lambda = -\Gamma^\mu_{\nu\rho} V^\nu \delta x^\rho, \end{aligned}$$

usando $\frac{DV^\mu}{D\lambda} = \frac{dV^\mu}{d\lambda} + \Gamma^\mu_{\nu\rho}
V^\nu \frac{dx^\rho}{d\lambda} = 0$.

El transporte paralelo a lo largo de los dos caminos da:

$$\begin{aligned} \delta V^\mu_{(1)} &= -\Gamma^\mu_{\nu\rho}(x) V^\nu(x) A^\rho - \Gamma^\mu_{\nu\rho}(x + A) V^\nu(x + A) B^\rho, \\ \delta V^\mu_{(2)} &= -\Gamma^\mu_{\nu\rho}(x) V^\nu(x) B^\rho - \Gamma^\mu_{\nu\rho}(x + B) V^\nu(x + B) A^\rho. \end{aligned}$$

La diferencia es

$$\begin{aligned} \delta V^\mu &= \delta V^\mu_{(1)} - \delta V^\mu_{(2)} \\ &= \partial_\sigma(\Gamma^\mu_{\nu\rho} V^\nu) B^\sigma A^\rho - \partial_\sigma(\Gamma^\mu_{\nu\rho} V^\nu) A^\sigma B^\rho + \cdots \\ &= \bigl(\partial_\sigma \Gamma^\mu_{\nu\rho} V^\nu + \Gamma^\mu_{\nu\rho} \partial_\sigma V^\nu - \partial_\rho \Gamma^\mu_{\nu\sigma} V^\nu - \Gamma^\mu_{\nu\sigma} \partial_\rho V^\nu\bigr) A^\rho B^\sigma. \end{aligned}$$

Usando $\partial_\sigma V^\nu = -\Gamma^\nu_{\sigma\lambda} V^\lambda$:

$$\delta V^\mu = R^\mu_{\nu\rho\sigma} A^\rho B^\sigma V^\nu,$$

donde definimos el **tensor de Riemann** como

$$R^\mu_{\nu\rho\sigma} = \partial_\rho \Gamma^\mu_{\nu\sigma} - \partial_\sigma \Gamma^\mu_{\nu\rho} + \Gamma^\mu_{\rho\lambda} \Gamma^\lambda_{\nu\sigma} - \Gamma^\mu_{\sigma\lambda} \Gamma^\lambda_{\nu\rho}.$$

Por otra parte, consideremos el conmutador de derivadas covariantes:

$$\begin{aligned} [\nabla_\mu, \nabla_\nu] V^\rho &= \nabla_\mu \nabla_\nu V^\rho - \nabla_\nu \nabla_\mu V^\rho \\ &= \partial_\mu(\nabla_\nu V^\rho) - \Gamma^\lambda_{\mu\nu} \nabla_\lambda V^\rho + \Gamma^\rho_{\mu\sigma} \nabla_\nu V^\sigma - (\mu \leftrightarrow \nu) \\ &= \bigl(\partial_\mu \Gamma^\rho_{\nu\sigma} - \partial_\nu \Gamma^\rho_{\mu\sigma} + \Gamma^\rho_{\mu\lambda} \Gamma^\lambda_{\nu\sigma} - \Gamma^\rho_{\nu\lambda} \Gamma^\lambda_{\mu\sigma}\bigr) V^\sigma -2\Gamma^\lambda_{\mu\nu} \nabla_\lambda V^\rho. \end{aligned}$$

Así encontramos

$$[\nabla_\mu, \nabla_\nu] V^\rho = R^\rho_{\sigma\mu\nu} V^\sigma - T^\lambda_{\mu\nu} \nabla_\lambda V^\rho,$$

y para la conexión de Levi-Civita:

$$[\nabla_\mu, \nabla_\nu] V^\rho = R^\rho_{\sigma\mu\nu} V^\sigma,$$

conocida como la **identidad de Ricci**.

**Definición (torsión).** El tensor de torsión es un mapa de dos campos
vectoriales a un tercer campo vectorial:

$$T(X, Y) = \nabla_X Y - \nabla_Y X - [X, Y].$$

**Definición (tensor de Riemann).** Es un mapa de tres campos vectoriales a un
cuarto campo vectorial:

$$R(X, Y)Z = \nabla_X \nabla_Y Z - \nabla_Y \nabla_X Z - \nabla_{[X, Y]} Z.$$

Podemos considerar el transporte paralelo sobre $S^n$ a lo largo de un camino
cerrado recorrido en contra de las agujas del reloj: al volver, el vector es
diferente al inicial. La curvatura de Riemann mide esa diferencia.

{{< img src="transporte-bucle.png" alt="Un vector transportado paralelamente alrededor de un lazo cerrado sobre una esfera regresa al punto inicial rotado." caption="" class="mx-auto block w-1/2" >}}

Si el camino cerrado se parametriza como $(t, s) \mapsto \gamma(t, s)$, la
diferencia de dos vectores viene dada por el tensor de Riemann:

$$\frac{D}{dt}\frac{D}{ds}X - \frac{D}{ds}\frac{D}{dt}X = R\left(\frac{d\gamma}{dt}, \frac{d\gamma}{ds}\right)X.$$

Sea $(\mathcal{M}, g)$ una variedad de Riemann y $\nabla$ la conexión de
Levi-Civita. La curvatura correspondiente es el tensor de curvatura de Riemann;
con la notación

$$\begin{aligned} R(x, y, z, w) &:= g(R(x, y)z, w) \\ R(\partial_i, \partial_j, \partial_k, \partial_l) &:= R_{ijkl} := R^s_{jkl} g_{si}, \end{aligned}$$

el tensor de curvatura satisface las siguientes propiedades:

- $R(x, y, z, w) = -R(y, x, z, w)$.
- $R(x, y, z, w) = -R(x, y, w, z)$.
- $R(x, y, z, w) = R(z, w, x, y)$.
- $R(x, y)z + R(y, z)x + R(z, x)y = 0$ (primera identidad de Bianchi).
- $\nabla_w R(x, y)z + \nabla_x R(y, w)z + \nabla_y R(w, x)z = 0$ (segunda
  identidad de Bianchi).

En coordenadas locales, estas propiedades se reescriben como:

- $R_{\mu\nu\rho\sigma} = -R_{\nu\mu\rho\sigma}$.
- $R_{\mu\nu\rho\sigma} = -R_{\mu\nu\sigma\rho}$.
- $R_{\mu\nu\rho\sigma} = R_{\rho\sigma\mu\nu}$.
- $R_{\mu\nu\rho\sigma} + R_{\mu\rho\sigma\nu} + R_{\mu\sigma\nu\rho} = 0$.
- $\nabla_\lambda R_{\mu\nu\rho\sigma} + \nabla_\nu R_{\lambda\mu\rho\sigma} +
  \nabla_\mu R_{\nu\lambda\rho\sigma} = 0$.

**Simetrías del tensor de Riemann.** Solo 20 de las $4^4 = 256$ componentes de
$R^\mu_{\nu\rho\sigma}$ son independientes; el resto se relaciona por las
simetrías de $R_{\mu\nu\rho\sigma} = g_{\mu\lambda} R^\lambda_{\nu\rho\sigma}$.

Contrayendo el primer y último índice del tensor de curvatura de Riemann se
obtiene el **tensor de Ricci**:

$$\mathrm{Ric}(g) = R_{ij}\, \mathrm{d}x^j \otimes \mathrm{d}x^i, \quad R_{ij} := R^s_{ijs} = R_{kijl} g^{kl}.$$

Si existe una constante $\Lambda$ tal que $R_{ij} = \Lambda g_{ij}$, entonces
$(\mathcal{M}, g)$ es una **variedad de Einstein**. Contrayendo los índices de
nuevo obtenemos el **escalar de curvatura**:

$$R := R_{ij} g^{ij}.$$

**Definición (tensor de Ricci).** La contracción del tensor de Riemann es

$$R_{\mu\nu} = R^\lambda_{\mu\nu\lambda} = \partial_\lambda \Gamma^\lambda_{\mu\nu} - \partial_\nu \Gamma^\lambda_{\mu\lambda} + \Gamma^\lambda_{\lambda\rho} \Gamma^\rho_{\mu\nu} - \Gamma^\rho_{\mu\lambda} \Gamma^\lambda_{\nu\rho}.$$

**Definición (escalar de Ricci).** La traza del tensor de Ricci es

$$R = R^\mu_\mu = g^{\mu\nu} R_{\mu\nu}.$$
