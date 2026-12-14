---
title: "Geometría diferencial"
description:
  "Espacios topológicos, variedades diferenciables, espacios tangentes, campos
  vectoriales, formas diferenciales y el teorema de Stokes."
lead:
  "Espacios topológicos, variedades diferenciables, espacios tangentes, campos
  vectoriales, formas diferenciales y el teorema de Stokes."
date: 2023-05-06T00:00:00
draft: false
weight: 10
contributors: ["richard-avalos"]
types: ["física"]
---

## Espacios topológicos

La noción de variedad diferenciable (_manifold_) se construye sobre los espacios
topológicos. La topología provee conjuntos abiertos y cerrados que permiten
definir conceptos como continuidad, conectividad y convergencia.

**Definición (topología y espacio topológico).** Sea $X$ un conjunto y
$\mathcal{T}$ una colección de subconjuntos de $X$ que satisface las siguientes
propiedades:

- $\varnothing$ y $X$ están en $\mathcal{T}$.
- Para toda subcolección $\{u_i \in \mathcal{T} \mid i \in I\}$, $\bigcup_i u_i
  \in \mathcal{T}$.
- Si $u_1, u_2 \in \mathcal{T}$, entonces $u_1 \cap u_2 \in \mathcal{T}$ (y, por
  inducción, toda intersección finita de abiertos está en $\mathcal{T}$).

Entonces $\mathcal{T}$ es llamada una **topología** y $(X, \mathcal{T})$ un
**espacio topológico**.

**Nota.** Usualmente denotamos $X$ como el espacio topológico por brevedad. Un
elemento de $\mathcal{T}$ es llamado un conjunto abierto.

**Recordatorio.** Una función mapea elementos de su dominio a elementos de su
codominio. Dada una función $f : X \to Y$:

- La función es **inyectiva** (uno a uno) si cada elemento del codominio se
  asigna como máximo a un elemento del dominio, o equivalentemente, si elementos
  distintos del dominio se asignan a elementos distintos del codominio:
  $\forall\, x, x' \in X,\ f(x) = f(x') \Rightarrow x = x'$.

  {{< svg src="inyectiva.typ" alt="Diagrama de una función inyectiva: cada elemento del codominio Y recibe a lo sumo una flecha desde el dominio X." caption="Función inyectiva: a cada elemento de $Y$ llega como máximo una flecha." >}}

- La función es **sobreyectiva**, o sobre, si cada elemento del codominio está
  mapeado por al menos un elemento del dominio. Es decir, la imagen y el
  codominio de la función son iguales: $\forall\, y \in Y,\ \exists\, x \in X
  \text{ tal que } y = f(x)$.

  {{< svg src="sobreyectiva.typ" alt="Diagrama de una función sobreyectiva: cada elemento del codominio Y recibe al menos una flecha desde el dominio X." caption="Función sobreyectiva: a cada elemento de $Y$ llega al menos una flecha." >}}

- La función es **biyectiva** (uno a uno y sobre) si cada elemento del codominio
  está mapeado por exactamente un elemento del dominio. Es decir, la función es
  tanto inyectiva como sobreyectiva: $\forall\, y \in Y,\ \exists!\, x \in X
  \text{ tal que } y = f(x)$.

  {{< svg src="biyectiva.typ" alt="Diagrama de una función biyectiva: cada elemento del codominio Y recibe exactamente una flecha desde el dominio X." caption="Función biyectiva: a cada elemento de $Y$ llega exactamente una flecha." >}}

Sean $(X, \mathcal{T})$ y $(X', \mathcal{T}')$ dos espacios topológicos. Un mapa
$f : X \to X'$ es llamado **continuo** si y solo si $f^{-1}(V) \in \mathcal{T}$
para todo $V \in \mathcal{T}'$. Si $f$ es biyectivo y tanto $f$ como $f^{-1} :
X' \to X$ son continuos, entonces $f$ es llamado un **homeomorfismo**.

Sea $(X, \mathcal{T})$ un espacio topológico. Un subconjunto $V$ de $X$ es
**cerrado** si su complemento en $X$ es un conjunto abierto, es decir, $X - V
\in \mathcal{T}$. De acuerdo con la definición, $X$ y $\varnothing$ son
cerrados, con las siguientes propiedades:

- Para una colección $\{V_i \mid i \in I\}$ de conjuntos cerrados, $\bigcap_i
  V_i$ también es cerrado.
- Para los conjuntos cerrados $V_1, V_2$, $V_1 \cup V_2$ es cerrado.

Una familia $\{u_i\}$ de conjuntos abiertos de $X$ es llamada un **recubrimiento
abierto** de $X$ si $\bigcup_{i \in I} u_i = X$.

**Definición (espacio compacto).** Un espacio topológico es **compacto** si cada
recubrimiento de $X$ tiene un subrecubrimiento finito: si $X = \bigcup_{i \in I}
u_i$ para una colección de conjuntos abiertos $\{u_i \mid i \in I\}$, entonces
podemos encontrar finitos $u_{i_k}$ ($k = 1, \dots, n$) tales que $X =
\bigcup_{k=1}^n u_{i_k}$.

La compacidad generaliza la noción de subconjuntos cerrados y acotados del
espacio euclidiano $\mathbb{R}^n$.

**Definición (espacio conexo).** Un espacio topológico $X$ es **conexo** si no
puede escribirse como $X = X_1 \cup X_2$, donde $X_1$ y $X_2$ son subconjuntos
abiertos no vacíos y $X_1 \cap X_2 = \varnothing$. De lo contrario $X$ es
llamado disconexo.

**Definición (espacio arco-conexo).** Un espacio topológico es **arco-conexo**
(_path-connected_) si para cada par de puntos $x$ y $x'$ en $X$ hay un camino en
$X$ de $x$ a $x'$: una función continua $p : [0,1] \to X$ tal que $p(0) = x$ y
$p(1) = x'$. Todo espacio arco-conexo es conexo, pero lo contrario no es cierto.

**Definición (espacio cociente).** Sea $(X, \mathcal{T})$ un espacio topológico
y $\sim$ una relación de equivalencia en $X$. Podemos definir una topología en
el conjunto cociente $X/{\sim}$ dada por $\mathcal{T}' = \{u \mid u \subset
X/{\sim},\ p^{-1}(u) \in \mathcal{T}\}$, donde $p : X \to X/{\sim}$ es la
proyección. Entonces $(X/{\sim}, \mathcal{T}')$ es el espacio cociente de $(X,
\mathcal{T})$.

Supongamos que $\mathcal{T}$ da una topología a $X$. Un conjunto $N$ es una
**vecindad** de un punto $x \in X$ si $N$ es un subconjunto de $X$ que contiene
algún conjunto abierto $u_i$ al que pertenece $x$.

**Definición (espacio de Hausdorff).** Un espacio topológico se llama **espacio
de Hausdorff** si para cada par de puntos distintos $x_1, x_2$ de $X$ existen
vecindades $u_1$ y $u_2$ de $x_1$ y $x_2$, respectivamente, que son disjuntas.
En términos generales, dos puntos se pueden "separar" en un espacio de
Hausdorff. Puede sonar obvio, pero existen espacios topológicos que no pueden
separar dos puntos.

## Variedades diferenciables

**Definición (variedad diferenciable).** Sea $\mathcal{M}$ un espacio de
Hausdorff con base numerable (segundo numerable: su topología tiene una base
formada por una cantidad numerable de abiertos). $\mathcal{M}$ es llamada una
variedad suave (diferenciable) $n$-dimensional si cumple:

- $\mathcal{M} = \bigcup_\alpha u_\alpha$ es un recubrimiento abierto.
- Hay un mapa continuo e invertible $\phi_\alpha : u_\alpha \to
  \phi_\alpha(u_\alpha) \subseteq \mathbb{R}^n$, donde $\phi_\alpha(u_\alpha)$
  es abierto en $\mathbb{R}^n$.
- Para todo $\alpha, \beta$, $\phi_\alpha(u_\alpha \cap u_\beta)$ es abierto en
  $\mathbb{R}^n$ y las funciones de
  transición $$\phi_\alpha \circ \phi_\beta^{-1} : \phi_\beta(u_\alpha \cap u_\beta) \to \phi_\alpha(u_\alpha \cap u_\beta)$$
  son suaves.
{{< svg src="atlas.typ" alt="Dos cartas coordenadas que recubren una variedad: los abiertos u_alfa y u_beta se mapean a abiertos de R n, y en su intersección actúa la función de transición." caption="Dos cartas de un atlas y la función de transición sobre la intersección de sus dominios." >}}

$(u_\alpha, \phi_\alpha)$ es llamada una **carta de coordenadas** y
$\{(u_\alpha, \phi_\alpha)\}_\alpha$ un **atlas**. Podemos escribir
$\phi_\alpha = (x^1, \dots, x^n)$, donde cada $x^i : u_\alpha \to \mathbb{R}$ es
una coordenada local.

Un punto importante de la definición de una variedad suave es el siguiente: si
$(u_\alpha, \phi_\alpha)$ y $(u_\beta, \phi_\beta)$ son cartas de algún atlas y
$f : \mathcal{M} \to \mathbb{R}$, entonces $f \circ \phi_\alpha^{-1}$ es suave
en $\phi_\alpha(p)$ si y solo si $f \circ \phi_\beta^{-1}$ es suave en
$\phi_\beta(p)$ para todo $p \in u_\alpha \cap u_\beta$.

**Ejemplo (la esfera n-dimensional).** Consideremos la esfera $n$-dimensional

