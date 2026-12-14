---
title: "Relatividad especial"
description:
  "El problema de la gravedad newtoniana, los principios de equivalencia, las
  transformaciones de Lorentz y la dinámica relativista."
lead:
  "El problema de la gravedad newtoniana, los principios de equivalencia, las
  transformaciones de Lorentz y la dinámica relativista."
date: 2023-05-06T00:00:00
draft: false
weight: 20
contributors: ["richard-avalos"]
types: ["física"]
---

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

$$\begin{aligned} \partial_\mu F^{\mu\nu} &= J^\nu \\ \partial_\mu{}^{*}F^{\mu\nu} &= 0 \end{aligned}$$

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
- Un campo gravitacional uniforme es indistinguible de una aceleración uniforme.
- Un observador en caída libre no medirá ningún campo gravitacional.

{{< img src="equivalencia-debil.png" alt="Una persona dentro de un ascensor: a la izquierda el ascensor en reposo sobre la Tierra, a la derecha acelerando en el espacio; en ambos casos un objeto soltado cae igual." caption="" class="mx-auto block w-2/3" >}}

**Definición (principio de equivalencia de Einstein).**

- Ningún experimento puede distinguir entre un campo gravitacional uniforme y
  una aceleración constante.
- Localmente es posible encontrar un sistema de coordenadas inercial.
- En una región suficientemente pequeña, las leyes de la naturaleza toman la
  misma forma que en un sistema de coordenadas no acelerado.

{{< img src="equivalencia-einstein.png" alt="Dos recintos idénticos: uno inercial lejos de masas y otro en caída libre en un campo gravitatorio; dentro de cada uno flota una bola." caption="" class="mx-auto block w-2/3" >}}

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
\mathrm{d}x^\mu \mathrm{d}x^\nu$. Como vimos antes, localmente una variedad
diferenciable con métrica $g_{\mu\nu}$ puede aproximarse por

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

$$\Lambda^\mu_\rho\, \eta^{\rho\theta}\, (\Lambda^{-1})^\nu_\theta = \eta^{\mu\nu}.$$

Las transformaciones $\Lambda^\mu_\rho$ más generales que satisfacen la ecuación
anterior vienen dadas por la matriz

$$\Lambda^\mu_\nu = \begin{pmatrix} \gamma & -\gamma\beta_x & -\gamma\beta_y & -\gamma\beta_z \\ -\gamma\beta_x & 1 + (\gamma-1)\hat{\beta}_x^2 & (\gamma-1)\hat{\beta}_y\hat{\beta}_x & (\gamma-1)\hat{\beta}_z\hat{\beta}_x \\ -\gamma\beta_y & (\gamma-1)\hat{\beta}_x\hat{\beta}_y & 1 + (\gamma-1)\hat{\beta}_y^2 & (\gamma-1)\hat{\beta}_z\hat{\beta}_y \\ -\gamma\beta_z & (\gamma-1)\hat{\beta}_x\hat{\beta}_z & (\gamma-1)\hat{\beta}_y\hat{\beta}_z & 1 + (\gamma-1)\hat{\beta}_z^2 \end{pmatrix},$$

donde $\hat{\beta}_i = \beta_i/\beta$, $i = x, y, z$.

De la condición $\Lambda\eta\Lambda^{-1} = \eta$ se tiene que

$$(\Lambda^0_0)^2 = 1 + \sum_{i=1}^3 (\Lambda^i_0)^2 \geq 1,$$

y $(\det\Lambda)^2 = 1$, de donde las transformaciones de Lorentz se dividen en
cuatro componentes:

| Nombre             | $\det\Lambda$ | $\Lambda^0_0$ | Notación           |
| ------------------ | ------------- | ------------- | ------------------ |
| Propia ortócrona   | $+1$          | $>0$          | $L_+^{\uparrow}$   |
| Propia asíncrona   | $+1$          | $<0$          | $L_-^{\uparrow}$   |
| Impropia ortócrona | $-1$          | $>0$          | $L_+^{\downarrow}$ |
| Impropia asíncrona | $-1$          | $<0$          | $L_-^{\downarrow}$ |

