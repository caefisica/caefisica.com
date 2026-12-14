---
title: "Agujeros negros"
description:
  "La solución de Schwarzschild y sus coordenadas, los diagramas de Penrose, los
  agujeros negros cargados y rotantes, y la termodinámica de agujeros negros."
lead:
  "La solución de Schwarzschild y sus coordenadas, los diagramas de Penrose, los
  agujeros negros cargados y rotantes, y la termodinámica de agujeros negros."
date: 2023-05-06T00:00:00
draft: false
weight: 60
contributors: ["richard-avalos"]
types: ["física"]
---

Una de las predicciones más importantes de la Relatividad General son los
agujeros negros (BH): regiones del espacio-tiempo de las que ni la luz puede
escapar (para observadores distantes).

{{< img src="m87.png" alt="Imagen del agujero negro en el centro de la galaxia M87: un anillo brillante de emisión alrededor de una sombra oscura." caption="Agujero negro en M87." class="mx-auto block w-2/3" >}}

### Características

- **Escala:** objetos masivos del orden de varias a millones de masas solares,
  desde $3$--$10\,M_\odot$ (estelares) hasta supermasivos.
- **Origen:** colapso gravitacional de una estrella, cuando se supera el límite
  de Tolman-Oppenheimer-Volkoff.
- **Matemática:** satisfacen las ecuaciones de Einstein y son buenos ejemplos de
  espacio-tiempos curvados donde la escala de masa hace que $GM/c^2 \gg 1$.
- **Características:** los agujeros negros astrofísicos se caracterizan por su
  masa $M$, su espín $J$ y su carga $Q$.

## El agujero negro de Schwarzschild

La métrica de un espacio-tiempo curvado por un objeto de masa $M$, estático y
sin carga, es

$$\mathrm{d}s^2 = -\left(1 - \frac{2GM}{r}\right)\mathrm{d}t^2 + \left(1 - \frac{2GM}{r}\right)^{-1}\mathrm{d}r^2 + r^2(\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi).$$

Este espacio-tiempo tiene las siguientes propiedades:

- **Singularidad:** en $r = 0$ y en $r = 2GM$.
- **Curvatura:** $R = 0$, pues es solución de las ecuaciones de Einstein.
- **Escalar de Kretschmann:** $R^{\mu\nu\rho\theta}R_{\mu\nu\rho\theta} =
  \frac{48G^2M^2}{r^6}$.
- **Conos de luz:** "cerrados" en $r = 2GM$.
- **Horizonte de eventos:** el punto de no retorno, en el radio de
  Schwarzschild, la escala a la que considerar efectos
  gravitacionales: $$R_\oplus = \frac{2GM_\oplus}{c^2} \approx 8{,}9\ \mathrm{mm},\quad R_\odot = \frac{2GM_\odot}{c^2} \approx 3\ \mathrm{km}.$$

Distribuciones de masa con radio del orden del radio de Schwarzschild colapsan y
forman agujeros negros. El límite de masa para formar un agujero negro
astrofísico es

$$M > 4\,M_\odot \quad\text{(límite de Tolman-Oppenheimer-Volkoff)}.$$

{{< img src="conos-schwarzschild.png" alt="Conos de luz en coordenadas de Schwarzschild: se estrechan cada vez más al acercarse al horizonte." caption="Conos de luz cerrándose para un observador distante." class="mx-auto block w-2/3" >}}

Los conos de luz satisfacen

$$\frac{dt}{dr} = \pm\left(1 - \frac{2GM}{r}\right)^{-1},\quad \frac{dt}{dr} \to \pm\infty\ \text{en } r = 2GM.$$

Sin embargo, en $r = 2GM$ ningún invariante del tensor de curvatura es singular.

**Solución: cambio de coordenadas.** Para demostrar que el espacio-tiempo de una
distribución de masa $M$, estática y sin carga, no es singular en $r = 2GM$,
buscamos un cambio de coordenadas tal que el push-forward de las funciones
coordenadas $\phi$ y $\psi$ satisfaga

$$(\psi \circ \phi^{-1})_* \left. \frac{\partial}{\partial x^i}\right|_{\phi(p)} = \left.\frac{\partial \tilde{x}^j}{\partial x^i}(\phi(p)) \frac{\partial}{\partial \tilde{x}^j}\right|_{\psi(p)}.$$

Para resolver el problema de los conos de luz en la métrica de Schwarzschild
usamos varios cambios de coordenadas.

### Coordenadas de Regge-Wheeler

Se remapea $r = 2GM$ a infinito con el cambio de variable

$$r^* = r + 2GM\ln\left(\frac{r}{2GM} - 1\right),$$

donde $r^{\ast}$ es la **coordenada tortuga**: cuando $r \to 2GM$, $r^{\ast} \to
-\infty$. Las coordenadas modifican los conos de luz manteniéndolos constantes:

{{< img src="conos-tortuga.png" alt="Conos de luz en coordenadas tortuga: ahora tienen apertura constante y el horizonte queda a distancia infinita." caption="Conos de luz en coordenadas tortuga." class="mx-auto block w-2/3" >}}

$$\frac{dt}{dr} = \pm\left(1 - \frac{2GM}{r}\right)^{-1},\quad \frac{dt}{dr^*} = \pm 1,\quad t = \pm r^* + C.$$

En estas coordenadas la métrica queda

$$\mathrm{d}s^2 = \left(1 - \frac{2GM}{r}\right) (-\mathrm{d}t^2 + \mathrm{d}r^{*2}) + r^2 \mathrm{d}\Omega^2.$$

Esta métrica no es singular en $r = 2GM$; sin embargo, esos puntos están en
$r^{\ast} = \pm\infty$. Para ver qué ocurre en la superficie $r = 2GM$ usamos
otro cambio de coordenadas.

### Coordenadas de Eddington-Finkelstein

Adaptamos las coordenadas a las geodésicas nulas con el cambio

$$v = t + r^*,\quad u = t - r^*.$$

Con estas coordenadas, la métrica queda

$$\mathrm{d}s^2 = -\left(1 - \frac{2GM}{r}\right)\mathrm{d}v^2 + (\mathrm{d}v\, \mathrm{d}r + \mathrm{d}r\, \mathrm{d}v) + r^2 \mathrm{d}\Omega^2.$$

Vemos que $g_{vv} = 0$ en $r = 2GM$; sin embargo, el tensor métrico no es
degenerado: $\det(g) = -r^4\sin^2\theta$.

De la definición de $r^{\ast}$ tenemos

$$v = 2r + 4GM\ln\left|\frac{r}{2GM} - 1\right| + C,$$