$$S^n = \{x = (x^0, \dots, x^n) \in \mathbb{R}^{n+1} : \|x\|^2 = 1\}.$$

Definimos un recubrimiento abierto $\mathcal{M} = S^n = \bigcup_i u_i$ con

$$u^+ = S^n \setminus \{\text{polo sur}\},\quad u^- = S^n \setminus \{\text{polo norte}\},$$

donde el polo norte es $x^0 = 1$ y el polo sur es $x^0 = -1$, y los mapas
continuos

$$\begin{aligned} \phi^+ &: u^+ \to \mathbb{R}^n;\ (x^0, \dots, x^n) \mapsto \frac{1}{1 + x^0}(x^1, \dots, x^n), \\ \phi^- &: u^- \to \mathbb{R}^n;\ (x^0, \dots, x^n) \mapsto \frac{1}{1 - x^0}(x^1, \dots, x^n). \end{aligned}$$

Este mapeo es la **proyección estereográfica**. Los mapas inversos son

$$(\phi^\pm)^{-1} : \mathbb{R}^n \to u^\pm;\ (x^1, \dots, x^n) \mapsto \frac{1}{1 + \|x\|^2}\bigl(\pm(1 - \|x\|^2),\, 2x^1, \dots, 2x^n\bigr).$$

Las funciones de transición están dadas por

$$\phi^+ \circ (\phi^-)^{-1}(x) = \frac{x}{\|x\|^2},\quad \phi^- \circ (\phi^+)^{-1}(x) = \frac{x}{\|x\|^2}.$$

De hecho, la esfera $n$-dimensional es una variedad compacta.

{{< svg src="proyeccion-estereografica.typ" alt="Proyección estereográfica de una esfera sobre un plano: la recta desde el polo norte N que pasa por un punto x de la esfera corta al plano en phi menos de x." caption="Proyección estereográfica de la esfera sobre el plano ecuatorial desde el polo norte." >}}

**Definición (subvariedad).** Sea $\mathcal{M}$ una variedad $n$-dimensional. Un
subconjunto $\mathcal{M}' \subset \mathcal{M}$ es llamado **subvariedad** si
satisface: para cada $p \in \mathcal{M}'$, existe una carta de coordenadas $(u;
x^1, \dots, x^n)$ tal que

$$\mathcal{M}' \cap u = \{q \in u \mid x^{n'+1}(q) = \cdots = x^n(q) = 0\}.$$

De hecho, $\mathcal{M}'$ es $n'$-dimensional, ya que podemos tomar coordenadas
locales $(u \cap \mathcal{M}'; x^1, \dots, x^{n'})$ alrededor de $p \in
\mathcal{M}'$. A veces $\mathcal{M}'$ es llamada subvariedad de **codimensión**
$n - n'$ en $\mathcal{M}$.

