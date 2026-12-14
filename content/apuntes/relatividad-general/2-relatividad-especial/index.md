---
title: "Principio de equivalencia y relatividad especial"
description:
  "El problema de la gravedad newtoniana, los principios de equivalencia, el
  grupo de Lorentz y la dinámica relativista."
lead:
  "El problema de la gravedad newtoniana, los principios de equivalencia, el
  grupo de Lorentz y la dinámica relativista."
date: 2023-05-06T00:00:00
draft: false
weight: 20
contributors: ["richard-avalos"]
types: ["física"]
---

Para las transformaciones de Galileo y los postulados de Einstein, véase el
[capítulo de
fundamentos]({{< relref "/apuntes/relatividad-especial/1-fundamentos" >}}) del
curso de relatividad especial.

## El problema de la gravedad newtoniana

En mecánica clásica, el potencial gravitacional de una distribución de materia
$\rho(\vec{x}, t)$ viene dado por la ecuación de Poisson:

$$\nabla^2 \Phi(\vec{x}, t) = -4\pi G \rho(\vec{x}, t) \quad\Rightarrow\quad \Phi(\vec{x}, t) = -G \int \mathrm{d}^3 x'\, \frac{\rho(\vec{x}', t)}{|\vec{x} - \vec{x}'|}.$$

Sin embargo, $\Phi(\vec{x}, t)$ no puede cambiar instantáneamente ante cambios
en la distribución de materia $\rho(\vec{x}, t)$. En electromagnetismo tenemos
un problema similar:

$$\nabla^2 \Phi = -\frac{\rho(\vec{x}, t)}{\varepsilon_0} \quad\Rightarrow\quad \Phi(\vec{x}, t) = \frac{1}{4\pi\varepsilon_0} \int \mathrm{d}^3 x'\, \frac{\rho(\vec{x}', t)}{|\vec{x} - \vec{x}'|}.$$

La solución consiste en encontrar ecuaciones covariantes, consistentes para
diferentes observadores. Como referencia sirven las ecuaciones de Maxwell:

$$\begin{aligned} \partial_\nu F^{\mu\nu} &= J^\mu \\ \partial_\nu{}^{*}F^{\mu\nu} &= 0 \end{aligned}$$

con $A^\mu = (\varphi, \vec{A})$, $J^\mu = (\rho, \vec{J})$ y $F_{\mu\nu} =
\partial_\mu A_\nu - \partial_\nu A_\mu$, y donde ${}^{\ast}F_{\mu\nu}$ es el
dual de Hodge de $F_{\mu\nu}$ (es decir, ${}^{\ast}F_{\mu\nu} =
\tfrac{1}{2}\epsilon_{\mu\nu}{}^{\lambda\theta} F_{\lambda\theta}$). Estas
ecuaciones son invariantes bajo transformaciones de Lorentz y, cambiando
$\partial_\mu \to \nabla_\mu$, son covariantes. La Relatividad General plantea
ecuaciones covariantes bajo difeomorfismos para la gravedad.

## Principio de equivalencia

Existen tres formas del principio de equivalencia en Relatividad General.

**Definición (principio de equivalencia débil, galileano).**

- La masa inercial es igual a la masa gravitacional.
- Un observador en caída libre no medirá ningún campo gravitacional.

{{< svg src="equivalencia-debil.typ" alt="Dos masas, M y m, dentro de una cabina: en reposo sobre la Tierra con campo g, y acelerada en el espacio vacío con aceleración a; en ambos casos caen igual." caption="Una cabina en reposo sobre la Tierra y otra acelerada en el espacio vacío: dos cuerpos de masas distintas M y m caen del mismo modo en las dos." >}}

**Definición (principio de equivalencia de Einstein).**

- Ningún experimento puede distinguir entre un campo gravitacional uniforme y
  una aceleración constante (la figura anterior ilustra el caso mecánico).
- Localmente es posible encontrar un sistema de coordenadas inercial.
- En una región suficientemente pequeña, las leyes de la naturaleza toman la
  misma forma que en un sistema de coordenadas no acelerado.

{{< svg src="equivalencia-einstein.typ" alt="Dos cuerpos en caída libre hacia la Tierra convergen hacia su centro; en el sistema en caída libre solo queda esa pequeña aproximación mutua." caption="Dos cuerpos en caída libre hacia el centro de la Tierra y, a la derecha, el sistema en caída libre donde solo se aprecia su pequeña aproximación mutua." >}}

**Definición (principio de equivalencia fuerte).**

- La dinámica interna de un sistema gravitacional no puede ser alterada por
  campos gravitacionales externos, más allá de los efectos de marea (existen
  teorías que violan esto: Brans-Dicke, MOND, etc.).
- Todas las leyes de la naturaleza son las mismas en un campo gravitacional
  uniforme y en el sistema de referencia acelerado equivalente.
- $G$ es una constante en el tiempo.

## Relatividad especial

**Definición (postulados de la relatividad especial).**

1. Las leyes de la naturaleza son las mismas en todos los sistemas inerciales.
2. La velocidad de la luz es constante en todos los sistemas inerciales.

(Véase también los [postulados de la relatividad
especial]({{< relref "/apuntes/relatividad-especial/1-fundamentos#postulados-de-la-relatividad" >}})
en los apuntes de relatividad especial.)

Para una variedad equipada con una métrica $g_{\mu\nu}$, las distancias
$\mathrm{d}\tau$ vienen dadas por $\mathrm{d}\tau^2 = -g_{\mu\nu}\,
\mathrm{d}x^\mu \mathrm{d}x^\nu$. Por el principio de equivalencia de Einstein,
localmente una variedad diferenciable con métrica $g_{\mu\nu}$ puede aproximarse
por

$$g_{\mu\nu} \approx \eta_{\mu\nu}$$

en una vecindad suficientemente pequeña. Esta métrica $\eta_{\mu\nu}$ (llamada
de Minkowski, de signatura pseudoriemanniana) permite definir el tiempo propio
$\mathrm{d}\tau$. Usando el primer postulado, para dos observadores en $x^\mu$ y
$x^{\mu'}$ el elemento de línea es

$$\mathrm{d}\tau^2 = -\mathrm{d}t^2 + \mathrm{d}\vec{x}^2 = -\mathrm{d}t'^2 + \mathrm{d}\vec{x}'^2.$$

Las transformaciones más generales que dejan invariante $\mathrm{d}\tau$ vienen
dadas por el grupo $O(1,3)$.

## Transformaciones de Lorentz

Como vimos, $\mathrm{d}\tau^2$ es invariante bajo $O(1,3)$, el grupo de Lorentz
(en general el grupo de Lorentz puede ser homogéneo, si solo se incluye
$\Lambda^\mu_\nu$ al transformar $x^\mu$, o inhomogéneo: $x^\mu \to x'^\mu =
\Lambda^\mu_\nu x^\nu + a^\mu$, el grupo de Poincaré), del cual derivamos las
transformaciones de Lorentz $\Lambda^\mu_\nu$. Para las coordenadas $x^\mu$:

$$x^\mu \to x'^\mu = \Lambda^\mu_\nu x^\nu.$$

Esta transformación preserva la norma de $x^\mu$ en la variedad con métrica
$\eta_{\mu\nu} = \operatorname{diag}(-1, 1, 1, 1)$, esto es:

$$\Lambda^\mu_\rho\, \eta^{\rho\theta}\, \Lambda^\nu_\theta = \eta^{\mu\nu},$$

o, en forma matricial, $\Lambda\,\eta\,\Lambda^{\mathsf{T}} = \eta$.

Las transformaciones $\Lambda^\mu_\rho$ más generales que satisfacen la ecuación
anterior vienen dadas por la matriz

$$\Lambda^\mu_\nu = \begin{pmatrix} \gamma & -\gamma\beta_x & -\gamma\beta_y & -\gamma\beta_z \\ -\gamma\beta_x & 1 + (\gamma-1)\hat{\beta}_x^2 & (\gamma-1)\hat{\beta}_y\hat{\beta}_x & (\gamma-1)\hat{\beta}_z\hat{\beta}_x \\ -\gamma\beta_y & (\gamma-1)\hat{\beta}_x\hat{\beta}_y & 1 + (\gamma-1)\hat{\beta}_y^2 & (\gamma-1)\hat{\beta}_z\hat{\beta}_y \\ -\gamma\beta_z & (\gamma-1)\hat{\beta}_x\hat{\beta}_z & (\gamma-1)\hat{\beta}_y\hat{\beta}_z & 1 + (\gamma-1)\hat{\beta}_z^2 \end{pmatrix},$$

donde $\vec{\beta} = \vec{v}$ (con $c = 1$), $\gamma = 1/\sqrt{1 - \beta^2}$ y
$\hat{\beta}_i = \beta_i/\beta$, $i = x, y, z$.

De la condición equivalente $\Lambda^{\mathsf{T}}\eta\,\Lambda = \eta$ se tiene
que

$$(\Lambda^0_0)^2 = 1 + \sum_{i=1}^3 (\Lambda^i_0)^2 \geq 1,$$

y $(\det\Lambda)^2 = 1$, de donde las transformaciones de Lorentz se dividen en
cuatro componentes:

| Nombre                | $\det\Lambda$ | $\Lambda^0_0$ | Notación           |
| --------------------- | ------------- | ------------- | ------------------ |
| Propia ortócrona      | $+1$          | $>0$          | $L_+^{\uparrow}$   |
| Propia no ortócrona   | $+1$          | $<0$          | $L_+^{\downarrow}$ |
| Impropia ortócrona    | $-1$          | $>0$          | $L_-^{\uparrow}$   |
| Impropia no ortócrona | $-1$          | $<0$          | $L_-^{\downarrow}$ |

Bajo paridad $\mathbb{P}$ ($\vec{x} \to -\vec{x}$) e inversión temporal ($t \to
-t$) podemos mapear cualquier componente a una transformación propia ortócrona
(que preserva la dirección del tiempo):

{{< svg src="componentes-lorentz.typ" alt="Las cuatro componentes del grupo de Lorentz como regiones separadas, conectadas por las operaciones de paridad e inversión temporal." caption="Las cuatro componentes del grupo de Lorentz y las operaciones de paridad e inversión temporal que las conectan." >}}

**Teorema.** Toda transformación del grupo de Lorentz restringido
$L_+^{\uparrow}$ puede escribirse como una rotación propia y un impulso
(_boost_).

_Demostración._ Escribiendo $\delta\Lambda^\mu_\nu$ en función de sus
generadores:

$$\delta\Lambda^\mu_\nu = -\frac{i}{2}\theta^{\alpha\beta} (M_{\alpha\beta})^\mu_\nu,$$

donde $(M_{\alpha\beta})^\mu_\nu = i(\delta^\mu_\alpha g_{\beta\nu} -
\delta^\mu_\beta g_{\alpha\nu})$. El tensor $\theta^{\alpha\beta}$ es
antisimétrico, con 6 componentes independientes (3 ángulos de Euler y 3
parámetros de impulso). Escribiendo $M_{\mu\nu}$ por componentes es fácil ver
que

$$\begin{aligned} M_{ij} &= \varepsilon_{ijk} J_k &&\text{(3 componentes)}, \\ M_{0i} &= K_i &&\text{(3 componentes)}. \end{aligned}$$

Definiendo $J_k = \frac{1}{2}\varepsilon_{klm} M^{lm}$, usando el álgebra de Lie
de $SO(1,3)$ se prueba que los $J_k$ son los generadores de $SO(3)$:

$$[M_{\mu\nu}, M_{\rho\theta}] = i\, g_{\nu\rho} M_{\mu\theta} - i\, g_{\mu\rho} M_{\nu\theta} - i\, g_{\nu\theta} M_{\mu\rho} + i\, g_{\mu\theta} M_{\nu\rho},$$

de donde $[J_k, J_l] = i\, \varepsilon_{klm} J_m$ para $k, l, m = 1,2,3$.

Los $K_i$ son los generadores de los impulsos (de hecho, una combinación de
impulsos puede producir una rotación: $[K_l, K_m] = -i\,\varepsilon_{lmn} J_n$).
Por lo tanto, las transformaciones de Lorentz de $L_+^{\uparrow}$ se escriben
como

$$\Lambda_+^{\uparrow} = e^{-i(\theta_i J_i + w_i K_i)}.$$

Por ejemplo, un impulso en la dirección $x$ produce la transformación

$$\begin{aligned} t' &= t\cosh w - x\sinh w, \\ x' &= -t\sinh w + x\cosh w. \end{aligned}$$

Si $w = \tanh^{-1}(v)$, recuperamos

$$\begin{aligned} t' &= \gamma(t - vx), \\ x' &= \gamma(x - vt), \end{aligned}$$

con $\gamma = 1/\sqrt{1 - v^2}$. De aquí se siguen consecuencias como la
dilatación del tiempo y la contracción de la longitud.

## Diagramas de espacio-tiempo

Sirven para representar una porción del espacio de Minkowski, marcando puntos
del espacio-tiempo con intervalo de tipo espacio, de tipo luz (nulo) o de tipo
tiempo.

**Definición (tiempo propio).** Es el tiempo que mide un observador que viaja en
una trayectoria recta (en Minkowski) entre dos eventos. Como las partículas
masivas siguen trayectorias tipo tiempo,

$$\Delta\tau = \sqrt{-\eta_{\mu\nu}\, \Delta x^\mu \Delta x^\nu}.$$

{{< svg src="cono-de-luz.typ" alt="Cono de luz de un evento p con tres vectores: uno de tipo tiempo dentro del cono, uno nulo sobre el cono y uno de tipo espacio fuera de él." caption="Cono de luz de un evento p y vectores de tipo tiempo, nulo y espacio." >}}

**Ejemplo (paradoja de los gemelos).** Alice y Bob son dos observadores en dos
trayectorias diferentes; el tiempo propio que cada uno mide es distinto. Alice
permanece en reposo y Bob viaja con velocidad $v$ de $A$ a $B'$ y regresa a $C$.
Sea $\Delta\tau$ el tiempo propio de Alice entre $A$ y $C$.

{{< svg src="paradoja-gemelos.typ" alt="Diagrama de la paradoja de los gemelos: la línea de mundo recta del observador en reposo frente a la trayectoria quebrada del viajero entre los mismos eventos." caption="Diagrama de espacio-tiempo: Alice permanece en reposo de A a C y Bob viaja de A a B′ y vuelve a C." >}}

$$\Delta\tau^{\text{Bob}}_{AB'C} = \sqrt{1 - v^2}\, \Delta\tau < \Delta\tau = \Delta\tau^{\text{Alice}}_{AC}.$$

Nótese que esto es posible porque la geometría del problema no es euclidiana.

Propiedades de los diagramas de espacio-tiempo:

- Ninguna trayectoria física puede ser de tipo espacio: violaría el segundo
  postulado.
- Los diagramas de espacio-tiempo esbozan eventos causalmente conectados.
- Como $c$ es constante entre sistemas de referencia, los ángulos relativos
  entre ejes de coordenadas cambian con la velocidad.

{{< svg src="ejes-v-negativa.typ" alt="Ejes de coordenadas de un observador con velocidad negativa: el eje temporal se inclina a la izquierda y el espacial hacia abajo." caption="Ejes de S′ para v = −0,51c." >}}
{{< svg src="ejes-v-048.typ" alt="Ejes de coordenadas de un observador con velocidad 0,48: ambos ejes se inclinan hacia la línea de luz." caption="Ejes de S′ para v = 0,48c." >}}
{{< svg src="ejes-v-081.typ" alt="Ejes de coordenadas de un observador con velocidad 0,81: los ejes se cierran aún más sobre la línea de luz." caption="Ejes de S′ para v = 0,81c." >}}

### Cuadrivectores

Un **cuadrivector** es una cantidad que transforma como

$$V^\alpha \to V^{\alpha'} = \Lambda^{\alpha'}_\beta V^\beta,\quad \alpha = 0, 1, 2, 3,$$

cuando el sistema de coordenadas transforma como $x^\alpha \to x^{\alpha'} =
\Lambda^{\alpha'}_\beta x^\beta$. Al vector $V^\alpha$ se le llama cuadrivector
**contravariante**, para distinguirlo del cuadrivector **covariante**, que bajo
transformaciones de Lorentz viene dado por

$$U_\alpha \to U_{\alpha'} = \Lambda_{\alpha'}^\beta U_\beta,$$

donde $\Lambda_{\alpha'}^\beta$ es la transformación inversa de Lorentz, tal que

$$\Lambda_{\alpha'}^\beta \Lambda_\gamma^{\alpha'} = \delta_\gamma^\beta = \begin{cases} 1 & \beta = \gamma, \\ 0 & \beta \neq \gamma. \end{cases}$$

Se sigue que el producto de un vector contravariante con uno covariante es
invariante de Lorentz:

$$\begin{aligned} U_{\alpha'} V^{\alpha'} &= \Lambda_{\alpha'}^\beta U_\beta\, \Lambda_\gamma^{\alpha'} V^\gamma = (\Lambda_{\alpha'}^\beta \Lambda_\gamma^{\alpha'})\, U_\beta V^\gamma \\ &= \delta_\gamma^\beta U_\beta V^\gamma = U_\beta V^\beta. \end{aligned}$$

Nótese que el producto anterior puede escribirse

$$U_\beta V^\beta = (\eta_{\beta\gamma} U^\gamma) (\eta^{\beta\theta} V_\theta),$$

lo que permite asignar un vector contravariante a cada covariante y viceversa:

$$\begin{aligned} V_\alpha &= \eta_{\alpha\beta} V^\beta &&\text{(bajar índices)}, \\ U^\alpha &= \eta^{\alpha\beta} U_\beta &&\text{(subir índices)}. \end{aligned}$$

El operador gradiente transforma, bajo Lorentz, mediante la regla de la cadena:

$$\partial_{\alpha'} = \frac{\partial}{\partial x^{\alpha'}} = \frac{\partial x^\beta}{\partial x^{\alpha'}}\, \partial_\beta.$$

Invirtiendo la transformación de $x'$ con $\Lambda^{-1}$, es decir $x^\beta =
\Lambda_{\alpha'}^\beta x^{\alpha'}$, la derivada transforma como

$$\partial_{\alpha'} = \Lambda_{\alpha'}^\beta \partial_\beta,\quad \text{donde } \partial_{\alpha'} = \frac{\partial}{\partial x^{\alpha'}}.$$

Siguiendo estas reglas es fácil ver que la divergencia cuadridimensional
$\partial_\mu V^\mu$ y el d'alembertiano $\Box = \partial_\mu \partial^\mu$ son
invariantes.

De forma análoga, un tensor de tipo $(m, n)$ transforma con $m$ transformaciones
de Lorentz (una por índice contravariante) y $n$ transformaciones inversas (una
por índice covariante):

$$T^{\mu'_1 \mu'_2 \cdots \mu'_m}_{\nu'_1 \nu'_2 \cdots \nu'_n} = \underbrace{\bigl(\Lambda^{\mu'_1}_{\mu_1} \Lambda^{\mu'_2}_{\mu_2} \cdots \Lambda^{\mu'_m}_{\mu_m}\bigr)}_{m\ \text{veces}}\, \overbrace{\bigl(\Lambda_{\nu'_1}^{\nu_1} \Lambda_{\nu'_2}^{\nu_2} \cdots \Lambda_{\nu'_n}^{\nu_n}\bigr)}^{n\ \text{veces}}\, T^{\mu_1 \mu_2 \cdots \mu_m}_{\nu_1 \nu_2 \cdots \nu_n}.$$

Sin embargo, para un tensor como el de Levi-Civita,

$$\varepsilon^{\alpha\beta\gamma\delta} = \begin{cases} +1 & \text{permutaciones pares}, \\ -1 & \text{permutaciones impares}, \\ 0 & \text{índices repetidos}, \end{cases}$$

se tiene que

$$\varepsilon^{\alpha'\beta'\gamma'\delta'} = \frac{1}{\det\Lambda}\, \Lambda_\alpha^{\alpha'} \Lambda_\beta^{\beta'} \Lambda_\gamma^{\gamma'} \Lambda_\delta^{\delta'}\, \varepsilon^{\alpha\beta\gamma\delta},$$

que para transformaciones propias de Lorentz da $\det\Lambda = +1$.

## Cinemática y dinámica relativista

**Definición (cuadrivelocidad).** Es el vector tangente a la línea de mundo de
la partícula:

$$U^\mu = \frac{\mathrm{d}x^\mu}{\mathrm{d}\tau},$$

donde $\tau$ parametriza la línea de mundo. Escogiendo el tiempo propio vemos
que la cuadrivelocidad está normalizada:

$$\mathrm{d}\tau^2 = -\eta_{\mu\nu}\, \mathrm{d}x^\mu \mathrm{d}x^\nu, \quad \eta_{\mu\nu} U^\mu U^\nu = -1.$$

Nótese que para trayectorias nulas $\mathrm{d}\tau = 0$, por lo que no es
posible usarlo como parámetro.

**Definición (cuadrimomentum).** Se define en función de $U^\mu$:

$$P^\mu = m U^\mu.$$

Las componentes de $U^\mu$ son

$$U^\mu = \left(\frac{\mathrm{d}t}{\mathrm{d}\tau}, \frac{\mathrm{d}\vec{x}}{\mathrm{d}\tau}\right) = (\gamma, \gamma\vec{v}),$$

luego

$$P^\mu = (m\gamma, m\gamma\vec{v}).$$

Vemos que la componente $P^0$ es la energía de la partícula (con $c = 1$):

$$\begin{aligned} E &= m\gamma, & \gamma &= \frac{1}{\sqrt{1 - \beta^2}}, \\ \vec{P} &= m\gamma\vec{v}. && \end{aligned}$$

En el límite $v \to 0$ las expresiones se reducen a las definiciones clásicas de
energía y momento lineal:

$$\begin{aligned} E &= m + \frac{1}{2}mv^2 + O(v^4), \\ \vec{P} &= m\vec{v} + O(v^3). \end{aligned}$$

**Definición (fuerza relativista).** De la definición de $P^\mu$:

$$f^\mu = \frac{\mathrm{d}P^\mu}{\mathrm{d}\tau} = m\frac{\mathrm{d}^2 x^\mu}{\mathrm{d}\tau^2}.$$

**Ejemplo.** La fuerza de Lorentz en electromagnetismo, con $F_{\mu\nu} =
\partial_\mu A_\nu - \partial_\nu A_\mu$ y signatura $(-,+,+,+)$: $f^\mu = q
F^\mu{}_\nu U^\nu$. Para $\mu = i$ da $f^i = q\gamma(E_i + (\vec{v} \times
\vec{B})_i)$.

## Problemas

1. **Diagramas de espacio-tiempo.** Considere un espacio-tiempo bidimensional
   (temporal + espacial) con $c = 1$.

   1. Dibuje un diagrama de espacio-tiempo $(x, t)$ y explique los siguientes
      objetos:
      - Un evento.
      - Un rayo de luz.
      - La línea de mundo de un objeto que viaja con velocidad $v < 1$.
      - La línea de mundo de un objeto que viaja con velocidad $v > 1$.
      - La línea de mundo de un objeto acelerado.
   2. Dibuje el diagrama de espacio-tiempo $(x, t)$ de un observador
      $\mathcal{O}$ en reposo. En él, dibuje la línea de mundo de un observador
      $\mathcal{O}'$ que viaja con velocidad $v$ medida en el sistema de
      referencia de $\mathcal{O}$. ¿Cuáles son los ejes de coordenadas del
      diagrama de $\mathcal{O}'$? _Sugerencia:_ ¿cuál es su eje de tiempo? ¿Cómo
      se construye entonces el eje espacial?

2. **Paradoja de los gemelos.** La paradoja ilustra cómo el tiempo se dilata
   para un observador en movimiento respecto a otro en reposo. Considere dos
   gemelos, Alice y Bob. Alice se queda en la Tierra, que tomamos como sistema
   inercial en reposo, y Bob se embarca en un viaje espacial. El viaje de Bob lo
   lleva a una estrella a 4 años luz de la Tierra a velocidad constante
   $0{,}8\,c$. Al llegar, Bob regresa inmediatamente a la misma velocidad. Sea
   $\Delta\tau$ el tiempo propio que mide cada gemelo entre la partida y el
   regreso de Bob.

   1. Dibuje un diagrama de espacio-tiempo del viaje en el marco de referencia
      de Alice (la Tierra) y otro en el marco de Bob (la nave). Marque los
      eventos clave: la partida, la llegada y el punto de inflexión de la línea
      de mundo de Bob. Explique cómo el diagrama de Bob resuelve la aparente
      paradoja.
   2. Utilice la transformación de Lorentz para calcular
      $\Delta\tau^{\text{Bob}}$ durante el viaje de ida y vuelta y
      $\Delta\tau^{\text{Alice}}$ durante el viaje completo de Bob.
