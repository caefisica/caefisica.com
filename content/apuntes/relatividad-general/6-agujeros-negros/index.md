---
title: "Agujeros negros"
description:
  "La solución de Schwarzschild y sus sistemas de coordenadas (Regge-Wheeler,
  Eddington-Finkelstein, Rindler y Kruskal), los campos escalares en esa
  geometría y los diagramas de Penrose."
lead:
  "La solución de Schwarzschild y sus sistemas de coordenadas (Regge-Wheeler,
  Eddington-Finkelstein, Rindler y Kruskal), los campos escalares en esa
  geometría y los diagramas de Penrose."
date: 2023-05-06T00:00:00
draft: false
weight: 60
contributors: ["richard-avalos"]
types: ["física"]
---

Una de las predicciones más importantes de la Relatividad General son los
agujeros negros (BH): regiones del espacio-tiempo de las que ni la luz puede
escapar (para observadores distantes). Usamos unidades con $c = 1$.

{{< img src="m87.png" alt="Imagen del agujero negro en el centro de la galaxia M87: un anillo brillante de emisión alrededor de una sombra oscura." caption="Agujero negro en M87. Imagen: Event Horizon Telescope Collaboration (CC BY 4.0)." class="mx-auto block w-2/3" >}}

Este capítulo trata el agujero negro de Schwarzschild. Los agujeros negros
cargados y rotantes, los teoremas y los procesos de extracción de energía están
en el [capítulo
siguiente]({{< relref "/apuntes/relatividad-general/6a-agujeros-negros-cargados-y-rotantes" >}}).

## Características

- **Escala:** desde unas pocas masas solares (agujeros negros estelares) hasta
  miles de millones (supermasivos).
- **Origen:** colapso gravitacional de una estrella cuyo remanente supera el
  límite de Tolman-Oppenheimer-Volkoff, $M \approx 2$--$3\,M_\odot$.
- **Matemática:** satisfacen las ecuaciones de Einstein y son buenos ejemplos de
  espacio-tiempos muy curvados, donde la compacidad $GM/R$ es del orden de 1.
- **Parámetros:** los agujeros negros astrofísicos se caracterizan por su masa
  $M$, su espín $J$ y su carga $Q$.

## El agujero negro de Schwarzschild

La métrica de un espacio-tiempo curvado por un objeto de masa $M$, estático y
sin carga, es

$$\mathrm{d}s^2 = -\left(1 - \frac{2GM}{r}\right)\mathrm{d}t^2 + \left(1 - \frac{2GM}{r}\right)^{-1}\mathrm{d}r^2 + r^2(\mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2).$$

Este espacio-tiempo tiene las siguientes propiedades:

- **Singularidad de curvatura:** solo en $r = 0$. En $r = 2GM$ la métrica es
  singular, pero es una singularidad de coordenadas, como veremos.
- **Curvatura:** $R_{\mu\nu} = 0$ y $R = 0$, pues es solución de las ecuaciones
  de Einstein en el vacío.
- **Escalar de Kretschmann:** $R^{\mu\nu\rho\sigma}R_{\mu\nu\rho\sigma} =
  \frac{48G^2M^2}{r^6}$, finito en $r = 2GM$ y divergente en $r = 0$.
- **Conos de luz:** "cerrados" en $r = 2GM$.
- **Horizonte de eventos:** el punto de no retorno, en el radio de Schwarzschild
  $r_s = 2GM$. Restituyendo $c$, $r_s = 2GM/c^2$, la escala a la que importan
  los efectos
  gravitacionales: $$r_{s,\oplus} = \frac{2GM_\oplus}{c^2} \approx 8{,}9\ \mathrm{mm},\quad r_{s,\odot} = \frac{2GM_\odot}{c^2} \approx 3\ \mathrm{km}.$$

Una distribución de masa con radio del orden del radio de Schwarzschild colapsa
y forma un agujero negro. Dos resultados fijan cuándo ocurre. El **límite de
Buchdahl** dice que una estrella estática de fluido, con densidad que no crece
hacia el exterior y en equilibrio según las ecuaciones de Einstein, tiene radio