donde esta coordenada asume que $r^{\ast}$ es válida a ambos lados del horizonte
de eventos. En esta coordenada, $r^{\ast} \in (-\infty, +\infty)$ fuera del
horizonte y $r^{\ast} \in (-\infty, 0)$ dentro del horizonte, y la singularidad
$r = 0$ está en $r^{\ast} = 0$. Las geodésicas nulas satisfacen

$$\begin{aligned} v &= 2r + 4GM\ln\left|\frac{r}{2GM} - 1\right| + C &&(r^+), \\ v &= C &&(r^-). \end{aligned}$$

{{< img src="coordenadas-nulas.png" alt="Familias de geodésicas nulas entrantes y salientes en el plano de las coordenadas u y v." caption="" class="mx-auto block w-1/3" >}}

Entonces los conos de luz en estas coordenadas son

$$\frac{dv}{dr} = \begin{cases} 0 & r^-, \\ 2\left(1 - \frac{2GM}{r}\right)^{-1} & r^+. \end{cases}$$

{{< img src="conos-eddington-finkelstein.png" alt="Conos de luz en coordenadas de Eddington-Finkelstein: se vuelcan hacia adentro y apuntan a la singularidad dentro del horizonte." caption="Conos de luz en coordenadas de Eddington-Finkelstein." class="mx-auto block w-2/3" >}}

Nótese que:

- No existe singularidad en $r = 2GM$.
- $\frac{dv}{dr}$ cambia de signo en $r < 2GM$.
- Todas las geodésicas tipo tiempo para $r < 2GM$ están "atrapadas" dentro del
  horizonte.

Para mostrar explícitamente que $r = 2GM$ define un agujero negro usamos el
diagrama de Finkelstein, definiendo $v = t + r^{\ast} = t^{\ast} + r$, es decir
$t^{\ast} = v - r$. Usando la definición de $v$:

$$t^* = \begin{cases} -r + C & \text{para } r^-, \\ r + 4GM\ln\left|1 - \frac{r}{2GM}\right| + C & \text{para } r^+. \end{cases}$$

{{< img src="diagramas-finkelstein.png" alt="Diagramas de Finkelstein: a la izquierda las geodésicas nulas entrantes y salientes con la coordenada t estrella igual a v menos r; a la derecha con v más r." caption="Diagramas de Finkelstein para t estrella igual a v menos r (A) y v más r (B)." class="mx-auto block w-2/3" >}}

Esta elección $t^{\ast} = v - r$ también puede darse como $t^{\ast} = v + r$,
que corresponde a la inversión temporal $t \to -t$. Escogiendo $u = t -
r^{\ast}$, la métrica queda

$$\mathrm{d}s^2 = -\left(1 - \frac{2GM}{r}\right)\mathrm{d}u^2 - \mathrm{d}u\, \mathrm{d}r + r^2 \mathrm{d}\Omega^2.$$

En estas coordenadas el pasado de los conos de luz consigue "salir" del
horizonte de eventos: se dice que describen un **agujero blanco**, un agujero
negro con el tiempo invertido (las ecuaciones de Einstein son invariantes bajo
$t \to -t$).

Sin embargo, estas coordenadas tienen problemas:

- $v(r)$ diverge para $r \to 2GM$: con $r =
  \sqrt{2GM\tau}$, $$v(r) = \int \left(1 - \frac{2GM}{r}\right)^{-1} \mathrm{d}\tau.$$
- La región con $v$ finito dentro del agujero negro es diferente de la región
  con $u$ finito para $r < 2GM$.
- El horizonte para $v$ finito es distinto del de $u$ finito, aunque describen
  el mismo objeto en la variedad.

Antes de resolver estos problemas introducimos las coordenadas de Rindler.

### Coordenadas de Rindler

Para la métrica de Schwarzschild, aproximamos la coordenada $r$ como

$$r = 2GM + \eta,\quad 0 \leq \eta \ll 2GM,$$

de modo que

$$g_{tt} = 1 - \frac{2GM}{r} \approx \frac{\eta}{2GM} + \mathcal{O}(\eta^2).$$

En este límite,

$$\mathrm{d}s^2 = \underbrace{-\frac{\eta}{2GM}\mathrm{d}t^2 + \frac{2GM}{\eta}\mathrm{d}\eta^2}_{\text{espacio-tiempo de Rindler}} + \underbrace{(2GM)^2 \mathrm{d}\Omega^2}_{S^2}.$$

Cambiando variables a $\rho^2 = 8GM\eta$, el espacio-tiempo de Rindler queda

$$\mathrm{d}s^2 = -\left(\frac{\rho}{4GM}\right)^2 \mathrm{d}t^2 + \mathrm{d}\rho^2.$$

En este espacio-tiempo, un observador con $\rho =$ constante está acelerado:
$a^\mu = u^\nu \nabla_\nu u^\mu \neq 0$, donde $u^\mu = \frac{dx^\mu}{d\tau}$ es
la cuadrivelocidad. Introduciendo las coordenadas

$$T = \rho\sinh\left(\frac{t}{4GM}\right),\quad X = \rho\cosh\left(\frac{t}{4GM}\right),$$

la métrica de Rindler se reduce a una métrica de Minkowski:

$$\mathrm{d}s^2 = -\mathrm{d}T^2 + \mathrm{d}X^2,\quad X \in (0, \infty),\quad -X < T < X.$$

{{< img src="cuña-rindler.png" alt="La cuña de Rindler dentro del espacio-tiempo de Minkowski: el cuadrante acotado por las líneas nulas T igual a más X y T igual a menos X." caption="Espacio-tiempo cubierto por la métrica de Rindler." class="mx-auto block w-2/3" >}}

Para $t \to \pm\infty$ y $\rho \to 0$, el horizonte de eventos es una superficie
nula.

**Comentario.** En general, como ocurre con observadores acelerados, no todos
los cambios de variables cubren todo el espacio-tiempo. Para el espacio-tiempo
de Schwarzschild, las coordenadas de Kruskal resuelven este problema.

## Campos escalares en la geometría de Schwarzschild

La acción de un campo escalar libre sin masa es

$$S[\varphi] = \int \mathrm{d}^4 x\, \sqrt{-g}\, g^{\alpha\beta}\, \partial_\alpha \varphi\, \partial_\beta \varphi.$$

Usando las coordenadas tortuga:

$$S[\varphi] = \int \mathrm{d}t\, \mathrm{d}r^*\, \mathrm{d}\Omega \left[-(r\partial_t\varphi)^2 + (r\partial_{r^*}\varphi)^2 - f(r)\, \varphi\, \square_{S^2} \varphi\right],$$

donde $f(r) = 1 - \frac{2GM}{r}$, $\mathrm{d}\Omega = \sin\theta\,
\mathrm{d}\theta\, \mathrm{d}\varphi$ y $\square_{S^2}$ es el laplaciano en la
2-esfera.