**Ejemplo.** $S^{n'} = \{x = (x^0, \dots, x^n) \in \mathbb{R}^{n+1} : \|x\|^2 =
1,\ x^{n'+1} = \cdots = x^n = 0\}$ es una subvariedad de $S^n$.

**Definición (mapa suave).** Sean $\mathcal{M}$ y $\mathcal{N}$ variedades con
$\dim(\mathcal{M}) = m$ y $\dim(\mathcal{N}) = n$. Un mapa $f : \mathcal{M} \to
\mathcal{N}$ es **suave** si para una carta $(u_\alpha, \phi_\alpha)$ de $p \in
\mathcal{M}$ y una carta $(V_\beta, \psi_\beta)$ de $f(p) \in \mathcal{N}$, el
mapa

$$\psi_\beta \circ f \circ \phi_\alpha^{-1} : \phi_\alpha\bigl(u_\alpha \cap f^{-1}(V_\beta)\bigr) \to \psi_\beta(V_\beta)$$

es suave.

Un mapa $f : \mathcal{M} \to \mathcal{N}$ es un **difeomorfismo** si $f$ es
suave, biyectivo y su mapa inverso $f^{-1}$ también es suave (esto exige $m =
n$). Además, $f$ es un **difeomorfismo local** en $p \in \mathcal{M}$ si existe
una vecindad $U$ de $p$ y una vecindad $V$ de $f(p)$ tales que $f : U \to V$ es
un difeomorfismo.

{{< svg src="funcion-suave.typ" alt="Un mapa f entre dos variedades M y N llevado a coordenadas: la composición psi f phi inversa conecta los abiertos de R m y R n." caption="Lectura en coordenadas de un mapa $f$ entre variedades." >}}

Equivalentemente, $f$ es suave en $p$ si $\psi \circ f \circ \phi^{-1}$ es suave
en $\phi(p)$ para cualquier par de cartas $(u, \phi)$ y $(V, \psi)$.

**Ejemplo.** Sean $\mathcal{M}$ y $\mathcal{N}$ variedades suaves. Entonces una
proyección $\mathcal{M} \times \mathcal{N} \to \mathcal{N}$ es un mapa suave.

**Ejemplo.** Una rotación de $S^1$ es un difeomorfismo.

## Espacio tangente

**Definición (vector tangente).** Un **vector tangente** $X_p$ en $p \in
\mathcal{M}$ es un mapa $X_p : \mathcal{C}^\infty(\mathcal{M}) \to \mathbb{R}$
que cumple:

- Linealidad: $X_p(\alpha f + \beta g) = \alpha X_p(f) + \beta X_p(g)$ para
  $\alpha, \beta \in \mathbb{R}$.
- Regla de Leibniz: $X_p(fg) = f(p)X_p(g) + X_p(f)g(p)$.

Un vector tangente $X_p$ se comporta como una derivada de orden 1 sobre
$\mathcal{C}^\infty(\mathcal{M})$. El conjunto de vectores tangentes en $p$ es
un espacio vectorial:

$$(X_p + Y_p)(f) = X_p(f) + Y_p(f),\quad (\alpha X_p)(f) = \alpha(X_p(f)).$$

Este espacio vectorial es llamado **espacio tangente** $T_p\mathcal{M}$ en $p
\in \mathcal{M}$.

Hay otra forma de pensar en vectores tangentes. Consideremos una curva, un mapa
suave $\gamma : I \to \mathcal{M}$ con $\gamma(0) = p$, donde $I =
(-\varepsilon, \varepsilon)$ es un intervalo abierto no vacío. Dos curvas
$\gamma_1, \gamma_2$ son **tangentes** en $p$ si

$$\gamma_1(0) = p = \gamma_2(0),\quad \frac{d}{dt}\phi(\gamma_1(t))\Big|_{t=0} = \frac{d}{dt}\phi(\gamma_2(t))\Big|_{t=0},$$

donde $(u, \phi)$ es una carta alrededor de $p$.

{{< svg src="espacio-tangente.typ" alt="Dos curvas sobre una variedad que pasan por el punto p y tienen la misma velocidad en coordenadas: definen el mismo vector tangente en el plano tangente." caption="Dos curvas con la misma velocidad en $p$ definen el mismo vector tangente." >}}

Podemos escribir dos curvas tangentes como $\gamma_1 \sim \gamma_2$, las cuales
forman una clase de equivalencia. Para toda $f \in
\mathcal{C}^\infty(\mathcal{M})$ podemos tomar la derivada de $f$ a lo largo de
$\gamma$:

$$X_p(f) = \frac{d}{dt}\Big|_{t=0} f(\gamma(t)).$$

Es fácil ver que $X_p$ satisface la definición de vector tangente. Así podemos
definir el espacio tangente en $p$:

$$T_p\mathcal{M} = \{\gamma : I \to \mathcal{M} \mid \gamma(0) = p\}/{\sim}.$$

Dadas unas coordenadas locales $\phi = (x^1, \dots, x^n)$, el vector tangente a
lo largo de una curva $\gamma$ se escribe

$$X_p = \sum_{i=1}^n X_p^i \frac{\partial}{\partial x^i}\Big|_p,\quad \text{donde } X_p^i = \frac{d}{dt}x^i(\gamma(t))\Big|_{t=0}.$$

Por lo tanto, $\left(\frac{\partial}{\partial x^1}, \dots,
\frac{\partial}{\partial x^n}\right)$ es una base de $T_p\mathcal{M}$.

Supongamos que tenemos también coordenadas $y^1, \dots, y^n$ cerca de $p$, dadas
por otra carta. Entonces

$$\frac{\partial}{\partial y^i}\Big|_p = \sum_{j=1}^n \frac{\partial x^j}{\partial y^i}(p)\, \frac{\partial}{\partial x^j}\Big|_p,$$

donde $\frac{\partial x^j}{\partial y^i}(p)$ es el **Jacobiano** en $p$.

**Definición (homomorfismo).** Un homomorfismo es una función $f : \mathbb{R}
\to \mathbb{S}$ que satisface:

- $f(a + b) = f(a) + f(b)$ para todo $a, b \in \mathbb{R}$.
- $f(ab) = f(a)f(b)$ para todo $a, b \in \mathbb{R}$.
- $f(1_{\mathbb{R}}) = 1_{\mathbb{S}}$.

**Definición (mapa tangente).** Sea $f : \mathcal{M}^m \to \mathcal{N}^n$ un
mapa suave entre dos variedades. Para $p \in \mathcal{M}$ y cada $v \in
T_p\mathcal{M}$, escogemos una curva $\gamma : (-\varepsilon, \varepsilon) \to
\mathcal{M}$ tal que $\gamma(0) = p$ y $\gamma'(0) = v$. El mapa tangente de $f$
en $p$,

$$\mathrm{d}f_p : T_p\mathcal{M} \to T_{f(p)}\mathcal{N},$$

es definido como $(\mathrm{d}f_p)(v) = \beta'(0)$, donde $\beta = f \circ \gamma
: (-\varepsilon, \varepsilon) \to \mathcal{N}$.

**Proposición (regla de la cadena).** Sean $\mathcal{M}$, $\mathcal{N}$ y
$\mathcal{P}$ variedades, y sean $f : \mathcal{M} \to \mathcal{N}$ y $g :
\mathcal{N} \to \mathcal{P}$ mapas suaves. Para $q \in \mathcal{M}$:

$$\mathrm{d}(g \circ f) = \mathrm{d}g_{f(q)} \circ \mathrm{d}f_q : T_q\mathcal{M} \to T_{(g \circ f)(q)}\mathcal{P}.$$

**Definición (rango).** Sea $f : \mathcal{M} \to \mathcal{N}$ un mapa suave. El
**rango** de $f$ en el punto $p$ es el rango del mapa tangente $\mathrm{d}f_p :
T_p\mathcal{M} \to T_{f(p)}\mathcal{N}$.

**Definición (inmersión, sumersión y encaje).** Sea $f : \mathcal{M} \to
\mathcal{N}$ un mapa suave y $\mathrm{d}f_p : T_p\mathcal{M} \to
T_{f(p)}\mathcal{N}$ su mapa tangente:

- $f$ es una **inmersión** si $\mathrm{d}f_p$ es inyectivo
  ($\operatorname{rank}(\mathrm{d}f_p) = \dim \mathcal{M}$) para todo $p \in
  \mathcal{M}$.
- $f$ es una **sumersión** si $\mathrm{d}f_p$ es sobreyectivo
  ($\operatorname{rank}(\mathrm{d}f_p) = \dim \mathcal{N}$) para todo $p \in
  \mathcal{M}$.
- $f$ es un **encaje** si $f$ es una inmersión y $f : \mathcal{M} \to
  f(\mathcal{M})$ es un homeomorfismo.

Si $\mathcal{M} \subset \mathcal{N}$ y el mapa de inclusión $i : \mathcal{M} \to
\mathcal{N}$ es un encaje, entonces $\mathcal{M}$ es una subvariedad de
$\mathcal{N}$, en el sentido de la definición de subvariedad dada arriba.

**Nota.**

- Una inmersión no es necesariamente un mapa inyectivo, por ejemplo $f :
  \mathbb{R} \to \mathbb{S}^1$, $f(\theta) = e^{i\theta}$.
- Una sumersión no es necesariamente un mapa sobreyectivo, por ejemplo $f :
  \mathbb{R} \to \mathbb{R}$, $f(x) = \arctan(x)$, con $f'(x) = \frac{1}{1 +
  x^2}$.

### El fibrado tangente

Consideremos la colección de espacios tangentes sobre cada punto $p$ de
$\mathcal{M}$:

$$T\mathcal{M} = \bigcup_{p \in \mathcal{M}} T_p\mathcal{M} = \{(p, X_p) \mid p \in \mathcal{M},\ X_p \in T_p\mathcal{M}\}.$$

Existe un mapa natural $\pi : T\mathcal{M} \to \mathcal{M}$ que envía $X_p \in
T_p\mathcal{M}$ a $p$ para cada $p \in \mathcal{M}$, con $\pi$ suave. Podemos
considerar $T\mathcal{M}$ como una variedad de dimensión $2\dim\mathcal{M}$,
llamada el **fibrado tangente** de $\mathcal{M}$.

Sean $x^1, \dots, x^n$ coordenadas sobre una carta $(u, \phi)$. Entonces, para
cada $p \in u$ y $X_p \in T_p\mathcal{M}$, existen $\alpha^1, \dots, \alpha^n
\in \mathbb{R}$ tales que

$$X_p = \sum_{i=1}^n \alpha^i \frac{\partial}{\partial x^i}\Big|_p.$$

Esto da una biyección

$$\begin{aligned} \tilde{\phi} :\ &\pi^{-1}(u) \to \phi(u) \times \mathbb{R}^n \\ &X_p \mapsto \bigl(x^1(p), \dots, x^n(p), \alpha^1, \dots, \alpha^n\bigr). \end{aligned}$$

Si $(V, \psi)$ es otra carta sobre $\mathcal{M}$ con coordenadas $y^1, \dots,
y^n$, entonces

$$\frac{\partial}{\partial x^i}\Big|_p = \sum_{j=1}^n \frac{\partial y^j}{\partial x^i}(p)\, \frac{\partial}{\partial y^j}\Big|_p,$$

de manera que $\tilde{\psi} \circ \tilde{\phi}^{-1} : \phi(U \cap V) \times
\mathbb{R}^n \to \psi(U \cap V) \times \mathbb{R}^n$ está dada por

$$\tilde{\psi} \circ \tilde{\phi}^{-1}(x^1, \dots, x^n, \alpha^1, \dots, \alpha^n) = \left(y^1, \dots, y^n, \sum_{i=1}^n \alpha^i \frac{\partial y^1}{\partial x^i}, \dots, \sum_{i=1}^n \alpha^i \frac{\partial y^n}{\partial x^i}\right)$$

y es suave.

### Campos vectoriales

Un mapa suave $X : \mathcal{M} \to T\mathcal{M}$ es llamado una **sección** de
$\pi : T\mathcal{M} \to \mathcal{M}$ si $\pi \circ X = \mathrm{id}_\mathcal{M}$:

{{< svg src="seccion-campo-vectorial.typ" alt="Diagrama de una sección: el campo X lleva cada punto de la variedad a su espacio tangente y la proyección pi lo devuelve al punto." caption="Un campo vectorial $X$ es una sección de la proyección $\pi$." >}}

Como es una asignación suave $X : p \mapsto X(p)$, es llamado un **campo
vectorial**.

**Ejemplo.** Sea $\mathbb{S}^n \subset \mathbb{R}^{n+1}$ una $n$-esfera. Tenemos
el campo vectorial $y = \sum_i y^i \frac{\partial}{\partial x^i}$, donde

$$y^i = \begin{cases} (-x^1, x^0, -x^3, x^2, \dots, -x^{2k+1}, x^{2k}) & n = 2k+1, \\ (-x^1, x^0, -x^3, x^2, \dots, -x^{2k+1}, x^{2k}, 0) & n = 2k+2. \end{cases}$$

Escribimos el conjunto de campos vectoriales como $\mathfrak{X}(\mathcal{M}) =
\Gamma(T\mathcal{M})$. De hecho, un campo vectorial $X \in
\mathfrak{X}(\mathcal{M})$ es un mapa $\mathcal{C}^\infty(\mathcal{M}) \to
\mathcal{C}^\infty(\mathcal{M})$ que satisface:

- $X(\alpha f + \beta g) = \alpha X(f) + \beta X(g)$ para todo $\alpha, \beta
  \in \mathbb{R}$.
- $X(fg) = gX(f) + fX(g)$.

{{< svg src="campos-vectoriales-esfera.typ" alt="Cuatro esferas con campos vectoriales de rotación: un campo general X y los campos X1, X2 y X3 asociados a los ejes, cada uno con su matriz." caption="Campos vectoriales de rotación sobre la esfera y sus matrices." >}}

Sean $X, Y \in \Gamma(T\mathcal{M})$ y $f \in \mathcal{C}^\infty(\mathcal{M})$.
Entonces $X + Y$ y $fX$ están en $\Gamma(T\mathcal{M})$; por lo tanto
$\Gamma(T\mathcal{M})$ es un $\mathcal{C}^\infty(\mathcal{M})$-módulo.

Nótese que el producto de dos campos vectoriales $X, Y$ no es un campo
vectorial:

$$\begin{aligned} XY(fg) &= X(Y(fg)) = X(fY(g) + gY(f)) \\ &= X(f)Y(g) + fXY(g) + X(g)Y(f) + gXY(f). \end{aligned}$$

Sin embargo, $XY - YX$ sí es un campo vectorial, denotado $[X, Y]$ y llamado el
**corchete de Lie**. De hecho, $\Gamma(T\mathcal{M})$ con el corchete de Lie
satisface:

- $[\cdot, \cdot]$ es bilineal.
- $[\cdot, \cdot]$ es antisimétrico: $[X, Y] = -[Y, X]$.
- La identidad de Jacobi:

$$[X, [Y, Z]] + [Y, [Z, X]] + [Z, [X, Y]] = 0.$$

### Flujo

Una **curva integral** de un campo vectorial $X \in \Gamma(T\mathcal{M})$ es un
mapa suave $\gamma : I \to \mathcal{M}$, con $I$ un intervalo abierto en
$\mathbb{R}$, tal que $\dot{\gamma}(t) = X_{\gamma(t)}$.

**Ejemplo.** Para un campo vectorial $X = \alpha \frac{\partial}{\partial x} +
\beta \frac{\partial}{\partial y}$ en $\mathbb{R}^2$, la curva integral es una
traslación: $\gamma_t(x, y) = (x + t\alpha,\ y + t\beta)$.

Supongamos que un campo vectorial puede escribirse en términos de coordenadas
locales $(x^1, \dots, x^n)$ sobre una vecindad abierta $u$ alrededor de $p \in
\mathcal{M}$:

$$X = \sum_{i=1}^n \alpha^i \frac{\partial}{\partial x^i}.$$

Entonces $\dot{\gamma}(t)$ se expresa como $\dot{\gamma}^i(t) =
\frac{dx^i}{dt} = \alpha^i(x^1(t), \dots, x^n(t))$. Estas son ecuaciones
diferenciales ordinarias y $\gamma(t)$ es una curva integral.

**Teorema (existencia de curvas integrales).** Sea $X \in \Gamma(T\mathcal{M})$
y $p \in \mathcal{M}$. Entonces existe un intervalo abierto $I \subseteq
\mathbb{R}$ con $0 \in I$ y una curva integral $\gamma : I \to \mathcal{M}$ de
$X$ con $\gamma(0) = p$. Además, si $\tilde{\gamma} : \tilde{I} \to \mathcal{M}$
es otra curva integral de $X$ con $\tilde{\gamma}(0) = p$, entonces
$\tilde{\gamma} = \gamma$ en $I \cap \tilde{I}$.

Si $\gamma(t)$ está definida para cualquier $t \in \mathbb{R}$ sobre
$\mathcal{M}$, entonces $X$ es llamado **completo**. Si $\mathcal{M}$ es una
variedad suave y compacta, cualquier campo vectorial es completo. En esta
situación, el mapa suave

$$\begin{aligned} \gamma :\ &\mathbb{R} \times \mathcal{M} \to \mathcal{M} \\ &(t, p) \mapsto \gamma_t(p) \end{aligned}$$

es llamado **flujo** (o grupo uniparamétrico de difeomorfismos) generado por el
campo $X$, y satisface

$$\gamma_{t+s}(p) = \gamma_t(\gamma_s(p)),\quad \frac{d\gamma_t(p)}{dt} = X_{\gamma_t(p)}.$$

## Formas diferenciales

### El fibrado cotangente

Dado un espacio vectorial $V$ sobre $\mathbb{R}$, podemos tomar su espacio dual:

$$V^* = \{\omega : V \to \mathbb{R} \mid \omega(\alpha_1 X_1 + \alpha_2 X_2) = \alpha_1 \omega(X_1) + \alpha_2 \omega(X_2)\text{ para } X_i \in V,\ \alpha_i \in \mathbb{R}\}.$$

El espacio dual $V^{\ast}$ también es un espacio vectorial: $\beta_1 \omega_1 +
\beta_2 \omega_2 \in V^{\ast}$ para $\omega_1, \omega_2 \in V^{\ast}$ y
$\beta_1, \beta_2 \in \mathbb{R}$. El dual $T_p^{\ast}\mathcal{M}$ del espacio
tangente $T_p\mathcal{M}$ es llamado el **espacio cotangente**.

Dada $f \in \mathcal{C}^\infty(\mathcal{M})$, podemos definir su **diferencial**
$\mathrm{d}f_p$ en $p$:

$$\begin{aligned} \mathrm{d}f_p :\ &T_p\mathcal{M} \to \mathbb{R} \\ &X_p \mapsto X_p(f). \end{aligned}$$

Para unas coordenadas locales $(u, \phi = (x^1, \dots, x^n))$ vimos que
$\left(\frac{\partial}{\partial x^1}\big|_p, \dots, \frac{\partial}{\partial
x^n}\big|_p\right)$ es una base de $T_p\mathcal{M}$. Por otra parte, podemos
tomar $(\mathrm{d}x^1|_p, \dots, \mathrm{d}x^n|_p)$ como base de
$T_p^{\ast}\mathcal{M}$, tal que

$$\mathrm{d}x^j\big|_p\left(\frac{\partial}{\partial x^i}\Big|_p\right) = \delta_i^j.$$

Por lo tanto, en esta base, $\mathrm{d}f_p = \sum_{i=1}^n \frac{\partial
f(p)}{\partial x^i}\, \mathrm{d}x^i\big|_p$. A los elementos del espacio dual,
mapas lineales de un espacio vectorial a $\mathbb{R}$, los llamamos
**covectores**. En particular, $\mathrm{d}x^\mu$ es la base dual de la base
coordenada $\partial_\mu$. En una base general $e_{(\nu)}$, la base dual
satisface $e^{(\mu)}(e_{(\nu)}) = \delta_\nu^\mu$, y todo covector se escribe
$\omega = \omega_\mu e^{(\mu)}$, de modo que $\omega(V) = \omega_\mu V^\mu$.

Al igual que el fibrado tangente, podemos considerar la colección de espacios
cotangentes:

$$T^*\mathcal{M} = \bigcup_{p \in \mathcal{M}} T_p^*\mathcal{M},$$

que posee estructura de variedad. Llamamos a $T^{\ast}\mathcal{M}$ el **fibrado
cotangente** de $\mathcal{M}$, con proyección $\pi^{\ast} : T^{\ast}\mathcal{M}
\to \mathcal{M}$. Sus secciones son las **1-formas**:
$\Gamma(T^{\ast}\mathcal{M}) = \Omega^1(\mathcal{M})$, el espacio donde viven
las 1-formas, del mismo modo que las secciones del fibrado tangente son los
campos vectoriales $\Gamma(T\mathcal{M}) = \mathfrak{X}(\mathcal{M})$. En
coordenadas locales una 1-forma se escribe $\omega_p = \sum_{i=1}^n \beta_i\,
\mathrm{d}x^i|_p$ y actúa sobre campos como $\omega : X \mapsto \omega(X) \in
\mathbb{R}$.

**Ejemplo.** Si $f$ es una función suave sobre $\mathcal{M}$, entonces
$\mathrm{d}f \in \Omega^1(\mathcal{M})$, que emparejamos con todo $X \in
\mathfrak{X}(\mathcal{M})$: $\mathrm{d}f(X) = X(f) \in \mathbb{R}$.

### Pushforward y pullback

Sea $f : \mathcal{M} \to \mathcal{N}$ un mapa suave entre las variedades
$\mathcal{M}$ y $\mathcal{N}$. $f$ induce un **pushforward** de vectores
tangentes:

$$f_* : T_p\mathcal{M} \to T_{f(p)}\mathcal{N},$$

definido por $f_*(X_p)(g) = X_p(g \circ f)$ para $g \in
\mathcal{C}^\infty(\mathcal{N})$. $f_*$ es denotado $\mathrm{d}f_p$ en la
literatura.

{{< svg src="push-forward.typ" alt="El pushforward de f lleva un vector tangente X_p en el plano tangente de M en p a un vector tangente en el plano tangente de N en f de p." caption="El pushforward lleva un vector tangente en $p$ a un vector tangente en $f(p)$." >}}

Por otra parte, $f$ induce un **pullback** del espacio cotangente:

$$f^* : T_{f(p)}^*\mathcal{N} \to T_p^*\mathcal{M},$$

definido por

$$\langle f^*(\omega_{f(p)}), X_p \rangle = \langle \omega_{f(p)}, f_*(X_p) \rangle$$

para $\omega_{f(p)} \in T_{f(p)}^{\ast}\mathcal{N}$, donde $\langle \cdot, \cdot
\rangle$ es el emparejamiento entre el espacio tangente y el espacio cotangente.

Si $f_* : T_p\mathcal{M} \to T_{f(p)}\mathcal{N}$ es sobreyectivo, es decir
$\operatorname{rank}(f_*) = \dim \mathcal{N}$, entonces $f$ es **regular** en el
punto $p \in \mathcal{M}$. De lo contrario, $p$ es un **punto crítico** de $f$ y
$f(p) \in \mathcal{N}$ es un **valor crítico** de $f$.

**Ejemplo.** Sea $f : \mathbb{S}^n \to \mathbb{R}$ el mapa definido por $f(x^0,
\dots, x^n) = x^n$, donde $\mathbb{S}^n = \{(x^0, \dots, x^n) \in
\mathbb{R}^{n+1} \mid \|x\| = 1\}$. Entonces el polo norte y el polo sur ($x^n =
\pm 1$) son puntos críticos de $f$, y un punto genérico es regular.

Una sumersión, definida arriba, es un mapa $f$ para el cual $f_*$ es regular en
todo $p \in \mathcal{M}$. Para $q \in f(\mathcal{M})$, $f^{-1}(q)$ es entonces
una subvariedad de codimensión $\dim(\mathcal{N})$ en $\mathcal{M}$.

**Ejemplo.** La proyección $f : \mathcal{M} \times \mathcal{N} \to \mathcal{M}$
es una sumersión.

### Cambio de coordenadas

Supongamos que $(U, \phi)$ y $(V, \psi)$ son dos cartas suaves sobre
$\mathcal{M}$, y $p \in U \cap V$. Denotamos las funciones coordenadas de $\phi$
por $(x^i)$ y las de $\psi$ por $(\tilde{x}^i)$.

Cualquier vector tangente en $p$ puede representarse con respecto a cualquiera
de las bases $\left(\frac{\partial}{\partial x^i}\big|_p\right)$ o
$\left(\frac{\partial}{\partial \tilde{x}^i}\big|_p\right)$. ¿Cómo se relacionan
estas representaciones?

Escribimos los mapas de transición $\psi \circ \phi^{-1}(x) = (\tilde{x}^1(x),
\dots, \tilde{x}^n(x))$. Mediante el pushforward de $\psi \circ \phi^{-1}$
tenemos

$$(\psi \circ \phi^{-1})_* \frac{\partial}{\partial x^i}\Big|_{\phi(p)} = \frac{\partial \tilde{x}^j}{\partial x^i}(\phi(p))\, \frac{\partial}{\partial \tilde{x}^j}\Big|_{\psi(p)}.$$

Entonces obtenemos

$$\begin{aligned} \frac{\partial}{\partial x^i}\Big|_p &= (\phi^{-1})_* \frac{\partial}{\partial x^i}\Big|_{\phi(p)} = (\psi^{-1})_* (\psi \circ \phi^{-1})_* \frac{\partial}{\partial x^i}\Big|_{\phi(p)} = (\psi^{-1})_* \frac{\partial \tilde{x}^j}{\partial x^i}(\phi(p))\, \frac{\partial}{\partial \tilde{x}^j}\Big|_{\psi(p)} \\ &= \frac{\partial \tilde{x}^j}{\partial x^i}(\phi(p))\, (\psi^{-1})_* \frac{\partial}{\partial \tilde{x}^j}\Big|_{\psi(p)} = \frac{\partial \tilde{x}^j}{\partial x^i}(\phi(p))\, \frac{\partial}{\partial \tilde{x}^j}\Big|_p, \end{aligned}$$

donde $\phi(p)$ es la representación en coordenadas $x^i$ del punto $p$.
Aplicando lo anterior a las componentes de un vector $X = X^i
\frac{\partial}{\partial x^i}\big|_p = \tilde{X}^j \frac{\partial}{\partial
\tilde{x}^j}\big|_p$, encontramos que las componentes transforman (mediante la
regla de la cadena) como

$$\tilde{X}^j = \frac{\partial \tilde{x}^j}{\partial x^i}(\phi(p))\, X^i.$$

Una variedad suave $\mathcal{M}$ es **orientable** si y solo si existe un atlas
$\{(u_\alpha, \phi_\alpha)\}$ de $\mathcal{M}$ tal que el determinante del
Jacobiano es positivo en cualquier intersección $U_\alpha \cap U_\beta$.

### Formas diferenciales

Es natural considerar un álgebra generada por la base de $T_p^{\ast}\mathcal{M}$
sobre $\mathbb{R}$ que satisface

$$\mathrm{d}x^i \wedge \mathrm{d}x^j = -\mathrm{d}x^j \wedge \mathrm{d}x^i,$$

donde $\wedge$ es el **producto cuña**. Esta álgebra es llamada el **álgebra
exterior**. Para una variedad $n$-dimensional tenemos la descomposición en suma
directa

$$\bigwedge\nolimits^* T_p^*\mathcal{M} = \bigoplus_{k=0}^n \bigwedge\nolimits^k T_p^*\mathcal{M}.$$

Un elemento $\omega \in \bigwedge^k T_p^{\ast}\mathcal{M}$ define un mapa
$k$-lineal alternante $T_p\mathcal{M} \times \cdots \times T_p\mathcal{M} \to
\mathbb{R}$ con

$$\omega(X_{\sigma(1)}, \dots, X_{\sigma(k)}) = \operatorname{sign}(\sigma)\, \omega(X_1, \dots, X_k),$$

para $\sigma \in \mathcal{S}_k$. Para un elemento $\omega = \omega_1 \wedge
\omega_2 \wedge \cdots \wedge \omega_k$ definimos:

$$(\omega_1 \wedge \cdots \wedge \omega_k)(X_1, \dots, X_k) = \frac{1}{k!}\det(\omega_a(X_b)).$$

En general, si $\omega$ es una $k$-forma y $\eta$ es una $l$-forma,

$$(\omega \wedge \eta)(X_1, \dots, X_{k+l}) = \frac{1}{(k+l)!}\sum_{\sigma \in \mathcal{S}_{k+l}} \operatorname{sign}(\sigma)\, \omega(X_{\sigma(1)}, \dots, X_{\sigma(k)})\, \eta(X_{\sigma(k+1)}, \dots, X_{\sigma(k+l)}).$$

Podemos considerar la familia de espacios vectoriales sobre la variedad
$\mathcal{M}$ dada por $\bigwedge^k T^{\ast}\mathcal{M} = \bigcup_p \bigwedge^k
T_p^{\ast}\mathcal{M}$, que también es una variedad. Dadas dos coordenadas
locales $(u; x^1, \dots, x^n)$ y $(v; y^1, \dots, y^n)$, la transformación es

$$\mathrm{d}x^{i_1} \wedge \cdots \wedge \mathrm{d}x^{i_k} = \sum_{j_1 < \cdots < j_k} \frac{\partial(x^{i_1}, \dots, x^{i_k})}{\partial(y^{j_1}, \dots, y^{j_k})}\, \mathrm{d}y^{j_1} \wedge \cdots \wedge \mathrm{d}y^{j_k},$$

donde $\frac{\partial(\cdots)}{\partial(\cdots)}$ denota el Jacobiano.
Escribimos el conjunto de todas las secciones como $\Omega^k(\mathcal{M}) =
\Gamma(\bigwedge^k T^{\ast}\mathcal{M})$.

En particular, $\Omega^0(\mathcal{M}) = \mathcal{C}^\infty(\mathcal{M})$. Un
elemento de $\Omega^k(\mathcal{M})$ es una **$k$-forma diferencial**, que puede
expresarse como

$$\omega = \sum_{i_1 < \cdots < i_k} f_{i_1 \cdots i_k}(x^1, \dots, x^n)\, \mathrm{d}x^{i_1} \wedge \cdots \wedge \mathrm{d}x^{i_k}.$$

En la intersección de dos cartas locales, las funciones $f$ de las dos
expresiones están relacionadas por el Jacobiano. Juntando todos los $p$, un
elemento $\omega \in \Omega^k(\mathcal{M})$ define un mapa alternante $k$-lineal

$$\omega : \mathfrak{X}(\mathcal{M}) \times \cdots \times \mathfrak{X}(\mathcal{M}) \to \mathcal{C}^\infty(\mathcal{M}).$$

Existe un mapa lineal único llamado **derivada exterior** $\mathrm{d} :
\Omega^k(\mathcal{M}) \to \Omega^{k+1}(\mathcal{M})$ tal que:

- Sobre $\Omega^0(\mathcal{M})$ ya está definida: $\mathrm{d}f(X) = X(f)$ para
  todo $X \in \mathfrak{X}(\mathcal{M})$.
- $\mathrm{d} \circ \mathrm{d} = 0 : \Omega^k(\mathcal{M}) \to
  \Omega^{k+2}(\mathcal{M})$.
- Satisface la regla de Leibniz $\mathrm{d}(\omega \wedge \eta) =
  \mathrm{d}\omega \wedge \eta + (-1)^k\, \omega \wedge \mathrm{d}\eta$.

Para $\omega \in \Omega^k(\mathcal{M})$, la derivada exterior puede definirse
como

$$\begin{aligned} (\mathrm{d}\omega)(X_1, \dots, X_{k+1}) = \frac{1}{k+1}\Big\{& \sum_{i=1}^{k+1}(-1)^{i+1}X_i\bigl(\omega(X_1, \dots, \hat{X}_i, \dots, X_{k+1})\bigr) \\ &+ \sum_{i<j}(-1)^{i+j}\omega([X_i, X_j], X_1, \dots, \hat{X}_i, \dots, \hat{X}_j, \dots, X_{k+1})\Big\}, \end{aligned}$$

donde $\hat{X}_i$ significa que el argumento se omite. En coordenadas locales
$x^1, \dots, x^n$:

$$\mathrm{d}\left(\sum_{i_1 < \cdots < i_k} \omega_{i_1 \cdots i_k}\, \mathrm{d}x^{i_1} \wedge \cdots \wedge \mathrm{d}x^{i_k}\right) = \sum \mathrm{d}\omega_{i_1 \cdots i_k} \wedge \mathrm{d}x^{i_1} \wedge \cdots \wedge \mathrm{d}x^{i_k}.$$

Sea $f : \mathcal{M} \to \mathcal{N}$ un mapa entre variedades suaves. Esto
induce un homomorfismo de álgebras

$$f^* : \Omega^\bullet(\mathcal{N}) \to \Omega^\bullet(\mathcal{M}),$$

el pullback de formas diferenciales asociado a $f$, definido por

$$(f^*\omega)(X_1, \dots, X_k) = \omega(f_*X_1, \dots, f_*X_k),$$

para $\omega \in \Omega^k(\mathcal{N})$ y $X_i \in \mathfrak{X}(\mathcal{M})$.
El pullback $f^{\ast}$ tiene las siguientes propiedades:

- $f^{\ast} : \Omega^k(\mathcal{N}) \to \Omega^k(\mathcal{M})$ es un mapa
  lineal.
- $f^{\ast}(\omega \wedge \eta) = f^{\ast}\omega \wedge f^{\ast}\eta$.
- Si $g : \mathcal{N} \to \mathcal{L}$ es un mapa entre variedades, $(g \circ
  f)^{\ast} = f^{\ast} \circ g^{\ast}$.
- Conmuta con la derivada exterior: $\mathrm{d}f^{\ast} = f^{\ast}\mathrm{d}$.

**Definición (tensor).** Un **tensor** de rango $(m, n)$ es un mapa multilineal

$$T : \underbrace{T_p^*\mathcal{M} \times \cdots \times T_p^*\mathcal{M}}_{m\ \text{veces}} \times \underbrace{T_p\mathcal{M} \times \cdots \times T_p\mathcal{M}}_{n\ \text{veces}} \to \mathbb{R}.$$

Es decir, dados $m$ covectores y $n$ vectores, un tensor de tipo $(m, n)$
produce un número real: $T(\omega_1, \dots, \omega_m, V_1, \dots, V_n)$.
Actuando sobre una base de covectores y vectores devuelve las componentes del
tensor:

$$T^{\mu_1 \cdots \mu_m}_{\nu_1 \cdots \nu_n} = T(e^{(\mu_1)}, \dots, e^{(\mu_m)}, e_{(\nu_1)}, \dots, e_{(\nu_n)}).$$

Bajo una transformación de coordenadas $x^\mu \to x^{\mu'}$, las componentes del
tensor transforman como

$$T^{\mu'_1 \cdots \mu'_m}_{\nu'_1 \cdots \nu'_n} = \frac{\partial x^{\mu'_1}}{\partial x^{\mu_1}} \cdots \frac{\partial x^{\mu'_m}}{\partial x^{\mu_m}} \frac{\partial x^{\nu_1}}{\partial x^{\nu'_1}} \cdots \frac{\partial x^{\nu_n}}{\partial x^{\nu'_n}}\, T^{\mu_1 \cdots \mu_m}_{\nu_1 \cdots \nu_n}.$$

### El tensor métrico

Para definir una distancia sobre una variedad plana o curva necesitamos
generalizar la noción de producto interno entre dos vectores.

**Definición (producto interno).** Un producto interno mapea un par de vectores
a un número. En un punto $p$ escribimos el mapa $g : T_p\mathcal{M} \times
T_p\mathcal{M} \to \mathbb{R}$, requiriendo:

- $g$ es simétrico: $g(V, U) = g(U, V)$ para todo $U, V \in T_p\mathcal{M}$.
- $g$ no es degenerado: si $g(U, V)|_p = 0$ para todo $U_p \in T_p\mathcal{M}$,
  entonces $V_p = 0$.

En la base coordenada tenemos $g = g_{\mu\nu}\, \mathrm{d}x^\mu \otimes
\mathrm{d}x^\nu$, con:

- Simetría: $g_{\mu\nu} = g_{\nu\mu}$.
- No degeneración: $\det(g_{\mu\nu}) \neq 0$.

Esto permite definir la métrica inversa $g^{\mu\nu}$ mediante $g^{\mu\nu}
g_{\nu\sigma} = \delta_\sigma^\mu$.

**Proposición (la métrica como mapa dual).** Una métrica provee un mapa entre
vectores y covectores:

$$V^\mu \mapsto V_\mu = g_{\mu\nu} V^\nu,\quad \omega_\mu \mapsto \omega^\mu = g^{\mu\nu} \omega_\nu.$$

**Definición (distancia sobre una variedad).** La longitud de una curva viene
dada por

$$d(p, q) = \int_0^1 \mathrm{d}\lambda\, \sqrt{|g(V, V)|},$$

donde $V$ es el vector tangente a la curva, con

$$\begin{aligned} g(V, V) > 0 &\to \text{tipo espacio}, \\ g(V, V) = 0 &\to \text{tipo luz (nulo)}, \\ g(V, V) < 0 &\to \text{tipo tiempo}. \end{aligned}$$

Las partículas masivas viajan en trayectorias tipo tiempo; en este caso el
tiempo propio satisface $\mathrm{d}\tau^2 = -g_{\mu\nu}\, \mathrm{d}x^\mu
\mathrm{d}x^\nu > 0$. Integrando a lo largo de una curva:

$$\tau = \int_0^1 \mathrm{d}\lambda\, \sqrt{-g_{\mu\nu} \frac{dx^\mu}{d\lambda} \frac{dx^\nu}{d\lambda}}.$$

Introduzcamos algunas operaciones con formas diferenciales. Para $X \in
\mathfrak{X}(\mathcal{M})$, un mapa lineal $\iota_X : \Omega^k(\mathcal{M}) \to
\Omega^{k-1}(\mathcal{M})$ es definido por

$$(\iota_X \omega)(X_1, \dots, X_{k-1}) = k\, \omega(X, X_1, \dots, X_{k-1})$$

para $\omega \in \Omega^k(\mathcal{M})$ y $X_i \in \mathfrak{X}(\mathcal{M})$.
Si $k = 0$ definimos $\iota_X = 0$. Llamamos a $\iota_X \omega$ el **producto
interior** de $\omega$ por $X$; es claramente lineal respecto a funciones.

### Derivada de Lie

**Definición (derivada de Lie de un campo vectorial).** Para $X, Y \in
\mathfrak{X}(\mathcal{M})$ y $p \in \mathcal{M}$, sea $\phi : (-\varepsilon,
\varepsilon) \times U \to \mathcal{M}$ un flujo local de $X$ en una vecindad $U$
de $p$. Definimos la derivada de Lie $\mathcal{L}_X Y$ de $Y$ respecto a $X$ en
$p$ como el vector

$$\begin{aligned} (\mathcal{L}_X Y)_p &= \lim_{t \to 0} \frac{\phi_{-t*}(Y_{\phi_t(p)}) - Y_p}{t} = \lim_{t \to 0} \frac{(\phi_{-t*}Y)_p - Y_p}{t} \\ &= \frac{d}{dt}\Big|_{t=0}(\phi_{-t*}Y)_p. \end{aligned}$$

El límite se toma en el espacio vectorial de dimensión finita $T_p\mathcal{M}$.
Para que la derivada exista basta que $\{\phi_{-t*}Y\}$ sea una familia de
campos vectoriales suaves sobre $\mathcal{M}$; la derivada de Lie es un campo
vectorial.

**Teorema (corchete de Lie).** Si $X$ e $Y$ son campos vectoriales
$\mathcal{C}^\infty$ sobre una variedad $\mathcal{M}$, entonces la derivada de
Lie $\mathcal{L}_X Y$ coincide con el corchete $[X, Y]$.

**Definición (derivada de Lie de una forma diferencial).** Para $X$ un campo
vectorial suave y $\omega$ una $k$-forma suave sobre $\mathcal{M}$, la derivada
de Lie $\mathcal{L}_X \omega$ en $p \in \mathcal{M}$ es

$$(\mathcal{L}_X \omega)_p = \lim_{t \to 0} \frac{\phi_t^*(\omega_{\phi_t(p)}) - \omega_p}{t} = \lim_{t \to 0} \frac{(\phi_t^*\omega)_p - \omega_p}{t} = \frac{d}{dt}\Big|_{t=0}(\phi_t^*\omega)_p.$$

**Proposición.** Si $f$ es una función $\mathcal{C}^\infty$ y $X$ un campo
vectorial $\mathcal{C}^\infty$ sobre $\mathcal{M}$, entonces $\mathcal{L}_X f =
Xf$.

_Demostración._ Fijemos un punto $p$ en $\mathcal{M}$ y sea $\phi : U \to
\mathcal{M}$ un flujo local de $X$:

$$\begin{aligned} (\mathcal{L}_X f)_p &= \frac{d}{dt}\Big|_{t=0}(\phi_t^*f)_p &&\text{(definición de } \mathcal{L}_X f\text{)} \\ &= \frac{d}{dt}\Big|_{t=0}(f \circ \phi_t)(p) &&\text{(definición de } \phi_t^*f\text{)} \\ &= X_p f, \end{aligned}$$

ya que $\phi_t(p)$ es una curva por $p$ con velocidad inicial $X_p$.

**Teorema (propiedades de la derivada de Lie).** Sea $X$ un campo vectorial
$\mathcal{C}^\infty$ sobre $\mathcal{M}$:

- $\mathcal{L}_X : \Omega^{\ast}(\mathcal{M}) \to \Omega^{\ast}(\mathcal{M})$ es
  una derivación: es un mapa $\mathbb{R}$-lineal y para $\omega \in
  \Omega^k(\mathcal{M})$ y $\eta \in
  \Omega^l(\mathcal{M})$: $$\mathcal{L}_X(\omega \wedge \eta) = (\mathcal{L}_X\omega) \wedge \eta + \omega \wedge (\mathcal{L}_X\eta).$$
- $\mathcal{L}_X$ conmuta con la derivada exterior.
- Satisface la fórmula de homotopía de
  Cartan: $$\mathcal{L}_X \omega = \mathrm{d}(\iota_X \omega) + \iota_X(\mathrm{d}\omega).$$
- Satisface la regla del producto: para $\omega \in \Omega^k(\mathcal{M})$ y
  $Y_1, \dots, Y_k \in
  \mathfrak{X}(\mathcal{M})$, $$\mathcal{L}_X(\omega(Y_1, \dots, Y_k)) = (\mathcal{L}_X\omega)(Y_1, \dots, Y_k) + \sum_{i=1}^k \omega(Y_1, \dots, \mathcal{L}_X Y_i, \dots, Y_k).$$

**Teorema (fórmula global para la derivada de Lie).** Para una $k$-forma suave
$\omega$ y campos vectoriales suaves $X, Y_1, \dots, Y_k$ sobre $\mathcal{M}$:

$$(\mathcal{L}_X \omega)(Y_1, \dots, Y_k) = X(\omega(Y_1, \dots, Y_k)) - \sum_{i=1}^k \omega(Y_1, \dots, [X, Y_i], \dots, Y_k).$$

### Integrales de formas diferenciales

Sea $\mathcal{M}$ una variedad suave orientable $n$-dimensional y $\omega \in
\Omega^n(\mathcal{M})$. Podemos definir la integral de $\omega$ sobre
$\mathcal{M}$; para esto necesitamos una partición de la unidad.

**Definición (recubrimiento localmente finito).** Un recubrimiento
$\{U_\alpha\}_{\alpha \in A}$ de $\mathcal{M}$ es **localmente finito** si para
todo punto $p \in \mathcal{M}$ existe una vecindad $u_p$ que intersecta solo un
número finito de elementos del recubrimiento, es decir, $u_p \cap u_\alpha \neq
\varnothing$ solo para un número finito de $\alpha \in A$. Otro recubrimiento
$\{V_\beta\}_{\beta \in B}$ es un **refinamiento** de $\{U_\alpha\}_{\alpha \in
A}$ cuando para todo $\beta \in B$ existe $\alpha \in A$ tal que $V_\beta
\subseteq U_\alpha$.

**Teorema.** Sea $\{U_\alpha\}_{\alpha \in A}$ un recubrimiento abierto de
$\mathcal{M}$. Existe un refinamiento $\{V_\alpha\}$ de $\{U_\alpha\}_{\alpha
\in A}$ que es localmente finito.

**Definición (partición de la unidad).** Sea $\{U_\alpha\}$ un recubrimiento
abierto localmente finito de $\mathcal{M}$. Una **partición de la unidad**
asociada a $\{U_\alpha\}$ es una colección $\chi_\alpha \in
\mathcal{C}^\infty(\mathcal{M}, \mathbb{R})$ tal que:

- $0 \leq \chi_\alpha \leq 1$.
- $\operatorname{supp}(\chi_\alpha) \subseteq u_\alpha$.
- $\sum_\alpha \chi_\alpha = 1$.

Usando coordenadas locales $(x^1, \dots, x^n)$ sobre una carta $u_\alpha$,
podemos escribir

$$\chi_\alpha \omega = f_\alpha(x)\, \mathrm{d}x^1 \wedge \cdots \wedge \mathrm{d}x^n,$$

y definir su integral

$$\int_{\mathcal{M}} \chi_\alpha \omega = \int \cdots \int f_\alpha(x)\, \mathrm{d}x^1 \cdots \mathrm{d}x^n.$$

Entonces definimos

$$\int_{\mathcal{M}} \omega = \sum_\alpha \int_{\mathcal{M}} \chi_\alpha \omega,$$

que puede mostrarse independiente de la elección del recubrimiento abierto
localmente finito y de la partición de la unidad.

**Teorema (de Stokes).** Sea $\mathcal{M}$ una variedad orientada con borde de
dimensión $n$. Si $\omega \in \Omega^{n-1}(\mathcal{M})$ tiene soporte compacto,
entonces

$$\int_{\mathcal{M}} \mathrm{d}\omega = \int_{\partial\mathcal{M}} \omega.$$

_Demostración._

- $\mathcal{M} = \mathbb{H}^n$. Supongamos que $\operatorname{supp}(\omega)
  \subset A = [-R, R] \times \cdots \times [-R, R] \times [0, R]$ y que
  $\omega = \sum_{i=1}^n f_i\, \mathrm{d}\hat{x}^i$, donde $\mathrm{d}\hat{x}^i$
  omite $\mathrm{d}x^i$. Es fácil ver que $\mathrm{d}\omega = \sum_{i=1}^n
  (-1)^{i-1} \frac{\partial f_i}{\partial x^i}\, \mathrm{d}x$. Para $1 \leq i
  \leq
  n-1$: $$\int_{\mathbb{H}^n} \frac{\partial f_i}{\partial x^i}\, \mathrm{d}x = \int_0^R \int_{-R}^R \cdots \left(\int_{-R}^R \frac{\partial f_i}{\partial x^i}\, \mathrm{d}x^i\right) \mathrm{d}\hat{x}^i = 0,$$
  ya que $f_i$ se anula en $\pm R$, mientras que

$$\begin{aligned} \int_{\mathbb{H}^n} \mathrm{d}\omega &= (-1)^{n-1} \int_{-R}^R \cdots \int_{-R}^R \left(\int_0^R \frac{\partial f_n}{\partial x^n}\, \mathrm{d}x^n\right) \mathrm{d}x^1 \cdots \mathrm{d}x^{n-1} \\ &= (-1)^n \int_{-R}^R \cdots \int_{-R}^R f_n(x^1, \dots, x^{n-1}, 0)\, \mathrm{d}x^1 \cdots \mathrm{d}x^{n-1}. \end{aligned}$$

Por otra parte,

$$\begin{aligned} \int_{\partial\mathbb{H}^n} \omega &= \int_{A \cap \partial\mathbb{H}^n} f_n(x^1, \dots, x^{n-1}, 0)\, \mathrm{d}x^1 \wedge \cdots \wedge \mathrm{d}x^{n-1} \\ &= (-1)^n \int_{-R}^R \cdots \int_{-R}^R f_n(x^1, \dots, x^{n-1}, 0)\, \mathrm{d}x^1 \cdots \mathrm{d}x^{n-1} \\ &= \int_{\mathcal{M}} \mathrm{d}\omega. \end{aligned}$$

- $\mathcal{M} = \mathbb{R}^n$. Con un argumento similar, ambos lados son cero.
- Supongamos que $\mathcal{M}$ es una variedad arbitraria con borde y
  $\operatorname{supp}(\omega)$ está contenido en una sola carta $(U, \phi)$,
  con $\phi$ de orientación positiva.
  Entonces $$\int_{\mathcal{M}} \mathrm{d}\omega = \int_{\mathbb{H}^n} (\phi^{-1})^*\, \mathrm{d}\omega = \int_{\mathbb{H}^n} \mathrm{d}\bigl((\phi^{-1})^*\omega\bigr) = \int_{\partial\mathbb{H}^n} (\phi^{-1})^*\omega = \int_{\partial\mathcal{M}} \omega.$$
- En el caso general, suponemos que $\operatorname{supp}(\omega)$ está cubierto
  por un número finito de cartas positivas $\{U_i\}$. Escogemos una partición de
  la unidad suave $\{\psi_i\}$ subordinada a $\{U_i\}$:

$$\begin{aligned} \int_{\partial\mathcal{M}} \omega &= \sum_i \int_{\partial\mathcal{M}} \psi_i \omega = \sum_i \int_{\mathcal{M}} \mathrm{d}(\psi_i \omega) = \sum_i \int_{\mathcal{M}} \mathrm{d}\psi_i \wedge \omega + \psi_i\, \mathrm{d}\omega \\ &= \int_{\mathcal{M}} \mathrm{d}\Big(\sum_i \psi_i\Big) \wedge \omega +\int_{\mathcal{M}} \Big(\sum_i \psi_i\Big) \mathrm{d}\omega = \int_{\mathcal{M}} \mathrm{d}\omega, \end{aligned}$$

ya que $\sum_i \psi_i = 1$.

**Teorema (de Green).** La integral de superficie sobre una región plana $D$
limitada por una curva cerrada $\partial D$ es igual a la integral de línea
alrededor de $\partial D$:

$$\iint_D \left(\frac{\partial Q}{\partial x} - \frac{\partial P}{\partial y}\right) \mathrm{d}x\, \mathrm{d}y = \oint_{\partial D} P\, \mathrm{d}x + Q\, \mathrm{d}y.$$

{{< svg src="teorema-green.typ" alt="Región plana D con su frontera orientada en sentido antihorario: ilustración del teorema de Green." caption="Región plana $D$ y su frontera $\partial D$ orientada." >}}

**Teorema (de Kelvin-Stokes).** El flujo del rotacional a través de una
superficie $\mathcal{M}$ es igual a la integral del campo vectorial sobre la
curva cerrada $\partial\mathcal{M}$:

$$\begin{aligned} \iint_{\mathcal{M}} \left(\frac{\partial B}{\partial x} - \frac{\partial A}{\partial y}\right) \mathrm{d}x\, \mathrm{d}y &+ \iint_{\mathcal{M}} \left(\frac{\partial C}{\partial y} - \frac{\partial B}{\partial z}\right) \mathrm{d}y\, \mathrm{d}z \\ &+ \iint_{\mathcal{M}} \left(\frac{\partial A}{\partial z} - \frac{\partial C}{\partial x}\right) \mathrm{d}z\, \mathrm{d}x = \int_{\partial\mathcal{M}} A\, \mathrm{d}x + B\, \mathrm{d}y + C\, \mathrm{d}z. \end{aligned}$$

{{< svg src="teorema-stokes.typ" alt="Superficie orientada con su normal y su curva frontera cerrada orientada: ilustración de la fórmula de Stokes." caption="Superficie $\mathcal{M}$ y su frontera orientada $\partial\mathcal{M}$." >}}

**Teorema (de la divergencia).** La integral del flujo local en el interior de
una variedad es igual al flujo total hacia afuera a través de la superficie $S$:

$$\iiint_{\mathcal{M}} \left(\frac{\partial P}{\partial x} + \frac{\partial Q}{\partial y} + \frac{\partial R}{\partial z}\right) \mathrm{d}x\, \mathrm{d}y\, \mathrm{d}z = \iint_S P\, \mathrm{d}y\, \mathrm{d}z + Q\, \mathrm{d}z\, \mathrm{d}x + R\, \mathrm{d}x\, \mathrm{d}y.$$

{{< svg src="teorema-divergencia.typ" alt="Región M con superficie frontera S y flechas de flujo saliendo a través de ella: ilustración del teorema de la divergencia." caption="Región $\mathcal{M}$ con su superficie frontera $S$ y el flujo saliente." >}}

**Teorema.** Si $\mathcal{M}$ es una variedad compacta y orientada sin borde,
entonces para cualquier $\omega \in \Omega^{n-1}(\mathcal{M})$:

$$\int_{\mathcal{M}} \mathrm{d}\omega = 0.$$

**Teorema.** Si $\mathcal{M}$ es una variedad compacta y orientada con borde,
entonces para cualquier $\omega \in \Omega^{n-1}(\mathcal{M})$ con
$\mathrm{d}\omega = 0$:

$$\int_{\partial\mathcal{M}} \omega = 0.$$

## Problemas

1. **Variedades.** En este problema consideraremos varias variedades usando las
   definiciones de este capítulo.

   1. Considere $\mathbb{R}^n$ como espacio topológico y construya
      explícitamente un atlas que muestre que es una variedad. _Sugerencia:_ una
      sola carta es suficiente.
   2. Sean $\mathcal{M}, \mathcal{N}$ dos variedades suaves con atlas
      $\{U_\alpha, \varphi_\alpha\}$ y $\{V_\beta, \psi_\beta\}$
      respectivamente. Muestre que el mapa $f : \mathcal{M} \to \mathcal{N}$ es
      suave si para cada $\alpha$ y $\beta$ el mapa $\psi_\beta \circ f \circ
      \varphi_\alpha^{-1}$ es suave en su dominio de definición.
   3. Muestre que ser difeomorfas define una relación de equivalencia entre
      variedades suaves.

2. **Cálculos en variedades.**

   1. Considere $\mathbb{R}^3$ como una variedad con métrica euclidiana plana y
      coordenadas $x, y, z$. Las coordenadas esféricas $r, \theta, \varphi$ se
      relacionan con $x, y, z$
      mediante $$x = r\sin\theta\cos\varphi,\quad y = r\sin\theta\sin\varphi,\quad z = r\cos\theta.$$
      Muestre que la métrica euclidiana en coordenadas esféricas
      es $$\mathrm{d}s^2 = \mathrm{d}r^2 + r^2\mathrm{d}\theta^2 + r^2\sin^2\theta\, \mathrm{d}\varphi^2.$$
   2. Una partícula se mueve a lo largo de la curva parametrizada $x(\lambda) =
      \cos\lambda$, $y(\lambda) = \sin\lambda$, $z(\lambda) = \lambda$.
      - Exprese la trayectoria de la curva en coordenadas esféricas $r, \theta,
        \varphi$.
      - Calcule las componentes del vector tangente a la curva tanto en
        coordenadas cartesianas como en esféricas.

3. **Corchete de Lie.** Considere dos campos $X$ e $Y$ y el conmutador $[X, Y]$,
   que actúa sobre funciones $f$ como $[X, Y]f \equiv X(Y(f)) - Y(X(f))$.

   1. Muestre que el producto de los dos campos vectoriales $XY$ no es un campo
      vectorial porque no satisface la regla de Leibniz, y que el conmutador
      $[X, Y]$ sí es un campo vectorial.
   2. Muestre que las componentes del corchete de Lie en una base de coordenadas
      son $$[X, Y]^\mu = X^\lambda \partial_\lambda Y^\mu - Y^\lambda \partial_\lambda X^\mu,$$
      y que $[Y, X]^\mu = -[X, Y]^\mu$.
   3. Muestre explícitamente que $[X, Y]^\mu$ transforma como un vector bajo
      transformaciones de coordenadas.
   4. Confirme que el corchete de Lie obedece la identidad de
      Jacobi: $$[X, [Y, Z]] + [Y, [Z, X]] + [Z, [X, Y]] = 0.$$

4. **Métrica.** Considere una variedad bidimensional $\mathcal{M}$ con
   coordenadas polares $(r, \theta)$. El tensor métrico
   es $$g = g_{ij}\, \mathrm{d}x^i \otimes \mathrm{d}x^j = \mathrm{d}r \otimes \mathrm{d}r + r^2\, \mathrm{d}\theta \otimes \mathrm{d}\theta.$$
   Verifique las propiedades del tensor métrico $g$:

   - $g$ es un campo tensorial suave de tipo $(0, 2)$ sobre $\mathcal{M}$.
   - $g$ es simétrico: para cada punto $p$ y cada par de vectores tangentes $u,
     v \in T_p\mathcal{M}$, $g_p(u, v) = g_p(v, u)$.
   - $g$ es no degenerado: para cada punto $p$ y cada vector tangente $u \in
     T_p\mathcal{M}$, si $g_p(u, v) = 0$ para todo $v \in T_p\mathcal{M}$,
     entonces $u = 0$. _Sugerencia:_ considere los vectores $v = \partial_r$ y
     $v = \partial_\theta$.

5. **Pullback y métrica inducida.** Considere una variedad $\mathcal{M}$ con
   métrica $g$ y una segunda variedad $\mathcal{N}$. Si tenemos un mapa
   diferenciable $\varphi : \mathcal{N} \to \mathcal{M}$, podemos usarlo para
   trasladar la métrica $g$ hacia $\mathcal{N}$, obteniendo la **métrica
   inducida** $\varphi^{\ast}g$. Con $g$ en coordenadas locales $\{y^\mu\}$
   sobre $\mathcal{N}$, la métrica inducida se
   lee: $$\varphi^*g = \left[g_{\alpha\beta} \frac{\partial\varphi^\alpha}{\partial y^\mu} \frac{\partial\varphi^\beta}{\partial y^\nu}\right] \mathrm{d}y^\mu \otimes \mathrm{d}y^\nu.$$

   1. Para una 2-esfera $S^2$ encajada en
      $\mathbb{R}^3$: $$S^2 = \{R(\cos\varphi\sin\theta, \sin\varphi\sin\theta, \cos\theta) \mid \varphi \in [0, 2\pi),\ \theta \in [0, \pi],\ R > 0\},$$
      utilice el mapa de inclusión $(\theta, \varphi) \mapsto
      R(\cos\varphi\sin\theta, \sin\varphi\sin\theta, \cos\theta)$ para calcular
      la métrica inducida sobre $S^2$.
   2. En cosmología es importante el espacio de De Sitter, reconocible por su
      encaje como un corte del espacio de Minkowski 5-dimensional
      $\mathbb{R}^{1,4}$ con coordenadas $u, w, x, y, z$ ($u$ temporal) dado por
      el
      hiperboloide $$-u^2 + w^2 + x^2 + y^2 + z^2 = \alpha^2,\quad \alpha > 0.$$
      Sobre el espacio de De Sitter introducimos las coordenadas $t, \chi,
      \theta, \varphi$ inducidas en $\mathbb{R}^{1,4}$
      por: $$\begin{aligned} u &= \alpha\sinh(t/\alpha), & w &= \alpha\cosh(t/\alpha)\cos\chi, \\ x &= \alpha\cosh(t/\alpha)\sin\chi\cos\theta, & y &= \alpha\cosh(t/\alpha)\sin\chi\sin\theta\cos\varphi, \\ z &= \alpha\cosh(t/\alpha)\sin\chi\sin\theta\sin\varphi. && \end{aligned}$$
      Calcule la métrica inducida sobre el espacio de De Sitter.

6. **Derivada de Lie.**

   1. Utilice la regla de Leibniz para derivar la fórmula de la derivada de Lie
      de una 1-forma $\omega$, válida en cualquier base de
      coordenadas: $$(\mathcal{L}_X \omega)_\mu = X^\nu \partial_\nu \omega_\mu + \omega_\nu \partial_\mu X^\nu.$$
      _Sugerencia:_ considere $(\mathcal{L}_X \omega)(Y)$ para un campo
      vectorial $Y$.
   2. Muestre que la derivada de Lie de un tensor $(0,2)$, $g$,
      es: $$(\mathcal{L}_X g)_{\mu\nu} = X^\rho \partial_\rho g_{\mu\nu} + g_{\mu\rho} \partial_\nu X^\rho + g_{\rho\nu} \partial_\mu X^\rho.$$

7. **Formas.** Sea $\omega$ una $p$-forma y $\eta$ una $q$-forma. Demuestre que
   la derivada exterior satisface:

   - $\mathrm{d}(\mathrm{d}\omega) = 0$
   - $\mathrm{d}(\omega \wedge \eta) = (\mathrm{d}\omega) \wedge \eta + (-1)^p\,
     \omega \wedge \mathrm{d}\eta$
   - $\mathrm{d}(\varphi^{\ast}\omega) = \varphi^{\ast}(\mathrm{d}\omega)$,
     donde $\varphi : \mathcal{M} \to \mathcal{N}$ para variedades $\mathcal{M}$
     y $\mathcal{N}$

8. **Transformaciones de coordenadas infinitesimales.** Un campo vectorial puede
   verse como una transformación de coordenadas infinitesimal. Considere la
   familia de transformaciones $x^\mu \to y^\mu = y^\mu(x, \sigma)$, donde
   $\sigma$ es un parámetro continuo que controla cuán infinitesimal es la
   transformación. Tomamos $y^\mu(x, \sigma = 0) = x^\mu$ y
   definimos $$v^\mu \equiv \frac{\partial y^\mu}{\partial \sigma}.$$ En el
   límite de $\sigma$ pequeño: $$y^\mu = x^\mu + \sigma v^\mu + \cdots,$$ y
   decimos que el vector $v^\mu$ genera esta transformación infinitesimal de
   coordenadas.

   1. Demuestre que $v^\mu$ se transforma como un vector.
   2. Considere el espacio plano tridimensional en coordenadas cartesianas
      $x^i$, $i = 1,2,3$. Muestre que los vectores $R = \partial_1$, $T =
      \partial_2$, $S = \partial_3$ generan traslaciones infinitesimales en las
      direcciones $x^1$, $x^2$ y $x^3$, respectivamente.
   3. En el espacio tridimensional considere los tres
      vectores $$v = x^2 \partial_3 - x^3 \partial_2,\quad \omega = x^3 \partial_1 - x^1 \partial_3,\quad q = x^1 \partial_2 - x^2 \partial_1.$$
      Muestre que generan rotaciones infinitesimales alrededor de los ejes
      $x^1$, $x^2$ y $x^3$, respectivamente. _Sugerencia:_ escriba primero una
      rotación alrededor de un eje, digamos $x^1$, por un ángulo $\alpha$, y
      expanda para ángulos pequeños.