$$R > \frac{9GM}{4},\quad\text{es decir}\quad M < \frac{4R}{9G},$$

de modo que no puede comprimirse hasta $R = 2GM$ sin colapsar. Además, por
encima del **límite de Tolman-Oppenheimer-Volkoff** ($M \approx 2$--$3\,M_\odot$
para una estrella de neutrones) ninguna presión conocida sostiene a la estrella,
y el colapso continúa hasta formar un agujero negro.

{{< svg src="conos-schwarzschild.typ" alt="Conos de luz en coordenadas de Schwarzschild: se estrechan cada vez más al acercarse al horizonte." caption="Conos de luz cerrándose para un observador distante." >}}

Los conos de luz satisfacen

$$\frac{dt}{dr} = \pm\left(1 - \frac{2GM}{r}\right)^{-1},\quad \frac{dt}{dr} \to \pm\infty\ \text{en } r = 2GM.$$

Sin embargo, en $r = 2GM$ ningún invariante del tensor de curvatura es singular.

**Solución: cambio de coordenadas.** Para demostrar que el espacio-tiempo de una
distribución de masa $M$, estática y sin carga, no es singular en $r = 2GM$,
buscamos nuevas coordenadas $\tilde{x}^j(x^i)$ en las que la métrica sea regular
allí. Los vectores base se transforman con la regla de la cadena:

$$\frac{\partial}{\partial x^i} = \frac{\partial \tilde{x}^j}{\partial x^i}\frac{\partial}{\partial \tilde{x}^j}.$$

Para resolver el problema de los conos de luz en la métrica de Schwarzschild
usamos varios cambios de coordenadas.

### Coordenadas de Regge-Wheeler

Se manda $r = 2GM$ a infinito con el cambio de variable

$$r^* = r + 2GM\ln\left(\frac{r}{2GM} - 1\right),$$

donde $r^{\ast}$ es la **coordenada tortuga**: cuando $r \to 2GM$, $r^{\ast} \to
-\infty$. En estas coordenadas los conos de luz tienen apertura constante:

{{< svg src="conos-tortuga.typ" alt="Conos de luz en coordenadas tortuga: ahora tienen apertura constante y el horizonte queda a distancia infinita." caption="Conos de luz en coordenadas tortuga." >}}

$$\frac{dt}{dr} = \pm\left(1 - \frac{2GM}{r}\right)^{-1},\quad \frac{dt}{dr^*} = \pm 1,\quad t = \pm r^* + C.$$

En estas coordenadas la métrica queda

$$\mathrm{d}s^2 = \left(1 - \frac{2GM}{r}\right) (-\mathrm{d}t^2 + \mathrm{d}r^{*2}) + r^2 \mathrm{d}\Omega^2.$$

Esta métrica no es singular en $r = 2GM$; sin embargo, el horizonte está en
$r^{\ast} = -\infty$. Para ver qué ocurre en la superficie $r = 2GM$ usamos otro
cambio de coordenadas.

### Coordenadas de Eddington-Finkelstein

Adaptamos las coordenadas a las geodésicas nulas con el cambio

$$v = t + r^*,\quad u = t - r^*.$$

Con estas coordenadas, la métrica queda

$$\mathrm{d}s^2 = -\left(1 - \frac{2GM}{r}\right)\mathrm{d}v^2 + (\mathrm{d}v\, \mathrm{d}r + \mathrm{d}r\, \mathrm{d}v) + r^2 \mathrm{d}\Omega^2.$$

Vemos que $g_{vv} = 0$ en $r = 2GM$; sin embargo, el tensor métrico no es
degenerado: $\det(g) = -r^4\sin^2\theta$.

Las geodésicas nulas entrantes tienen $v$ constante. Las salientes tienen $u$
constante, y de la definición de $r^{\ast}$ resulta

$$v = u + 2r^* = 2r + 4GM\ln\left|\frac{r}{2GM} - 1\right| + C.$$