Bajo paridad $\mathbb{P}$ ($\vec{x} \to -\vec{x}$) e inversión temporal ($t \to
-t$) podemos mapear cualquier componente a una transformación propia ortócrona
(que preserva la dirección del tiempo):

{{< img src="componentes-lorentz.png" alt="Las cuatro componentes del grupo de Lorentz como regiones separadas, conectadas por las operaciones de paridad e inversión temporal." caption="" class="mx-auto block w-1/2" >}}

**Teorema.** Toda transformación del grupo de Lorentz restringido
$L_+^{\uparrow}$ puede escribirse como una rotación propia y un boost.

_Demostración._ Escribiendo $\delta\Lambda^\mu_\nu$ en función de sus
generadores:

$$\delta\Lambda^\mu_\nu = -\frac{i}{2}\theta^{\alpha\beta} (M_{\alpha\beta})^\mu_\nu,$$

donde $(M_{\alpha\beta})^\mu_\nu = i(\delta^\mu_\alpha g_{\beta\nu} -
\delta^\mu_\beta g_{\alpha\nu})$. El tensor $\theta^{\alpha\beta}$ es
antisimétrico, con 6 componentes independientes (3 ángulos de Euler y 3
parámetros de boost). Escribiendo $M_{\mu\nu}$ por componentes es fácil ver que

$$\begin{aligned} M_{ij} &= \varepsilon_{ijk} J_k &&\text{(3 componentes)}, \\ M_{0i} &= K_i &&\text{(3 componentes)}. \end{aligned}$$

Definiendo $J_k = \frac{1}{2}\varepsilon_{klm} M^{lm}$, usando el álgebra de Lie
de $SO(3,1)$ se prueba que los $J_k$ son los generadores de $SO(3)$:

$$[M_{\mu\nu}, M_{\rho\theta}] = i\, g_{\nu\rho} M_{\mu\theta} - i\, g_{\mu\rho} M_{\nu\theta} - i\, g_{\nu\theta} M_{\mu\rho} + i\, g_{\mu\theta} M_{\nu\rho},$$

de donde $[J_k, J_l] = i\, \varepsilon_{klm} J_m$ para $k, l, m = 1,2,3$.

Los $K_i$ son los generadores de los boosts (de hecho, una combinación de boosts
puede producir una rotación: $[K_l, K_m] = -i\,\varepsilon_{lmn} J_n$). Por lo
tanto, las transformaciones de Lorentz de $L_+^{\uparrow}$ se escriben como

$$\Lambda_+^{\uparrow} = e^{-i(\theta_i J_i + w_i K_i)}.$$

Por ejemplo, un boost en la dirección $x$ produce la transformación

$$\begin{aligned} t' &= t\cosh w - x\sinh w, \\ x' &= -t\sinh w + x\cosh w. \end{aligned}$$

Si $w = \tanh^{-1}(v)$, recuperamos

$$\begin{aligned} t' &= \gamma(t - vx), \\ x' &= \gamma(x - vt), \end{aligned}$$

con $\gamma = 1/\sqrt{1 - v^2}$. De aquí se siguen consecuencias como la
dilatación del tiempo y la contracción de la longitud.

## Diagramas de espacio-tiempo

Sirven para representar una porción del espacio de Minkowski, marcando puntos
del espacio-tiempo con intervalo de tipo espacio (spacelike), nulo (null) o de
tipo tiempo (timelike).

**Definición (tiempo propio).** Es el tiempo que mide un observador que viaja en
una trayectoria recta (en Minkowski) entre dos eventos. Como las partículas
masivas siguen trayectorias tipo tiempo,