Usando la expansión en armónicos esféricos del campo escalar

$$\varphi = \frac{1}{r}\sum_{l,m} \psi_{lm}(t, r^*)\, Y_{lm}(\theta, \varphi),$$

y las identidades

$$\begin{aligned} \square_{S^2} Y_{lm} &= -l(l+1)Y_{lm} &&\text{(armónicos esféricos)}, \\ r\partial_{r^*}(\psi_{lm}/r) &= \partial_{r^*}\psi_{lm} - r^{-1}f(r)\psi_{lm} &&\text{(regla de la cadena)}, \end{aligned}$$

encontramos la ecuación de movimiento

$$(\partial_t^2 - \partial_{r^*}^2)\psi_{lm} + V_e(r^*)\psi_{lm} = 0,$$

donde $V_e$ es el potencial para el campo escalar $\varphi$:

$$V_e(r^*) = \left(1 - \frac{2GM}{r}\right) \left(\frac{l(l+1)}{r^2} + \frac{2GM}{r^3}\right).$$

Para $\varphi = e^{-i\omega t}\psi(r^{\ast})$ obtenemos

$$-\partial_{r^*}^2 \psi_{lm} + V_e(r^*)\psi_{lm} = \omega^2 \psi_{lm},$$

una ecuación de tipo Schrödinger. Esta ecuación, junto con sus equivalentes para
campos vectoriales y tensoriales, se conoce como las ecuaciones de
Regge-Wheeler-Zerilli.

{{< img src="potencial-regge-wheeler.png" alt="El potencial de Regge-Wheeler en función de la coordenada tortuga: una barrera que decae a cero en el horizonte y en el infinito." caption="Potencial de Regge-Wheeler para un campo escalar en la métrica de Schwarzschild." class="mx-auto block w-2/3" >}}

### Coordenadas de Kruskal

La idea es usar las coordenadas nulas $u, v$ para la métrica de Schwarzschild:

$$\begin{aligned} \mathrm{d}s^2 &= \left(1 - \frac{2GM}{r}\right) (-\mathrm{d}t^2 + \mathrm{d}r^{*2}) + r^2 \mathrm{d}\Omega^2 \\ &= -\left(1 - \frac{2GM}{r}\right) \mathrm{d}u\, \mathrm{d}v + r^2 \mathrm{d}\Omega^2, \end{aligned}$$

donde $u = t - r^{\ast}$, $v = t + r^{\ast}$ y $r^2$ es función de $u - v$. El
sistema de coordenadas de Kruskal se define con los cambios de variable

$$U = -e^{-u/4GM},\quad V = e^{v/4GM}.$$

El exterior del agujero negro corresponde a $U < 0$ y $V > 0$, y del horizonte:

$$UV = -e^{r^*/2GM},\quad \frac{U}{V} = -e^{-t/2GM}.$$

Por lo tanto, la métrica es

$$\mathrm{d}s^2 = -\frac{32(GM)^3}{r}e^{-r/2GM}\, \mathrm{d}U\, \mathrm{d}V + r^2 \mathrm{d}\Omega^2.$$

Notamos que:

- La métrica de Schwarzschild está cubierta por la región $U < 0$ y $V > 0$.
- Las coordenadas $U$ y $V$ son coordenadas nulas para $\partial_U$ y
  $\partial_V$.
- Se puede pasar a un sistema con una coordenada tipo tiempo y otra tipo
  espacio: $$\begin{aligned} T &= \frac{1}{2}(V + U) = \left(\frac{r}{2GM} - 1\right)^{1/2} e^{r/4GM} \sinh\left(\frac{t}{4GM}\right), \\ X &= \frac{1}{2}(V - U) = \left(\frac{r}{2GM} - 1\right)^{1/2} e^{r/4GM} \cosh\left(\frac{t}{4GM}\right), \end{aligned}$$
  con lo que la métrica
  queda $$\mathrm{d}s^2 = \frac{32(GM)^3}{r}e^{-r/2GM} (-\mathrm{d}T^2 + \mathrm{d}X^2) + r^2 \mathrm{d}\Omega^2,$$
  donde $r$ es función implícita de $T$ y $X$
  mediante $$T^2 - X^2 = \left(1 - \frac{r}{2GM}\right)e^{r/2GM}.$$
- Las geodésicas nulas satisfacen $T = \pm X + C$.
- El horizonte de eventos ($r = 2GM$) está en la hipersuperficie $T = \pm X$.
- El horizonte de eventos es una superficie nula en estas coordenadas.
- El espacio-tiempo es similar al de Rindler, pues $T/X =
  \tanh\left(\frac{t}{4GM}\right)$ para $t \to \pm\infty$, $r \to 2GM$.

### Diagrama de Kruskal

{{< img src="diagrama-kruskal.png" alt="Diagrama de Kruskal: las cuatro regiones del espacio-tiempo de Schwarzschild, con el horizonte en las diagonales y las singularidades como hipérbolas." caption="Diagrama de Kruskal para el agujero negro de Schwarzschild." class="mx-auto block w-2/3" >}}

En este diagrama:

- $r = 2GM$, es decir $T = \pm X$, corresponde a $UV = 0$.
- La superficie $T = X$ es el horizonte del agujero negro.
- La superficie $T = -X$ es el horizonte del agujero blanco.
- La región I es el espacio-tiempo fuera del agujero negro, con $r \in [2GM,
  +\infty)$.
- La región II es el interior del agujero negro (contiene la singularidad $r =
  0$, siempre en el futuro).
- La región III es el interior del agujero blanco (contiene la singularidad $r =
  0$, siempre en el pasado).
- La región IV es otra copia del espacio-tiempo exterior, causalmente
  desconectada de la región I, con $U > 0$ y $V <
  0$: $$U = +e^{u/4GM},\quad V = -e^{-v/4GM}.$$
- El vector de Killing cambia de tipo al cruzar el
  horizonte: $$K = \frac{\partial}{\partial t} = \frac{1}{4GM} \left(V\frac{\partial}{\partial V} - U\frac{\partial}{\partial U} \right),$$
  con norma $g_{\mu\nu}K^\mu K^\nu = -(1 - \frac{2GM}{r})$: para $r > 2GM$, $K^2
  < 0$ (tipo tiempo; espacio-tiempo estacionario), y para $r < 2GM$, $K^2 > 0$
  (tipo espacio; no estacionario).
- Existe un agujero de gusano que "conecta" las regiones I y IV pero con
  distancias tipo espacio (no se puede cruzar): el **puente de Einstein-Rosen**.

## Diagramas de Penrose

Son representaciones compactas de espacios-tiempo.

### Minkowski en 2D

El espacio-tiempo de Minkowski se representa de forma conformal introduciendo
las coordenadas nulas