La coordenada $r^{\ast}$ se extiende a ambos lados del horizonte de eventos:
toma valores en $(-\infty, +\infty)$ fuera del horizonte y en $(-\infty, 0)$
dentro de él, y la singularidad $r = 0$ está en $r^{\ast} = 0$. Resumiendo,

$$\begin{aligned} v &= 2r + 4GM\ln\left|\frac{r}{2GM} - 1\right| + C &&\text{(saliente)}, \\ v &= C &&\text{(entrante)}. \end{aligned}$$

{{< svg src="coordenadas-nulas.typ" alt="Cono de luz de un evento con las dos geodésicas nulas: la saliente y la entrante." caption="Geodésicas nulas entrante y saliente de un evento." >}}

Entonces los conos de luz en estas coordenadas son

$$\frac{dv}{dr} = \begin{cases} 0 & \text{(entrante)}, \\ 2\left(1 - \frac{2GM}{r}\right)^{-1} & \text{(saliente)}. \end{cases}$$

{{< svg src="conos-eddington-finkelstein.typ" alt="Conos de luz en coordenadas de Eddington-Finkelstein: se vuelcan hacia adentro y apuntan a la singularidad dentro del horizonte." caption="Conos de luz en coordenadas de Eddington-Finkelstein." >}}

Nótese que:

- No existe singularidad en $r = 2GM$.
- $\frac{dv}{dr}$ cambia de signo en $r < 2GM$.
- Todas las geodésicas tipo tiempo para $r < 2GM$ están "atrapadas" dentro del
  horizonte.

Para mostrar explícitamente que $r = 2GM$ define un agujero negro usamos el
diagrama de Finkelstein, definiendo $v = t + r^{\ast} = t^{\ast} + r$, es decir
$t^{\ast} = v - r$. Usando la definición de $v$:

$$t^* = \begin{cases} -r + C & \text{(entrante)}, \\ r + 4GM\ln\left|\frac{r}{2GM} - 1\right| + C & \text{(saliente)}. \end{cases}$$

{{< svg src="diagramas-finkelstein.typ" alt="Diagramas de Finkelstein: a la izquierda las geodésicas nulas entrantes y salientes con la coordenada t estrella igual a v menos r; a la derecha con u más r." caption="Diagramas de Finkelstein para $t^{\ast} = v - r$ (A) y $t^{\ast} = u + r$ (B)." >}}

La inversión temporal $t \to -t$ lleva $v$ en $-u$ y da la elección $t^{\ast} =
u + r$. Con $u = t - r^{\ast}$, la métrica queda

$$\mathrm{d}s^2 = -\left(1 - \frac{2GM}{r}\right)\mathrm{d}u^2 - 2\,\mathrm{d}u\, \mathrm{d}r + r^2 \mathrm{d}\Omega^2.$$

En estas coordenadas el pasado de los conos de luz consigue "salir" del
horizonte de eventos: se dice que describen un **agujero blanco**, un agujero
negro con el tiempo invertido (las ecuaciones de Einstein son invariantes bajo
$t \to -t$).

Sin embargo, estas coordenadas tienen problemas:

- Sobre las geodésicas salientes, $v \to -\infty$ cuando $r \to 2GM$: las
  coordenadas $(v, r)$ cubren bien el horizonte futuro, pero no el pasado.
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

{{< svg src="cuña-rindler.typ" alt="La cuña de Rindler dentro del espacio-tiempo de Minkowski: el cuadrante acotado por las líneas nulas T igual a más X y T igual a menos X." caption="Espacio-tiempo cubierto por la métrica de Rindler." >}}

Para $t \to \pm\infty$ y $\rho \to 0$, el horizonte de eventos es una superficie
nula.

**Comentario.** En general, como ocurre con observadores acelerados, no todos
los cambios de variables cubren todo el espacio-tiempo. Para el espacio-tiempo
de Schwarzschild, las coordenadas de Kruskal resuelven este problema.

### Coordenadas de Kruskal