$$\Delta\tau = \sqrt{-\eta_{\mu\nu}\, \Delta x^\mu \Delta x^\nu}.$$

{{< img src="cono-de-luz.png" alt="Diagrama de espacio-tiempo con el cono de luz: la región temporal dentro del cono, la nula sobre el cono y la espacial fuera de él." caption="" class="mx-auto block w-1/2" >}}

**Ejemplo (paradoja de los gemelos).** Alice y Bob son dos observadores en dos
trayectorias diferentes; el tiempo propio que cada uno mide es distinto.

{{< img src="paradoja-gemelos.png" alt="Diagrama de la paradoja de los gemelos: la línea de mundo recta del observador en reposo frente a la trayectoria quebrada del viajero entre los mismos eventos." caption="" class="mx-auto block w-2/3" >}}

$$\Delta\tau_{AB'C}^{\text{Bob}} = \sqrt{1 - v^2}\, \Delta\tau < \Delta\tau^{\text{Alice}}.$$

Nótese que esto es posible porque la geometría del problema no es euclidiana.

Propiedades de los diagramas de espacio-tiempo:

- Ninguna trayectoria física puede ser de tipo espacio: violaría el segundo
  postulado.
- Los diagramas de espacio-tiempo esbozan eventos causalmente conectados.
- Como $c$ es constante entre sistemas de referencia, los ángulos relativos
  entre ejes de coordenadas cambian con la velocidad.

{{< img src="ejes-v-negativa.png" alt="Ejes de coordenadas de un observador con velocidad negativa: el eje temporal se inclina a la izquierda y el espacial hacia abajo." caption="" class="inline-block w-1/3" >}}
{{< img src="ejes-v-048.png" alt="Ejes de coordenadas de un observador con velocidad 0,48: ambos ejes se inclinan hacia la línea de luz." caption="" class="inline-block w-1/3" >}}
{{< img src="ejes-v-081.png" alt="Ejes de coordenadas de un observador con velocidad 0,81: los ejes se cierran aún más sobre la línea de luz." caption="" class="inline-block w-1/3" >}}

### Cuadrivectores

Un **cuadrivector** es una cantidad que transforma como

$$V^\alpha \to V^{\alpha'} = \Lambda^{\alpha'}_\beta V^\beta,\quad \alpha = 1, 2, 3, 4,$$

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

Invirtiendo la transformación de $x'$ con $\Lambda^{-1}$, es decir $x^\gamma =
\Lambda_\alpha^\gamma x^\alpha$, la derivada transforma como

$$\partial_\alpha = \Lambda_\alpha^\beta \partial_\beta,\quad \text{donde } \partial_\alpha = \frac{\partial}{\partial x^\alpha}.$$

Siguiendo estas reglas es fácil ver que operadores como la divergencia
$\vec{\nabla}\cdot$ y el D'Alambertiano $\Box$ son invariantes.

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

$$U^\mu = \frac{dx^\mu}{d\tau},$$

donde $\tau$ parametriza la línea de mundo. Escogiendo el tiempo propio vemos
que la cuadrivelocidad está normalizada:

$$\mathrm{d}\tau^2 = -\eta_{\mu\nu}\, \mathrm{d}x^\mu \mathrm{d}x^\nu, \quad \eta_{\mu\nu} U^\mu U^\nu = -1.$$

Nótese que para trayectorias nulas $\mathrm{d}\tau = 0$, por lo que no es
posible usarlo como parámetro.

**Definición (cuadrimomentum).** Se define en función de $U^\mu$:

$$P^\mu = m U^\mu.$$

Las componentes de $U^\mu$ son

$$U^\mu = \left(\frac{dt}{d\tau}, \frac{d\vec{x}}{d\tau}\right) = (\gamma, \gamma\vec{v}),$$

luego

$$P^\mu = (m\gamma, m\gamma\vec{v}).$$

Vemos que la componente $P^0$ es la energía de la partícula (con $c = 1$):

$$\begin{aligned} E &= m\gamma, & \gamma &= \frac{1}{\sqrt{1 - \beta^2}}, \\ \vec{P} &= m\gamma\vec{v}. && \end{aligned}$$

En el límite $v \to 0$ las expresiones se reducen a las definiciones clásicas de
energía y momento lineal:

$$\begin{aligned} E &= m + \frac{1}{2}mv^2 + O(v^3), \\ \vec{P} &= m\vec{v} + O(v^3). \end{aligned}$$

**Definición (fuerza relativista).** De la definición de $P^\mu$:

$$f^\mu = \frac{dP^\mu}{d\tau} = m\frac{d^2 x^\mu}{d\tau^2}.$$

**Ejemplo.** La fuerza de Lorentz en electromagnetismo: $f^\mu = q U^\lambda
F_\lambda{}^\mu$.

## Problemas

1. **Derivada de Lie.**

   1. Utilice la regla de Leibniz para derivar la fórmula de la derivada de Lie
      de una 1-forma $\omega$, válida en cualquier base de
      coordenadas: $$(\mathcal{L}_X \omega)_\mu = X^\nu \partial_\nu \omega_\mu + \omega_\nu \partial_\mu X^\nu.$$
      _Sugerencia:_ considere $(\mathcal{L}_X \omega)(Y)$ para un campo
      vectorial $Y$.
   2. Muestre que la derivada de Lie de un tensor $(0,2)$, $g$,
      es: $$(\mathcal{L}_X g)_{\mu\nu} = X^\rho \partial_\rho g_{\mu\nu} + g_{\mu\rho} \partial_\nu X^\rho + g_{\rho\nu} \partial_\mu X^\rho.$$

2. **Formas.** Sea $\omega$ una $p$-forma y $\eta$ una $q$-forma. Demuestre que
   la derivada exterior satisface:

   - $\mathrm{d}(\mathrm{d}\omega) = 0$.
   - $\mathrm{d}(\omega \wedge \eta) = (\mathrm{d}\omega) \wedge \eta + (-1)^p\,
     \omega \wedge \mathrm{d}\eta$.
   - $\mathrm{d}(\varphi^{\ast}\omega) = \varphi^{\ast}(\mathrm{d}\omega)$,
     donde $\varphi : M \to N$ para variedades $M$ y $N$.

3. **Transformaciones de coordenadas infinitesimales.** Un campo vectorial puede
   verse como una transformación de coordenadas infinitesimal. Considere la
   familia de transformaciones $x^\mu \to y^\mu = y^\mu(x^\mu, \sigma)$, donde
   $\sigma$ es un parámetro continuo que controla cuán infinitesimal es la
   transformación. Tomamos $y^\mu(x^\mu, \sigma = 0) = x^\mu$ y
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

4. **Diagramas de espacio-tiempo.** Considere un espacio-tiempo bidimensional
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
   3. La paradoja de los gemelos ilustra cómo el tiempo se dilata para un
      observador en movimiento respecto a otro en reposo. Imagina dos gemelos,
      Alice y Bob. Alice se embarca en un viaje espacial mientras Bob se queda
      en la Tierra. El viaje de Alice la lleva a una estrella a 4 años luz de la
      Tierra a velocidad constante $0{,}8\,c$. Al llegar, Alice regresa
      inmediatamente a la misma velocidad.
   4. Dibuje un diagrama de espacio-tiempo del viaje de Alice y Bob en el marco
      de referencia de Bob (la Tierra) y otro en el marco de Alice (la nave).
      Marque los eventos clave: la partida, la llegada y los puntos de inflexión
      de la línea de mundo de Alice. Explique cómo el diagrama de Alice resuelve
      la aparente paradoja.
   5. Utilice la transformación de Lorentz para calcular el tiempo que
      experimenta Alice durante el viaje de ida y vuelta, y el tiempo que
      experimenta Bob durante el viaje completo de Alice.