$$u = t - x,\quad v = t + x,\quad x \in (-\infty, +\infty).$$

La métrica se reduce a $\mathrm{d}s^2 = -\mathrm{d}u\, \mathrm{d}v$, con $u, v
\in (-\infty, +\infty)$. Para mapearla a un espacio finito usamos

$$u = \tan\bar{u},\quad v = \tan\bar{v},\quad \bar{u}, \bar{v} \in \left(-\frac{\pi}{2}, \frac{\pi}{2}\right),$$

en estas coordenadas

$$\mathrm{d}s^2 = -\frac{1}{\cos^2\bar{u}\, \cos^2\bar{v}}\, \mathrm{d}\bar{u}\, \mathrm{d}\bar{v},$$

y notamos que los conos de luz se mantienen: $\cos^2\bar{u}\cos^2\bar{v}$ es un
factor conformal. Para Minkowski tenemos:

{{< img src="penrose-minkowski-2d.png" alt="Diagrama de Penrose del espacio-tiempo de Minkowski bidimensional: un rombo con el infinito temporal, espacial y nulo marcados." caption="Diagrama de Penrose para el espacio-tiempo de Minkowski en 2D." class="mx-auto block w-1/2" >}}

En este diagrama:

- $i^\pm$: las geodésicas tipo tiempo comienzan en $i^-$ ($\bar{u}, \bar{v} =
  (-\pi/2, -\pi/2)$) y terminan en $i^+$ ($\bar{u}, \bar{v} = (\pi/2, \pi/2)$).
  Estos puntos son el infinito temporal pasado y futuro.
- $i^0$: todas las geodésicas tipo espacio comienzan y terminan en este punto,
  el infinito espacial: $\bar{u}, \bar{v} = (-\pi/2, \pi/2)$ para $+\infty$ y
  $(\pi/2, -\pi/2)$ para $-\infty$.
- $\mathcal{J}^\pm$: todas las geodésicas nulas comienzan en $\mathcal{J}^-$ y
  terminan en $\mathcal{J}^+$: el pasado y el futuro de las geodésicas nulas.

### Minkowski en 4D

En $3 + 1$ dimensiones tenemos

$$\mathrm{d}s^2 = -\mathrm{d}t^2 + \mathrm{d}r^2 + r^2 \mathrm{d}\Omega^2.$$

En coordenadas nulas, $u = t - r$, $v = t + r$, la métrica queda

$$\mathrm{d}s^2 = -\mathrm{d}u\, \mathrm{d}v + \frac{1}{4}(u - v)^2 \mathrm{d}\Omega^2,$$

y con el mismo mapeo que en $1 + 1$ dimensiones:

$$\mathrm{d}s^2 = \underbrace{\frac{1}{4\cos^2\bar{u}\, \cos^2\bar{v}}}_{\text{factor conformal}} \underbrace{\left(-4\, \mathrm{d}\bar{u}\, \mathrm{d}\bar{v} + \sin^2(\bar{u} - \bar{v})\, \mathrm{d}\Omega^2\right)}_{\mathrm{d}s'^2}.$$

Analizamos $\mathrm{d}s'^2$, equivalente a $\mathrm{d}s^2 = 0$ en el sentido
conformal. Como $r > 0$ (en el caso 2D, $x$ no tenía por qué serlo):

$$v - u = 2r \quad\Rightarrow\quad v > 0 \text{ tal que } r > 0,$$

lo que limita los valores de $\bar{u}$ y $\bar{v}$:

$$-\frac{\pi}{2} \leq \bar{u} \leq \bar{v} \leq \frac{\pi}{2}.$$

{{< img src="penrose-minkowski.png" alt="Diagrama de Penrose del espacio-tiempo de Minkowski en cuatro dimensiones: un triángulo donde los rayos de luz se reflejan en r igual a cero." caption="Diagrama de Penrose para Minkowski en 3 + 1." class="mx-auto block w-1/2" >}}

En $r = 0$, los rayos de luz se reflejan hacia el futuro de las geodésicas nulas
$\mathcal{J}^+$; esto ocurre por la constricción $r \geq 0$.

#### Schwarzschild

Usamos las coordenadas de Kruskal:

$$\mathrm{d}s^2 = -\frac{32(GM)^3}{r}e^{-r/2GM}\, \mathrm{d}U\, \mathrm{d}V + r^2 \mathrm{d}\Omega^2.$$

Definimos la transformación

$$U = \tan\bar{U},\quad V = \tan\bar{V},\quad \bar{U}, \bar{V} \in \left(-\frac{\pi}{2}, \frac{\pi}{2}\right),$$

con lo que la métrica se transforma en

$$\mathrm{d}s^2 = \frac{1}{\cos^2\bar{U}\, \cos^2\bar{V}} \left[-\frac{32(GM)^3}{r}e^{-r/2GM}\, \mathrm{d}\bar{U}\, \mathrm{d}\bar{V} + r^2\cos^2\bar{U}\cos^2\bar{V}\, \mathrm{d}\Omega^2\right].$$

La singularidad $r = 0$, es decir $UV = 1$, está en

$$\tan\bar{U}\tan\bar{V} = 1 \quad\Rightarrow\quad \cos(\bar{U} + \bar{V}) = 0 \quad\Rightarrow\quad \bar{U} + \bar{V} = \pm\frac{\pi}{2}.$$

{{< img src="penrose-schwarzschild.png" alt="Diagrama de Penrose del agujero negro de Schwarzschild: un rombo cortado arriba y abajo por las singularidades, con el exterior a los lados." caption="Diagrama de Penrose para el agujero negro de Schwarzschild." class="mx-auto block w-2/3" >}}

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

$$\Delta(r) = 1 - \frac{2GM}{r} + \frac{Q^2}{r^2},\quad Q^2 = \frac{G}{2\pi}(Q_e^2 + Q_m^2).$$

Definiendo $r^\pm = GM \pm \sqrt{G^2M^2 - Q^2}$, tenemos $\Delta(r) =
\frac{1}{r^2}(r - r^+)(r - r^-)$.

Existen dos horizontes $r^+$ y $r^-$; dependiendo del valor de la carga $Q$:

- $Q = 0$: $r^- = 0$, $r^+ = 2GM$; el horizonte $r^+$ coincide con el de
  Schwarzschild.
- $|Q| > GM$: no existe horizonte de eventos. La singularidad $r = 0$ es una
  **singularidad desnuda**. Estas singularidades no son físicas; la falta de
  singularidades de este tipo es el **principio de censura cósmica** (en
  agujeros negros rotantes lleva a un límite en el momento angular).

  {{< img src="penrose-singularidad-desnuda.png" alt="Diagrama de Penrose de una singularidad desnuda: la línea vertical de la singularidad queda expuesta sin horizonte." caption="Diagrama de Penrose para una singularidad desnuda." class="mx-auto block w-1/2" >}}

- $|Q| < GM$: hay dos horizontes $r^+$ y $r^-$, ambos superficies nulas. La
  singularidad pasa a ser tipo tiempo, por lo tanto es posible evitarla.

{{< img src="penrose-reissner-nordstrom.png" alt="Diagrama conformal del agujero negro cargado: una torre infinita de regiones separadas por horizontes, con singularidades verticales evitables." caption="Diagrama conformal para un agujero negro cargado." class="mx-auto block w-1/2" >}}

Para $r > 0$, $r$ es tipo espacio; en $r^- < r < r^+$ cambia a tipo tiempo (por
lo que $r \to r^-$ inevitablemente); y en $r < r^-$ es de nuevo tipo espacio,
por lo que es posible evitar la singularidad.

- $|Q| = GM$: el **agujero negro extremal**. La métrica
  queda $$\mathrm{d}s^2 = -\left(1 - \frac{GM}{r}\right)^2 \mathrm{d}t^2 + \left(1 - \frac{GM}{r}\right)^{-2} \mathrm{d}r^2 + r^2 \mathrm{d}\Omega^2.$$
  Para $r = GM + \eta$ (cerca del horizonte), con $\eta \ll
  GM$: $$\mathrm{d}s^2 = \underbrace{-\frac{\eta^2}{(GM)^2}\mathrm{d}t^2 + \frac{(GM)^2}{\eta^2}\mathrm{d}\eta^2}_{AdS_2} + \underbrace{(GM)^2 \mathrm{d}\Omega^2}_{S^2}.$$
  Esta es la métrica de **Robinson-Bertotti**, $AdS_2 \times S^2$, con geometría
  anti-de Sitter. Para este agujero negro existen infinitas regiones extremas.

  {{< img src="penrose-extremal.png" alt="Diagrama conformal del agujero negro extremal: la sucesión infinita de regiones separadas por horizontes coincidentes." caption="Diagrama conformal para el agujero negro cargado extremal." class="mx-auto block w-1/2" >}}

## Agujeros negros rotantes

El agujero negro de Kerr viene dado por la métrica

$$\begin{aligned} \mathrm{d}s^2 &= -\left(1 - \frac{2GMr}{\rho^2}\right)\mathrm{d}t^2 - \frac{2GMar\sin^2\theta}{\rho^2} (\mathrm{d}t\, \mathrm{d}\varphi + \mathrm{d}\varphi\, \mathrm{d}t) + \frac{\rho^2}{\Delta}\mathrm{d}r^2 \\ &\quad + \rho^2 \mathrm{d}\theta^2 + \frac{\sin^2\theta}{\rho^2} \left[(r^2 + a^2)^2 - a^2\Delta\sin^2\theta\right] \mathrm{d}\varphi^2, \end{aligned}$$

donde

$$\Delta(r) = r^2 - 2GMr + a^2,\quad \rho^2(r, \theta) = r^2 + a^2\cos^2\theta,$$

y $a$ es el momento angular por unidad de masa $M$. Aquí $M$ es la masa de Komar
y $J$ el momento angular de Komar, definidos como

$$M_K = \frac{1}{4\pi G}\int_{\partial\Sigma} \mathrm{d}^2 x\, \sqrt{g^{(2)}}\, \eta_\mu \sigma_\nu \nabla^\mu K^\nu,$$

donde $g^{(2)}$ es la métrica de la 2-esfera en el infinito, $K^\mu$ el vector
de Killing, y $\eta_\mu$, $\sigma_\mu$ vectores normalizados:
$\eta_\mu\eta^\mu = -1$, $\sigma^\mu\sigma_\mu = +1$. El momento angular es

$$J_{\text{Komar}} = -\frac{1}{8\pi G}\int_{\partial\Sigma} \mathrm{d}^2 x\, \sqrt{g^{(2)}}\, \eta_\mu \sigma_\nu \nabla^\mu K^{\nu}_{(\text{rot})}.$$

Las coordenadas $(t, r, \theta, \varphi)$ se conocen como coordenadas de
Boyer-Lindquist. Como en el caso cargado:

- $a > GM$: singularidad desnuda.
- $a = GM$: agujero negro extremal.
- $a < GM$: agujero negro en rotación, con dos horizontes de
  eventos: $$r^\pm = GM \pm \sqrt{G^2M^2 - a^2}.$$ Como la solución es
  estacionaria pero no estática, el horizonte de eventos no coincide con el
  horizonte de
  Killing: $$K_\mu K^\mu = -\frac{1}{\rho^2}(\Delta - a^2\sin^2\theta).$$

  La superficie con $K_\mu K^\mu = 0$ es la **superficie estacionaria límite**,
  dada por $$(r - GM)^2 = G^2M^2 - a^2\cos^2\theta,$$ y $r^+$
  satisface $$(r_+ - GM)^2 = G^2M^2 - a^2.$$ La región entre estas dos
  superficies es la **ergosfera**, donde las partículas pueden tener energía
  negativa: $$E = -K_\mu p^\mu < 0 \quad\text{(energía total conservada)}.$$ La
  singularidad de estos agujeros negros
  satisface $$R_{\mu\nu\rho\sigma}R^{\mu\nu\rho\sigma} \propto \frac{1}{r^2 + a^2\cos^2\theta},\quad r^2 + a^2\cos^2\theta = 0 \quad\Rightarrow\quad r = 0 \text{ y } \theta = \frac{\pi}{2},$$
  es decir, es un anillo.

  {{< img src="ergosfera-kerr.png" alt="Corte del agujero negro de Kerr: el horizonte externo esférico dentro de la superficie estacionaria límite achatada, y la ergosfera entre ambas." caption="Agujero negro de Kerr: horizontes y ergosfera." class="mx-auto block w-2/3" >}}

## Agujeros negros reales

**Estelares.** Se generan por el colapso gravitacional de una estrella con $M
\gtrsim 4\,M_\odot$.

{{< img src="colapso-estrella.png" alt="Diagrama de Penrose del colapso gravitacional de una estrella: la superficie de la estrella se encoge, se forma el horizonte y la singularidad." caption="Diagrama de Penrose para el colapso gravitacional de una estrella." class="mx-auto block w-1/2" >}}

Nótese que la métrica dentro de la estrella corresponde a una solución distinta
de la solución en el vacío de las ecuaciones de Einstein, y que el colapso puede
no ser homogéneo.

{{< img src="colapso-cauchy.png" alt="Diagrama del colapso con simetría esférica: la superficie de la estrella colapsando, la superficie de Cauchy y la región atrapada." caption="Colapso gravitacional con simetría esférica." class="mx-auto block w-2/3" >}}

El gráfico anterior describe el colapso de la materia y la formación de la
singularidad. En el colapso gravitacional con simetría esférica se asume:

- $M_+^4$ es nulo-completa y no singular.
- Las geodésicas en $M_+^4$ pueden extenderse hacia el futuro con un parámetro
  afín $\lambda \to +\infty$.
- Toda geodésica tipo tiempo nace en una superficie de Cauchy $C_3$ (una
  subvariedad con $t =$ constante, usada para dar condiciones iniciales a las
  ecuaciones de Einstein).
- Se cumple $G_{\mu\nu}t^\mu t^\nu \geq 0$ para $t^\mu$ tipo tiempo (condición
  de energía no negativa).
- Existe una superficie causalmente desconectada $T^2$.

La inconsistencia de estas condiciones y la necesidad de una singularidad fue
demostrada por Roger Penrose en 1965, al mostrar que $C_3$ debe ser una
superficie de Cauchy no compacta.

**Límite de Chandrasekhar.** En la evolución estelar, una estrella con masa
suficientemente grande colapsará a una estrella de neutrones si la presión
gravitacional supera la presión de degeneración de los electrones. El límite
para la formación de estos objetos es $M \approx 1{,}4\,M_\odot$.

## Teoremas para agujeros negros

En esta sección revisamos algunos teoremas y condiciones que involucran agujeros
negros.

### Condiciones de energía

Para $T^{\mu\nu} = (\rho + p)u^\mu u^\nu + pg^{\mu\nu}$:

- **Condición de energía débil:** $T_{\mu\nu}t^\mu t^\nu \geq 0$ para cualquier
  vector tipo tiempo $t^\mu$. Para un fluido perfecto: $\rho \geq 0$ y $\rho + p
  \geq 0$.
- **Condición de energía nula:** $T_{\mu\nu}t^\mu t^\nu \geq 0$ para cualquier
  vector nulo $t^\mu$. Para un fluido perfecto: $\rho + p \geq 0$.
- **Condición de energía fuerte:** $(T_{\mu\nu} -
  \frac{1}{2}g_{\mu\nu}T^\alpha_\alpha)t^\mu t^\nu \geq 0$ para cualquier vector
  tipo tiempo $t^\mu$. Para un fluido perfecto: $\rho + p \geq 0$ y $\rho + 3p
  \geq 0$.
- **Condición de energía nula dominante:** $T_{\mu\nu}t^\mu t^\nu \geq 0$ para
  vectores con $t^\mu t_\mu = 0$, y además $T_{\mu\nu}t^\nu$ no puede ser tipo
  espacio; esta condición permite $p = -\rho$.
- **Condición de energía dominante:** $T_{\mu\nu}t^\mu t^\nu \geq 0$ para
  $t^\mu$ tipo tiempo, y además $T_{\mu\nu}t^\nu$ no puede ser tipo espacio; de
  aquí se extrae $\rho \geq |p|$ en un fluido perfecto.

**Teorema (de la singularidad de Penrose).** Sea $(\mathcal{M}, g)$ una variedad
globalmente hiperbólica con una superficie de Cauchy no compacta. Asumiendo las
ecuaciones de Einstein y la condición de energía nula, y que $\mathcal{M}$
contiene una superficie causalmente desconectada $T$, sea $\theta_0 < 0$ el
valor máximo de la expansión $\theta$ sobre $T$ en dos conjuntos de geodésicas
nulas ortogonales a $T$. Entonces, al menos una de esas geodésicas no es
extendible para $\lambda \to +\infty$, con parámetro afín $\lambda \leq
2/|\theta_0|$.

**Teorema (de no pelo).** Las soluciones estacionarias y asintóticamente planas
sin singularidades fuera del horizonte de eventos están completamente
caracterizadas por la masa, la carga eléctrica, la carga magnética y el momento
angular.

**Teorema (de la singularidad).** Sea $\mathcal{M}$ una variedad con métrica
genérica $g_{\mu\nu}$ que satisface las ecuaciones de Einstein. Si existe alguna
superficie causalmente desconectada en $\mathcal{M}$, entonces debe existir una
curva cerrada tipo tiempo o una singularidad.

**Teorema (de la censura cósmica).** Las singularidades desnudas no pueden
formarse en el colapso gravitacional de un espacio-tiempo genérico
asintóticamente plano que obedezca la condición de energía dominante.

**Teorema (del área de Hawking).** Asumiendo la condición de energía débil y el
principio de censura cósmica, el área de un horizonte de eventos futuro en un
espacio-tiempo asintóticamente plano no decrece.

## Procesos en agujeros negros

### Horizonte de Killing

Se define como la superficie $\Sigma$ donde $K^\mu K_\mu = 0$. Un horizonte
puede relacionarse con el horizonte de Killing si:

- El espacio-tiempo es asintóticamente plano y estacionario: el horizonte de
  eventos es también un horizonte de Killing (como en la métrica de
  Schwarzschild).
- Si el espacio-tiempo es estático, $\xi^\mu = (\partial_t)^\mu$ será el vector
  de Killing que representa las traslaciones temporales en el infinito.
- Si el espacio-tiempo es estacionario pero no estático, el vector de Killing
  será una combinación lineal de $(\partial_t)^\mu$ y
  $(\partial_\varphi)^\mu$: $$\xi^\mu = (\partial_t)^\mu + \Omega_H (\partial_\varphi)^\mu, \quad \Omega_H = \text{constante}.$$

### El proceso de Penrose

Para un agujero negro de Kerr podemos calcular la energía y el momento angular
de una partícula en una geodésica:

$$\begin{aligned} E &= -(\partial_t)_\mu p^\mu = m\left(1 - \frac{2GMr}{\rho^2}\right)\frac{dt}{d\tau} + \frac{2mGMar}{\rho^2}\sin^2\theta \frac{d\varphi}{d\tau}, \\ L &= (\partial_\varphi)_\mu p^\mu = -\frac{2mGMar}{\rho^2}\sin^2\theta \frac{dt}{d\tau} + \frac{m(r^2 + a^2)^2 - m\Delta a^2\sin^2\theta}{\rho^2} \sin^2\theta \frac{d\varphi}{d\tau}, \end{aligned}$$

donde $E$ y $L$ son la energía y el momento angular por unidad de masa. La
definición de $E$ es compatible con la condición de energía positiva con el
signo escogido.

El vector de Killing es tipo espacio en la métrica de Kerr dentro de la
ergosfera, por lo que las partículas deben acelerar para salir de esta región.
Un decaimiento de una partícula allí puede aumentar la energía de uno de los
subproductos:

$$p^\mu = p_1^\mu + p_2^\mu,\quad E = E_1 + E_2.$$

{{< img src="proceso-penrose.png" alt="Esquema del proceso de Penrose: una partícula entra en la ergosfera, se divide en dos y una parte con energía negativa cae al agujero negro mientras la otra escapa con más energía." caption="" class="mx-auto block w-2/3" >}}

Si la partícula 1 permanece en la ergosfera con $E_1 < 0$ y la partícula 2
escapa, entonces

$$E_2 = E + |E_1| > E.$$

La partícula 1 cae al agujero negro y la 2 escapa al infinito, lo que resulta en
una pérdida de energía para el agujero negro. La extracción de energía de este
tipo se llama **proceso de Penrose**.

Se puede mostrar que el agujero negro resultante tendrá un momento angular
ligeramente diferente:

$$\delta J < \frac{\delta M}{\Omega_H} = \frac{2M(M^2 + \sqrt{M^4 - J^2})}{J}\,\delta M,\quad \Omega_H = \left.\frac{d\varphi}{dt}\right|_{r_+}.$$

Existe un límite a la masa que puede extraerse con este proceso:

$$M^2 = M_{irr}^2 + \frac{J^2}{4M_{irr}^2} \geq M_{irr}^2,$$

donde $M_{irr}$ es la **masa irreducible**:

$$M_{irr} = \sqrt{\frac{1}{2}\left(M^2 + \sqrt{M^4 - J^2}\right)}.$$

Con la definición del área $A = \int \sqrt{|\gamma|}\, \mathrm{d}\theta\,
\mathrm{d}\varphi$, donde $\gamma$ es la métrica con $\mathrm{d}t = 0$,
$\mathrm{d}r = 0$ y $r = r_+$, para la solución de Kerr:

$$\gamma_{ij}\, \mathrm{d}x^i \mathrm{d}x^j = (r_+^2 + a^2\cos^2\theta)\mathrm{d}\theta^2 + \frac{(r_+^2 + a^2)^2\sin^2\theta}{r_+^2 + a^2\cos^2\theta}\, \mathrm{d}\varphi^2.$$

El área en $r_+$ es

$$A = 4\pi(r_+^2 + a^2),$$

y con $M_{irr}^2 = \frac{A}{16\pi G}$, variando $\delta M_{irr}$ y $\delta A$ se
obtiene

$$\delta A = \frac{8\pi Ga\,(\delta M - \Omega_H \delta J)}{\Omega_H\sqrt{G^2M^2 - a^2}}.$$

Introduciendo la **gravedad superficial** $\kappa$:

$$\kappa = \frac{\sqrt{G^2M^2 - a^2}}{2GM\left(GM + \sqrt{G^2M^2 - a^2}\right)},$$

podemos escribir, con $\delta A > 0$:

$$\delta M = \frac{\kappa}{8\pi G}\delta A + \Omega_H \delta J,$$

ecuación que se mapea a la primera ley de la termodinámica $\mathrm{d}E =
T\mathrm{d}S - p\mathrm{d}V$ con $E \to M$, $S \to A/4G$ y $T \to \kappa/2\pi$.
Para $T = \kappa/2\pi$ podemos interpretar $A/4G$ como la entropía del agujero
negro (Hawking).

También es posible escribir la segunda ley de la termodinámica de forma
generalizada (Bekenstein):

$$\delta\left(S + \frac{A}{4G}\right) \geq 0.$$

### La ecuación de Landau-Raychaudhuri

Determina la evolución de la expansión $\theta$ de una congruencia tipo tiempo,
es decir, el cambio fraccional de un volumen de materia medido por un observador
comóvil. Para un vector tipo tiempo $x^\mu$, la congruencia de geodésicas en el
punto $p$ evoluciona como

$$\frac{d\theta}{d\lambda} = -\frac{\theta^2}{2} - \hat{\sigma}^{\mu\nu}\hat{\sigma}_{\mu\nu} + w^{\mu\nu}w_{\mu\nu} - R_{\mu\nu}u^\mu u^\nu,$$

donde $\hat{\sigma}_{\mu\nu}$ y $w_{\mu\nu}$ son el cizallamiento (_shear_) y la
vorticidad (_vorticity_), definidos como

$$\sigma = \hat{B}^\mu_\mu,\quad \hat{\sigma}_{\mu\nu} = \hat{B}_{(\mu\nu)} - \frac{1}{2}p_{\mu\nu}\sigma,\quad w_{\mu\nu} = \hat{B}_{[\mu\nu]}.$$

Aquí $p_{\mu\nu}$ es un proyector de la forma $p^\nu_\mu = \delta^\nu_\mu +
N^\nu u_\mu + u^\nu N_\mu$, $B_{\mu\nu} = \nabla_\mu u_\nu$ y $u_\mu$ un vector
tangente con $u^2 = \pm 1$. Esta definición se usa para demostrar el teorema de
Penrose para una hipersuperficie nula, con $\frac{d\theta}{d\lambda} \leq
-\frac{1}{2}\theta^2$.

## Problemas

1. **Resolviendo las ecuaciones de Einstein con constante cosmológica.**
   Considere las ecuaciones de Einstein en el vacío con una constante
   cosmológica positiva $\Lambda > 0$: $$G_{\mu\nu} + \Lambda g_{\mu\nu} = 0.$$

   1. Muestre que las soluciones de la ecuación anterior también satisfacen
      $R_{\mu\nu} = \Lambda g_{\mu\nu}$.
   2. Suponga un ansatz de métrica estática y esféricamente simétrica, que en
      coordenadas $(t, r, \theta, \varphi)$ se reduce a las coordenadas de
      Schwarzschild en el límite $\Lambda =
      0$: $$g_{\mu\nu}\, \mathrm{d}x^\mu \mathrm{d}x^\nu = -A(r)\mathrm{d}t^2 + B(r)\mathrm{d}r^2 + r^2[\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2],$$
      donde $A(r)$ y $B(r)$ solo dependen de $r$. Con este ansatz, calcule las
      componentes del tensor de Ricci y determine las ecuaciones diferenciales
      para $A(r)$ y $B(r)$.
   3. Muestre que una condición que deben satisfacer ambas funciones es
      $A(r)B(r) = 1$.
   4. Integrando las ecuaciones diferenciales del resto de componentes del
      tensor de Ricci, encuentre la solución general para ambas funciones.
      Determine las constantes de integración comparando con el límite
      $\Lambda = 0$ y escriba la forma final de la métrica.

2. **Preámbulo: agujeros negros.** Haga un resumen detallado de cada capítulo
   del 4 al 9 del libro _Black Holes: The Key to Understanding the Universe_, de
   Brian Cox y Jeff Forshaw (mínimo 900 palabras por capítulo, usando únicamente
   LaTeX).

3. **Diagrama de Carter-Penrose.** Consideremos el espacio de Minkowski de
   cuatro dimensiones en coordenadas
   polares: $$\mathrm{d}s^2 = -\mathrm{d}t^2 + \mathrm{d}r^2 + r^2\mathrm{d}\Omega_2^2,\quad \mathrm{d}\Omega_2^2 = \mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2.$$

   1. Demuestre que el cambio de
      coordenadas $$r + t = \tan\left(\frac{R + T}{2}\right),\quad r - t = \tan\left(\frac{R - T}{2}\right)$$
      da como resultado la
      métrica $$\mathrm{d}s^2 = f(T, R)\left(-\mathrm{d}T^2 + \mathrm{d}R^2 + \sin^2 R\, \mathrm{d}\Omega_2^2\right),$$
      y determine la función $f(T, R)$.
   2. Indique los rangos de coordenadas para $T$ y $R$ en los cuales el espacio
      de Minkowski queda cubierto una vez en las nuevas coordenadas.
   3. Dibuje el diagrama de Carter-Penrose e identifique $i^\pm$, $i^0$,
      $\mathcal{J}^\pm$.
   4. Proporcione la parametrización de las siguientes geodésicas que pasan por
      el origen $R = 0$:
      - Rayos de luz.
      - Dos geodésicas distintas tipo tiempo.
      - Dos geodésicas distintas tipo espacio. Dibuje las geodésicas
        cualitativamente en el diagrama de Penrose.

4. **Resolviendo la singularidad de Schwarzschild.** En la solución de
   Schwarzschild aparece una singularidad al acercarse al radio de
   Schwarzschild; como es un efecto de coordenadas, en este ejercicio
   encontramos coordenadas en las que desaparece.

   1. Muestre que la métrica de Schwarzschild presenta una singularidad en $r =
      2GM$: $$\mathrm{d}s^2 = -\left(1 - \frac{2GM}{r}\right)\mathrm{d}t^2 + \left(1 - \frac{2GM}{r}\right)^{-1}\mathrm{d}r^2 + r^2 \mathrm{d}\Omega^2.$$
   2. Muestre que las "coordenadas de
      tortuga" $$r^* = r + 2GM\ln\left(\frac{r}{2GM} - 1\right)$$ llevan la
      métrica de Schwarzschild a la
      forma $$\mathrm{d}s^2 = \left(1 - \frac{2GM}{r}\right) (-\mathrm{d}t^2 + \mathrm{d}r^{*2}) + r^2 \mathrm{d}\Omega^2.$$
   3. Muestre que las coordenadas de Eddington-Finkelstein, combinaciones de
      $r^{\ast}$ y $t$, $$\tilde{u} = t + r^*,\quad \tilde{v} = t - r^*,$$
      reescriben la métrica
      como $$\mathrm{d}s^2 = \frac{1}{2}\left(1 - \frac{2GM}{r}\right) (\mathrm{d}\tilde{u}\, \mathrm{d}\tilde{v} + \mathrm{d}\tilde{v}\, \mathrm{d}\tilde{u}) + r^2 \mathrm{d}\Omega^2.$$
   4. Finalmente, para regularizar la métrica, introducimos las coordenadas de
      Kruskal-Szekeres: $$u' = e^{\tilde{u}/4GM},\quad v' = e^{-\tilde{v}/4GM},$$
      es
      decir, $$u' = \left(\frac{r}{2GM} - 1\right)^{1/2} e^{(r+t)/4GM},\quad v' = \left(\frac{r}{2GM} - 1\right)^{1/2} e^{(r-t)/4GM}.$$
      Muestre que en estas coordenadas la métrica se convierte
      en $$\mathrm{d}s^2 = -\frac{16G^3M^3}{r}e^{-r/2GM} (\mathrm{d}u'\, \mathrm{d}v' + \mathrm{d}v'\, \mathrm{d}u') + r^2 \mathrm{d}\Omega^2.$$

5. **Agujero negro de Reissner-Nordström.** En presencia de un campo
   electromagnético, una partícula de carga $e$ y masa $m$ obedece la versión
   relativista de la segunda ley de Newton, $f^\mu = ma^\mu$, o
   explícitamente: $$\frac{d^2 x^\mu}{d\tau^2} + \Gamma^\mu_{\rho\sigma} \frac{dx^\rho}{d\tau}\frac{dx^\sigma}{d\tau} = \frac{e}{m}F^\mu_\nu \frac{dx^\nu}{d\tau},$$
   donde $F_{\mu\nu}$ son las componentes del tensor de Maxwell, $F_{\mu\nu} =
   \partial_\mu A_\nu - \partial_\nu A_\mu$. Imagine que la partícula se mueve
   en un espacio-tiempo de
   Reissner-Nordström: $$g_{\mu\nu}\, \mathrm{d}x^\mu \mathrm{d}x^\nu = -\left(1 - \frac{r_s}{r} + \frac{r_Q^2}{r^2}\right)\mathrm{d}t^2 + \left(1 - \frac{r_s}{r} + \frac{r_Q^2}{r^2}\right)^{-1} \mathrm{d}r^2 + r^2[\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2],$$
   donde $r_s = 2GM$ y $r_Q^2 = Q^2G$, en unidades $c = 4\pi\varepsilon_0 = 1$.

   1. Muestre que la energía de la
      partícula, $$E = m\left(1 - \frac{2GM}{r} + \frac{Q^2G}{r^2}\right) \frac{dt}{d\tau} + \frac{eQ}{r},$$
      es una cantidad conservada.
   2. ¿Podrá un proceso tipo Penrose realizar trabajo para un agujero negro
      cargado? ¿Cuál es el cambio en la masa del agujero negro, $\delta M$, para
      el proceso físico máximo?

6. **Agujero negro BTZ.** Considere la métrica de un espacio-tiempo
   tridimensional $(2 +
   1)$: $$g_{\mu\nu}\, \mathrm{d}x^\mu \mathrm{d}x^\nu = -f(r)\mathrm{d}t^2 + \frac{1}{f(r)}\mathrm{d}r^2 + r^2\left(\mathrm{d}\varphi - \frac{r_+ r_-}{\ell r^2}\mathrm{d}t\right)^2,\quad f(r) = \frac{(r^2 - r_+^2)(r^2 - r_-^2)}{\ell^2 r^2}.$$

   1. Para una partícula de prueba en esta geometría, escriba explícitamente las
      dos cantidades conservadas asociadas a las simetrías de la métrica.
   2. Muestre que si $r_+ r_- \neq 0$, el agujero negro está rotando.
   3. Suponga que existe un observador que se mantiene a una distancia radial
      fija $r = R$. Muestre que por debajo de cierto radio es imposible
      mantenerse a un ángulo fijo: los observadores están forzados a rotar junto
      con el agujero negro.