La idea es usar las coordenadas nulas $u, v$ para la métrica de Schwarzschild:

$$\begin{aligned} \mathrm{d}s^2 &= \left(1 - \frac{2GM}{r}\right) (-\mathrm{d}t^2 + \mathrm{d}r^{*2}) + r^2 \mathrm{d}\Omega^2 \\ &= -\left(1 - \frac{2GM}{r}\right) \mathrm{d}u\, \mathrm{d}v + r^2 \mathrm{d}\Omega^2, \end{aligned}$$

donde $u = t - r^{\ast}$, $v = t + r^{\ast}$ y $r^2$ es función de $v - u$. El
sistema de coordenadas de Kruskal se define con los cambios de variable

$$U = -e^{-u/4GM},\quad V = e^{v/4GM}.$$

El exterior del agujero negro corresponde a $U < 0$ y $V > 0$. Se cumple

$$UV = -e^{r^*/2GM},\quad \frac{U}{V} = -e^{-t/2GM}.$$

Por lo tanto, la métrica es

$$\mathrm{d}s^2 = -\frac{32(GM)^3}{r}e^{-r/2GM}\, \mathrm{d}U\, \mathrm{d}V + r^2 \mathrm{d}\Omega^2.$$

Notamos que:

- La métrica de Schwarzschild exterior está cubierta por la región $U < 0$ y $V
  > 0$.
- $U$ y $V$ son coordenadas nulas: los vectores $\partial_U$ y $\partial_V$ son
  nulos.
- Se puede pasar a un sistema con una coordenada tipo tiempo y otra tipo
  espacio: $$\begin{aligned} T &= \frac{1}{2}(V + U) = \left(\frac{r}{2GM} - 1\right)^{1/2} e^{r/4GM} \sinh\left(\frac{t}{4GM}\right), \\ X &= \frac{1}{2}(V - U) = \left(\frac{r}{2GM} - 1\right)^{1/2} e^{r/4GM} \cosh\left(\frac{t}{4GM}\right), \end{aligned}$$
  con lo que la métrica
  queda $$\mathrm{d}s^2 = \frac{32(GM)^3}{r}e^{-r/2GM} (-\mathrm{d}T^2 + \mathrm{d}X^2) + r^2 \mathrm{d}\Omega^2,$$
  donde $r$ es función implícita de $T$ y $X$
  mediante $$T^2 - X^2 = \left(1 - \frac{r}{2GM}\right)e^{r/2GM}.$$
- Las geodésicas nulas radiales satisfacen $T = \pm X + C$.
- El horizonte de eventos ($r = 2GM$) está en la hipersuperficie $T = \pm X$,
  que es una superficie nula.
- El espacio-tiempo es similar al de Rindler, pues $T/X =
  \tanh\left(\frac{t}{4GM}\right)$ para $t \to \pm\infty$, $r \to 2GM$.

### Diagrama de Kruskal

{{< svg src="diagrama-kruskal.typ" alt="Diagrama de Kruskal: las cuatro regiones del espacio-tiempo de Schwarzschild, con el horizonte en las diagonales y las singularidades como hipérbolas." caption="Diagrama de Kruskal para el agujero negro de Schwarzschild." >}}

En este diagrama:

- $r = 2GM$, es decir $T = \pm X$, corresponde a $UV = 0$.
- La superficie $T = X$ es el horizonte del agujero negro.
- La superficie $T = -X$ es el horizonte del agujero blanco.
- La región I es el espacio-tiempo fuera del agujero negro, con $r \in (2GM,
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

## Campos escalares en la geometría de Schwarzschild

La acción de un campo escalar libre sin masa es

$$S[\varphi] = -\frac{1}{2}\int \mathrm{d}^4 x\, \sqrt{-g}\, g^{\alpha\beta}\, \partial_\alpha \varphi\, \partial_\beta \varphi.$$

Usando las coordenadas tortuga:

$$S[\varphi] = \frac{1}{2}\int \mathrm{d}t\, \mathrm{d}r^*\, \mathrm{d}\Omega \left[(r\partial_t\varphi)^2 - (r\partial_{r^*}\varphi)^2 + f(r)\, \varphi\, \square_{S^2} \varphi\right],$$

donde $f(r) = 1 - \frac{2GM}{r}$, $\mathrm{d}\Omega = \sin\theta\,
\mathrm{d}\theta\, \mathrm{d}\varphi$ y $\square_{S^2}$ es el laplaciano en la
2-esfera.

Usando la expansión en armónicos esféricos del campo escalar

$$\varphi = \frac{1}{r}\sum_{l,m} \psi_{lm}(t, r^*)\, Y_{lm}(\theta, \varphi),$$

y las identidades

$$\begin{aligned} \square_{S^2} Y_{lm} &= -l(l+1)Y_{lm} &&\text{(armónicos esféricos)}, \\ r\partial_{r^*}(\psi_{lm}/r) &= \partial_{r^*}\psi_{lm} - r^{-1}f(r)\psi_{lm}, \end{aligned}$$

encontramos la ecuación de movimiento

$$(\partial_t^2 - \partial_{r^*}^2)\psi_{lm} + V_e(r^*)\psi_{lm} = 0,$$

donde $V_e$ es el potencial para el campo escalar $\varphi$:

$$V_e(r^*) = \left(1 - \frac{2GM}{r}\right) \left(\frac{l(l+1)}{r^2} + \frac{2GM}{r^3}\right).$$

Para modos de la forma $\psi_{lm}(t, r^{\ast}) = e^{-i\omega t}\psi(r^{\ast})$
obtenemos

$$-\partial_{r^*}^2 \psi + V_e(r^*)\psi = \omega^2 \psi,$$

una ecuación de tipo Schrödinger. Esta ecuación, junto con sus equivalentes para
campos vectoriales y tensoriales, se conoce como las ecuaciones de
Regge-Wheeler-Zerilli.

{{< svg src="potencial-regge-wheeler.typ" alt="El potencial de Regge-Wheeler en función de r para l igual a 1, 2 y 3: una barrera que decae a cero en el horizonte y en el infinito." caption="Potencial de Regge-Wheeler para un campo escalar en la métrica de Schwarzschild." >}}

## Diagramas de Penrose

Son representaciones compactas de espacios-tiempos.

### Minkowski en 2D

El espacio-tiempo de Minkowski se representa de forma conforme introduciendo las
coordenadas nulas

$$u = t - x,\quad v = t + x,\quad x \in (-\infty, +\infty).$$

La métrica se reduce a $\mathrm{d}s^2 = -\mathrm{d}u\, \mathrm{d}v$, con $u, v
\in (-\infty, +\infty)$. Para mapearla a un espacio finito usamos

$$u = \tan\bar{u},\quad v = \tan\bar{v},\quad \bar{u}, \bar{v} \in \left(-\frac{\pi}{2}, \frac{\pi}{2}\right),$$

en estas coordenadas

$$\mathrm{d}s^2 = -\frac{1}{\cos^2\bar{u}\, \cos^2\bar{v}}\, \mathrm{d}\bar{u}\, \mathrm{d}\bar{v},$$

y notamos que los conos de luz se mantienen: $\cos^2\bar{u}\cos^2\bar{v}$ es un
factor conforme. Para Minkowski tenemos:

{{< svg src="penrose-minkowski-2d.typ" alt="Diagrama de Penrose del espacio-tiempo de Minkowski bidimensional: un rombo con el infinito temporal, espacial y nulo marcados." caption="Diagrama de Penrose para el espacio-tiempo de Minkowski en 2D." >}}

En este diagrama:

- $i^\pm$: las geodésicas tipo tiempo comienzan en $i^-$ ($\bar{u}, \bar{v} =
  (-\pi/2, -\pi/2)$) y terminan en $i^+$ ($\bar{u}, \bar{v} = (\pi/2, \pi/2)$).
  Estos puntos son el infinito temporal pasado y futuro.
- $i^0$: todas las geodésicas tipo espacio comienzan y terminan en este punto,
  el infinito espacial: $\bar{u}, \bar{v} = (-\pi/2, \pi/2)$ para $+\infty$ y
  $(\pi/2, -\pi/2)$ para $-\infty$.
- $\mathscr{I}^\pm$: todas las geodésicas nulas comienzan en $\mathscr{I}^-$ y
  terminan en $\mathscr{I}^+$: el infinito nulo pasado y futuro.

### Minkowski en 4D

En $3 + 1$ dimensiones tenemos

$$\mathrm{d}s^2 = -\mathrm{d}t^2 + \mathrm{d}r^2 + r^2 \mathrm{d}\Omega^2.$$

En coordenadas nulas, $u = t - r$, $v = t + r$, la métrica queda

$$\mathrm{d}s^2 = -\mathrm{d}u\, \mathrm{d}v + \frac{1}{4}(v - u)^2 \mathrm{d}\Omega^2,$$

y con el mismo mapeo que en $1 + 1$ dimensiones:

$$\mathrm{d}s^2 = \underbrace{\frac{1}{4\cos^2\bar{u}\, \cos^2\bar{v}}}_{\text{factor conforme}} \underbrace{\left(-4\, \mathrm{d}\bar{u}\, \mathrm{d}\bar{v} + \sin^2(\bar{u} - \bar{v})\, \mathrm{d}\Omega^2\right)}_{\mathrm{d}s'^2}.$$

Analizamos $\mathrm{d}s'^2$, equivalente a $\mathrm{d}s^2 = 0$ en el sentido
conforme. Como $r > 0$ (en el caso 2D, $x$ no tenía por qué serlo):

$$v - u = 2r \quad\Rightarrow\quad v > u,$$

lo que limita los valores de $\bar{u}$ y $\bar{v}$:

$$-\frac{\pi}{2} \leq \bar{u} \leq \bar{v} \leq \frac{\pi}{2}.$$

{{< svg src="penrose-minkowski.typ" alt="Diagrama de Penrose del espacio-tiempo de Minkowski en cuatro dimensiones: un triángulo donde los rayos de luz se reflejan en r igual a cero." caption="Diagrama de Penrose para Minkowski en 3 + 1." >}}

En $r = 0$, los rayos de luz entrantes se reflejan y salen hacia
$\mathscr{I}^+$; esto ocurre por la restricción $r \geq 0$.

### Schwarzschild

Usamos las coordenadas de Kruskal:

$$\mathrm{d}s^2 = -\frac{32(GM)^3}{r}e^{-r/2GM}\, \mathrm{d}U\, \mathrm{d}V + r^2 \mathrm{d}\Omega^2.$$

Definimos la transformación

$$U = \tan\bar{U},\quad V = \tan\bar{V},\quad \bar{U}, \bar{V} \in \left(-\frac{\pi}{2}, \frac{\pi}{2}\right),$$

con lo que la métrica se transforma en

$$\mathrm{d}s^2 = \frac{1}{\cos^2\bar{U}\, \cos^2\bar{V}} \left[-\frac{32(GM)^3}{r}e^{-r/2GM}\, \mathrm{d}\bar{U}\, \mathrm{d}\bar{V} + r^2\cos^2\bar{U}\cos^2\bar{V}\, \mathrm{d}\Omega^2\right].$$

La singularidad $r = 0$, es decir $UV = 1$, está en

$$\tan\bar{U}\tan\bar{V} = 1 \quad\Rightarrow\quad \cos(\bar{U} + \bar{V}) = 0 \quad\Rightarrow\quad \bar{U} + \bar{V} = \pm\frac{\pi}{2}.$$

{{< svg src="penrose-schwarzschild.typ" alt="Diagrama de Penrose del agujero negro de Schwarzschild: un rombo cortado arriba y abajo por las singularidades, con el exterior a los lados." caption="Diagrama de Penrose para el agujero negro de Schwarzschild." >}}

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

2. **Diagrama de Carter-Penrose.** Considere el espacio de Minkowski de cuatro
   dimensiones en coordenadas
   polares: $$\mathrm{d}s^2 = -\mathrm{d}t^2 + \mathrm{d}r^2 + r^2\mathrm{d}\Omega_2^2,\quad \mathrm{d}\Omega_2^2 = \mathrm{d}\theta^2 + \sin^2\theta\, \mathrm{d}\varphi^2.$$

   1. Demuestre que el cambio de
      coordenadas $$r + t = \tan\left(\frac{R + T}{2}\right),\quad r - t = \tan\left(\frac{R - T}{2}\right)$$
      da como resultado la
      métrica $$\mathrm{d}s^2 = f(T, R)\left(-\mathrm{d}T^2 + \mathrm{d}R^2 + \sin^2 R\, \mathrm{d}\Omega_2^2\right),$$
      y determine la función $f(T, R)$.
   2. Indique los rangos de coordenadas para $T$ y $R$ en los cuales el espacio
      de Minkowski queda cubierto una vez en las nuevas coordenadas.
   3. Dibuje el diagrama de Carter-Penrose e identifique $i^\pm$, $i^0$,
      $\mathscr{I}^\pm$.
   4. Proporcione la parametrización de las siguientes geodésicas que pasan por
      el origen $R = 0$:
      - Rayos de luz.
      - Dos geodésicas distintas tipo tiempo.
      - Dos geodésicas distintas tipo espacio.
   5. Dibuje las geodésicas del inciso anterior cualitativamente en el diagrama
      de Penrose.

3. **Resolviendo la singularidad de Schwarzschild.** En la métrica de
   Schwarzschild, la componente $g_{rr}$ diverge al acercarse al radio de
   Schwarzschild; como es un efecto de coordenadas, en este problema usted
   encontrará coordenadas en las que desaparece.

   1. Para la métrica de
      Schwarzschild, $$\mathrm{d}s^2 = -\left(1 - \frac{2GM}{r}\right)\mathrm{d}t^2 + \left(1 - \frac{2GM}{r}\right)^{-1}\mathrm{d}r^2 + r^2 \mathrm{d}\Omega^2,$$
      muestre que $g_{rr}$ diverge en $r = 2GM$, y que el escalar de Kretschmann
      $48G^2M^2/r^6$ es finito allí. Concluya que la singularidad en $r = 2GM$
      es de coordenadas.
   2. Muestre que las "coordenadas de
      tortuga" $$r^* = r + 2GM\ln\left(\frac{r}{2GM} - 1\right)$$ llevan la
      métrica de Schwarzschild a la
      forma $$\mathrm{d}s^2 = \left(1 - \frac{2GM}{r}\right) (-\mathrm{d}t^2 + \mathrm{d}r^{*2}) + r^2 \mathrm{d}\Omega^2.$$
   3. Muestre que las coordenadas de Eddington-Finkelstein, combinaciones de
      $r^{\ast}$ y $t$, $$u = t - r^*,\quad v = t + r^*,$$ reescriben la métrica
      como $$\mathrm{d}s^2 = -\frac{1}{2}\left(1 - \frac{2GM}{r}\right) (\mathrm{d}u\, \mathrm{d}v + \mathrm{d}v\, \mathrm{d}u) + r^2 \mathrm{d}\Omega^2.$$
   4. Finalmente, para regularizar la métrica, introduzca las coordenadas de
      Kruskal-Szekeres: $$U = -e^{-u/4GM},\quad V = e^{v/4GM},$$ es
      decir, $$U = -\left(\frac{r}{2GM} - 1\right)^{1/2} e^{(r-t)/4GM},\quad V = \left(\frac{r}{2GM} - 1\right)^{1/2} e^{(r+t)/4GM}.$$
      Muestre que en estas coordenadas la métrica se convierte
      en $$\mathrm{d}s^2 = -\frac{16G^3M^3}{r}e^{-r/2GM} (\mathrm{d}U\, \mathrm{d}V + \mathrm{d}V\, \mathrm{d}U) + r^2 \mathrm{d}\Omega^2.$$
