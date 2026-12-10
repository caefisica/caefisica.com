---
title: "Gases cuánticos y ensamble gran canónico"
description:
  "Qué cambia cuando las partículas son indistinguibles: bosones, fermiones, el
  potencial químico, las distribuciones de Fermi-Dirac y Bose-Einstein y la
  primera corrección cuántica al gas ideal."
lead:
  "Qué cambia cuando las partículas son indistinguibles: bosones, fermiones, el
  potencial químico, las distribuciones de Fermi-Dirac y Bose-Einstein y la
  primera corrección cuántica al gas ideal."
date: 2026-12-10T12:30:00-05:00
draft: false
weight: 130
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 13 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas de Gabriel Landi (Universidade de São Paulo). Se publica con su
permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del original. Las ecuaciones conservan los números del original
para que puedas compararlas. También está disponible la [transcripción en
inglés]({{< relref "/apuntes/física-estadística/landi/landi-13" >}}).

En el [capítulo 9]({{< relref "/apuntes/física-estadística/9-gas-ideal" >}})
dividimos la función de partición entre $N!$ porque las partículas son
indistinguibles. Era una aproximación. Aquí contamos los estados como lo pide la
mecánica cuántica, y el factor $1/N!$ aparece solo.

Landi recomienda tres lecturas para acompañar el tema: la sección 7.2 y el
capítulo 8 de Salinas, el capítulo 5 de Landau y el capítulo 8 de Baierlein.

## Las partículas indistinguibles

En mecánica clásica siempre puedes pintar una partícula de rojo y otra de azul
para saber cuál es cuál. En mecánica cuántica no. Dos electrones son idénticos,
y ningún experimento puede distinguirlos.

Sea $\Psi(\vec{r}_1, \vec{r}_2)$ la función de onda de dos partículas idénticas.
Lo que se puede medir es $|\Psi|^2$, y no debe cambiar si intercambias las
partículas:

$$
|\Psi(\vec{r}_1, \vec{r}_2)|^2 = |\Psi(\vec{r}_2, \vec{r}_1)|^2. \tag{1}
$$

Entonces las dos funciones de onda solo pueden diferir en una fase:

$$
\Psi(\vec{r}_2, \vec{r}_1) = e^{i\theta}\, \Psi(\vec{r}_1, \vec{r}_2). \tag{2}
$$

Si las intercambias otra vez, vuelves al principio:

$$
\Psi(\vec{r}_2, \vec{r}_1) = e^{i\theta}\, \Psi(\vec{r}_1, \vec{r}_2) = e^{2i\theta}\, \Psi(\vec{r}_2, \vec{r}_1). \tag{3}
$$

Por lo tanto,

$$
e^{2i\theta} = 1, \qquad \text{es decir,} \qquad \theta = 0 \ \text{ o } \ \theta = \pi. \tag{4}
$$

Solo hay dos posibilidades. La función de onda puede ser **simétrica**,

$$
\boxed{\Psi(\vec{r}_1, \vec{r}_2) = \Psi(\vec{r}_2, \vec{r}_1)} \tag{5}
$$

o **antisimétrica**,

$$
\boxed{\Psi(\vec{r}_1, \vec{r}_2) = -\Psi(\vec{r}_2, \vec{r}_1)} \tag{6}
$$

### Bosones y fermiones

¿Cuál de las dos le toca a cada partícula? En 1940 Wolfgang Pauli publicó la
respuesta en el artículo «The connection between spin and statistics» (Phys.
Rev. 58, 716). Combinó la mecánica cuántica con la relatividad especial y mostró
que depende solo del **espín**. El espín de una partícula puede ser entero o
semientero:

$$
\text{espín} = 0,\ \frac{1}{2},\ 1,\ \frac{3}{2},\ 2,\ \frac{5}{2},\ \ldots \tag{7}
$$

- **Bosones.** Tienen espín entero (0, 1, 2, ...) y función de onda simétrica.
  Son bosones el fotón, el bosón de Higgs y el átomo de ⁴He.
- **Fermiones.** Tienen espín semientero (1/2, 3/2, 5/2, ...) y función de onda
  antisimétrica. Son fermiones el electrón, el protón, el neutrón y el átomo de
  ³He.

Un átomo está hecho de protones, neutrones y electrones, y los tres tienen espín
1/2. Si suma un número par de ellos, su espín total es entero y el átomo es un
bosón. Si suma un número impar, es un fermión. El ⁴He tiene 2 protones, 2
neutrones y 2 electrones: son seis, y es un bosón. Al ³He le falta un neutrón:
son cinco, y es un fermión.

Esa diferencia de un neutrón cambia mucho el comportamiento. El ⁴He líquido se
vuelve superfluido, es decir, fluye sin viscosidad, por debajo de unos 2.2 K. El
³He también puede hacerlo, pero solo a pocas milésimas de kelvin, cuando sus
átomos forman pares.

### Dos partículas en una caja

Veamos qué consecuencias tiene la simetría. Toma partículas libres en una caja,
sin interacción entre ellas. El hamiltoniano de una partícula es

$$
\hat{H} = \frac{\hat{p}^2}{2m} = -\frac{\hbar^2}{2m} \nabla^2. \tag{8}
$$

En el capítulo 9 vimos que, con condiciones de contorno periódicas, las
autofunciones son ondas planas,

$$
\phi_{\vec{k}}(\vec{r}) = \frac{e^{i\vec{k} \cdot \vec{r}}}{L^{3/2}}, \tag{9}
$$

donde cada componente de $\vec{k}$ toma los valores

$$
k_i = \frac{2\pi \ell_i}{L}, \qquad \ell_i = 0, \pm 1, \pm 2, \ldots \tag{10}
$$

La energía es la energía cinética:

$$
E_{\vec{k}} = \frac{\hbar^2 k^2}{2m}. \tag{11}
$$

Cada valor de $\vec{k}$ identifica un estado. Pon ahora dos partículas en la
caja, una con momento $\hbar\vec{k}_1$ y la otra con $\hbar\vec{k}_2$. Una
función de onda posible es

$$
\Psi(\vec{r}_1, \vec{r}_2) = \phi_{\vec{k}_1}(\vec{r}_1)\, \phi_{\vec{k}_2}(\vec{r}_2). \tag{12}
$$

Es un producto porque $|\Psi|^2$ es una probabilidad, y la probabilidad conjunta
de dos partículas independientes es un producto.

Esta función no es simétrica ni antisimétrica. Sirve si la partícula 1 es un
protón y la 2 es un electrón. No sirve si son dos protones o dos electrones.
Para dos bosones en estados distintos, la combinación correcta es

$$
\begin{aligned}
\Psi_S(\vec{r}_1, \vec{r}_2) = \frac{1}{\sqrt{2}} \big[ & \phi_{\vec{k}_1}(\vec{r}_1)\, \phi_{\vec{k}_2}(\vec{r}_2) \\
& {} + \phi_{\vec{k}_1}(\vec{r}_2)\, \phi_{\vec{k}_2}(\vec{r}_1) \big].
\end{aligned} \tag{13}
$$

En el primer término, la partícula 1 tiene $\vec{k}_1$ y la 2 tiene $\vec{k}_2$.
En el segundo es al revés. El factor $1/\sqrt{2}$ normaliza la función cuando
$\vec{k}_1 \neq \vec{k}_2$. Si las dos tienen el mismo $\vec{k}$, basta con

$$
\Psi(\vec{r}_1, \vec{r}_2) = \phi_{\vec{k}}(\vec{r}_1)\, \phi_{\vec{k}}(\vec{r}_2). \tag{14}
$$

Para dos fermiones, cambia el signo del segundo término:

$$
\begin{aligned}
\Psi_A(\vec{r}_1, \vec{r}_2) = \frac{1}{\sqrt{2}} \big[ & \phi_{\vec{k}_1}(\vec{r}_1)\, \phi_{\vec{k}_2}(\vec{r}_2) \\
& {} - \phi_{\vec{k}_1}(\vec{r}_2)\, \phi_{\vec{k}_2}(\vec{r}_1) \big].
\end{aligned} \tag{15}
$$

### El principio de exclusión

Intenta poner los dos fermiones en el mismo estado, $\vec{k}_1 = \vec{k}_2$. Los
dos términos se cancelan:

$$
\Psi_A(\vec{r}_1, \vec{r}_2) = 0. \tag{16}
$$

Ese estado no existe. Es el **principio de exclusión de Pauli**: dos fermiones
idénticos nunca ocupan el mismo estado cuántico.

La simetría también cambia dónde puedes encontrar las partículas. Con las ondas
planas (9), las funciones (13) y (15) dan

$$
|\Psi|^2 = \frac{1}{V^2} \left[ 1 \pm \cos\left( (\vec{k}_1 - \vec{k}_2) \cdot (\vec{r}_1 - \vec{r}_2) \right) \right],
$$

con $+$ para la función simétrica y $-$ para la antisimétrica. Es más probable
encontrar juntos a dos bosones que a dos partículas distinguibles. A dos
fermiones en estas condiciones nunca los encuentras en el mismo punto. Nadie los
empuja: no hay ninguna fuerza entre ellos.

{{< svg src="intercambio.svg" alt="Probabilidad relativa contra la separación. Para la función simétrica vale 2 cuando las partículas están juntas y oscila entre 0 y 2. Para la antisimétrica vale 0 cuando están juntas y también oscila. Para partículas distinguibles vale siempre 1." caption="Probabilidad de encontrar dos partículas a cierta separación, comparada con la de dos partículas distinguibles." >}}

Hasta aquí dejamos fuera el espín. El estado completo de un electrón en la caja
es $(\vec{k}, \sigma)$, donde $\sigma = \pm 1$ dice si el espín apunta hacia
arriba o hacia abajo. Por eso caben dos electrones con el mismo $\vec{k}$,
siempre que sus espines sean opuestos. Un tercero ya no cabe.

Lo mismo ocurre en los átomos. Los estados de un electrón en el átomo de
hidrógeno se describen con cuatro números cuánticos, $(n, \ell, m_\ell,
\sigma)$. El nivel más bajo tiene $n = 1$, $\ell = 0$ y $m_\ell = 0$, y contiene
dos estados: $(1, 0, 0, +1)$ y $(1, 0, 0, -1)$. En el helio hay un electrón en
cada uno. Es la configuración $1s^2$.

## El espacio de Fock

Con $N$ partículas todo funciona igual, pero escribir las funciones simétricas o
antisimétricas se vuelve muy largo. Hay una descripción más simple, el **espacio
de Fock**: solo dices **cuántas** partículas hay en cada estado, sin preguntar
**cuáles** son.

Usaremos esta notación:

$$
j = \text{estado de una partícula, por ejemplo } (\vec{k}, \sigma). \tag{17}
$$

El estado de todo el sistema queda descrito por un conjunto de números,

$$
\{n_j\} = \{n_1, n_2, \ldots\}, \tag{18}
$$

donde

$$
n_j = \text{número de partículas en el estado } j. \tag{19}
$$

En un sistema de bosones no hay límite:

$$
\text{bosones:} \quad n_j = 0, 1, 2, 3, \ldots \tag{20}
$$

En uno de fermiones, el principio de Pauli solo permite

$$
\text{fermiones:} \quad n_j = 0, 1. \tag{21}
$$

{{< svg src="ocupacion.svg" alt="Dos escaleras de cinco niveles con cinco partículas cada una. En la de bosones hay tres partículas en el primer nivel, dos en el tercero y ninguna en los demás. En la de fermiones hay una partícula como máximo en cada nivel." caption="Dos estados posibles de cinco partículas. Los números de ocupación dicen todo lo que se puede saber." >}}

El número total de partículas es

$$
N = \sum_j n_j, \tag{22}
$$

y la energía total es

$$
E = \sum_j \epsilon_j n_j, \tag{23}
$$

donde $\epsilon_j$ es la energía de una partícula en el estado $j$, como la de
la ecuación (11).

## Contacto con un baño térmico

Pon el sistema en contacto con un baño térmico. Los $n_j$ pasan a ser variables
aleatorias. Por ejemplo, el baño puede golpear una partícula y cambiar su
$\vec{k}$ por $\vec{k} + \Delta\vec{k}$. Entonces $n_{\vec{k}}$ baja en 1 y
$n_{\vec{k} + \Delta\vec{k}}$ sube en 1. Esto ocurre todo el tiempo.

Buscamos la distribución conjunta

$$
P(n_1, n_2, \ldots) = P(\{n_j\}), \tag{24}
$$

es decir, la probabilidad de cada conjunto de números de ocupación. En
equilibrio ya conoces la respuesta:

$$
P(\{n_j\}) = \frac{e^{-\beta E}}{Z}, \tag{25}
$$

con la energía (23). Es lo mismo que usamos con los fotones en el [capítulo
11]({{< relref "/apuntes/física-estadística/11-fotones-y-fonones" >}}). Pero
ahora hay una diferencia importante:

$$
\text{el número de partículas } N \text{ está fijo.} \tag{26}
$$

Los fotones se crean y se destruyen. Los electrones o los átomos de ⁴He de una
caja no aparecen ni desaparecen. Por eso las probabilidades son

$$
P(\{n_j\}) = \begin{cases} e^{-\beta E}/Z & \text{si } \sum_j n_j = N, \\ 0 & \text{en otro caso.} \end{cases} \tag{27}
$$

Solo cuentan las configuraciones con $N$ partículas en total. La normalización
es

$$
\sum_{n_1, n_2, \ldots} P(\{n_j\}) = 1, \tag{28}
$$

donde la suma recorre todas las configuraciones. Con la ecuación (27) queda

$$
\frac{1}{Z} \sum_{n_1, n_2, \ldots} e^{-\beta E}\, \delta\left( \sum_j n_j = N \right) = 1. \tag{29}
$$

Aquí $\delta$ es la delta de Kronecker, escrita de otra forma:

$$
\delta(a = b) = \begin{cases} 1 & \text{si } a = b, \\ 0 & \text{si } a \neq b. \end{cases} \tag{30}
$$

## El ensamble gran canónico

De la ecuación (29) sale la función de partición:

$$
Z = \sum_{n_1, n_2, \ldots} e^{-\beta E}\, \delta\left( \sum_j n_j = N \right). \tag{31}
$$

Es una suma con una restricción. Hay que recorrer una cantidad enorme de estados
y quedarse solo con los que tienen $N$ partículas. Este tipo de suma es muy
difícil de calcular.

Vamos a tomar otro camino. Imagina que el sistema está conectado a un baño que
le da calor y también **partículas**.

{{< svg src="reservorio.svg" alt="Una caja pequeña con pocas partículas, el sistema, unida por un tubo angosto a una caja mucho más grande llena de partículas, el reservorio. Una flecha doble en el tubo indica que las partículas pasan en ambos sentidos." caption="El sistema intercambia energía y partículas con un reservorio mucho más grande." >}}

Ahora $N$ puede cambiar y la suma ya no tiene restricción. Lo que fijamos es el
**promedio** del número de partículas:

$$
\sum_j \langle n_j \rangle = N. \tag{32}
$$

Es un problema físico distinto. Pero, por la ley de los grandes números, cuando
$N$ es grande el número de partículas se aleja muy poco de su promedio. Por eso
esperamos que los dos problemas den casi el mismo resultado.

Falta encontrar las probabilidades para este nuevo baño. Se llaman el **ensamble
gran canónico**.

## El potencial químico

Repasemos un poco de termodinámica. Escribimos la primera ley como

$$
dU = T\, dS - p\, dV. \tag{33}
$$

Aquí la energía interna es función de $S$ y $V$. La temperatura y la presión son
sus derivadas:

$$
T = \left( \frac{\partial U}{\partial S} \right)_V, \qquad p = -\left( \frac{\partial U}{\partial V} \right)_S. \tag{34}
$$

Si el número de partículas también puede cambiar, hay un término más:

$$
\boxed{dU = T\, dS - p\, dV + \mu\, dN} \tag{35}
$$

La cantidad $\mu$ se llama **potencial químico**. Su significado se ve al
escribirla como derivada:

$$
\mu = \left( \frac{\partial U}{\partial N} \right)_{S, V}. \tag{36}
$$

Es lo que cambia la energía del sistema cuando agregas una partícula, con el
volumen y la entropía fijos.

### La energía libre

Es más cómodo controlar la temperatura que la entropía. Para eso definimos la
energía libre de Helmholtz,

$$
F = U - TS. \tag{37}
$$

Su diferencial es

$$
\begin{aligned}
dF &= dU - T\, dS - S\, dT \\
&= (T\, dS - p\, dV + \mu\, dN) - T\, dS - S\, dT,
\end{aligned}
$$

es decir,

$$
dF = -S\, dT - p\, dV + \mu\, dN. \tag{38}
$$

Entonces $F$ es función de $T$, $V$ y $N$, y de ella obtienes

$$
\begin{aligned}
S &= -\left( \frac{\partial F}{\partial T} \right)_{V, N}, \qquad p = -\left( \frac{\partial F}{\partial V} \right)_{T, N}, \\
\mu &= \left( \frac{\partial F}{\partial N} \right)_{T, V}.
\end{aligned} \tag{39}
$$

### El gran potencial

En el ensamble gran canónico, el reservorio fija $\mu$ en lugar de $N$. La
cantidad útil es el **gran potencial**, que Landi llama potencial termodinámico:

$$
\boxed{\Phi = F - \mu N = U - TS - \mu N} \tag{40}
$$

Repite el cálculo anterior:

$$
\begin{aligned}
d\Phi &= dF - \mu\, dN - N\, d\mu \\
&= (-S\, dT - p\, dV + \mu\, dN) - \mu\, dN - N\, d\mu,
\end{aligned}
$$

y queda

$$
d\Phi = -S\, dT - p\, dV - N\, d\mu. \tag{41}
$$

Entonces $\Phi$ es función de $T$, $V$ y $\mu$, y

$$
\begin{aligned}
S &= -\left( \frac{\partial \Phi}{\partial T} \right)_{V, \mu}, \qquad p = -\left( \frac{\partial \Phi}{\partial V} \right)_{T, \mu}, \\
N &= -\left( \frac{\partial \Phi}{\partial \mu} \right)_{T, V}.
\end{aligned} \tag{42}
$$

### La ecuación de Euler

Hay otro resultado útil. Si multiplicas por $\lambda$ la entropía, el volumen y
el número de partículas, la energía también se multiplica por $\lambda$:

$$
U(\lambda S, \lambda V, \lambda N) = \lambda\, U(S, V, N). \tag{43}
$$

Deriva ambos lados respecto a $\lambda$:

$$
\frac{\partial U}{\partial (\lambda S)}\, S + \frac{\partial U}{\partial (\lambda V)}\, V + \frac{\partial U}{\partial (\lambda N)}\, N = U(S, V, N).
$$

Las tres derivadas son $T$, $-p$ y $\mu$. Por lo tanto,

$$
\boxed{U = TS - pV + \mu N} \tag{44}
$$

Es la **ecuación de Euler**. Ponla en la definición (40):

$$
\boxed{\Phi = -pV} \tag{45}
$$

Si conoces $\Phi$, tienes directamente la ecuación de estado.

## El equilibrio minimiza el gran potencial

En el capítulo 11 vimos que las probabilidades de Gibbs son las que minimizan
$F = U - TS$. Ahora también cambia el número de partículas. El equilibrio es el
estado que minimiza

$$
\Phi = U - TS - \mu N, \tag{46}
$$

con $T$ y $\mu$ fijados por el reservorio. En términos de las probabilidades
$P(\{n_j\})$, la energía es

$$
U = \sum_{\{n_j\}} \left( \sum_j \epsilon_j n_j \right) P(\{n_j\}), \tag{47a}
$$

la entropía es

$$
S = -k_B \sum_{\{n_j\}} P(\{n_j\}) \ln P(\{n_j\}), \tag{47b}
$$

y el número medio de partículas es

$$
N = \sum_{\{n_j\}} \left( \sum_j n_j \right) P(\{n_j\}). \tag{47c}
$$

Al juntarlas,

$$
\Phi = \sum_{\{n_j\}} P(\{n_j\}) \left[ \sum_j (\epsilon_j - \mu)\, n_j + k_B T \ln P(\{n_j\}) \right]. \tag{48}
$$

Las probabilidades deben sumar 1. Para incluir esta condición, agrega un
multiplicador de Lagrange $\alpha$ y minimiza

$$
\Phi' = \Phi + \alpha \left( 1 - \sum_{\{n_j\}} P(\{n_j\}) \right). \tag{49}
$$

La derivada respecto a $\alpha$ da la normalización:

$$
\frac{\partial \Phi'}{\partial \alpha} = 1 - \sum_{\{n_j\}} P(\{n_j\}) = 0. \tag{50}
$$

La derivada respecto a cada probabilidad da

$$
\sum_j (\epsilon_j - \mu)\, n_j + k_B T \ln P(\{n_j\}) + \underbrace{k_B T - \alpha}_{\text{constante}} = 0.
$$

Despeja el logaritmo:

$$
\ln P(\{n_j\}) = -\beta \sum_j (\epsilon_j - \mu)\, n_j + \text{constante}.
$$

La constante sale de la normalización. Define

$$
\boxed{Q = \sum_{\{n_j\}} e^{-\beta \sum_j (\epsilon_j - \mu)\, n_j}} \tag{51}
$$

Es la **función de partición gran canónica**. Las probabilidades son

$$
\boxed{P(\{n_j\}) = \frac{e^{-\beta \sum_j (\epsilon_j - \mu)\, n_j}}{Q}} \tag{52}
$$

Eso es todo: son las probabilidades del ensamble gran canónico.

### El gran potencial en el equilibrio

¿Cuánto vale $\Phi$ en el mínimo? Como

$$
k_B T \ln P(\{n_j\}) = -\sum_j (\epsilon_j - \mu)\, n_j - k_B T \ln Q,
$$

en la ecuación (48) se cancelan las sumas sobre $j$ y solo queda

$$
\Phi = -k_B T \ln Q \underbrace{\sum_{\{n_j\}} P(\{n_j\})}_{1}.
$$

Entonces

$$
\boxed{\Phi = -k_B T \ln Q} \tag{53}
$$

Es el equivalente de $F = -k_B T \ln Z$.

### Los estados son independientes

La exponencial de una suma es un producto de exponenciales. Por eso la ecuación
(52) se separa en un factor por cada estado:

$$
P(n_1, n_2, \ldots) = P(n_1)\, P(n_2) \cdots
$$

con

$$
P(n_j) = \frac{e^{-\beta (\epsilon_j - \mu) n_j}}{Q_j}, \qquad Q_j = \sum_{n_j} e^{-\beta (\epsilon_j - \mu) n_j}.
$$

Los números de ocupación son estadísticamente independientes. Esta es la ventaja
de dejar libre el número de partículas. Con $N$ fijo no ocurre, porque una
partícula más en un estado es una menos en los otros.

## La función de partición de bosones y fermiones

Como los estados son independientes, $Q$ también es un producto:

$$
Q = \prod_j Q_j = \prod_j \left( \sum_{n_j} x^{n_j} \right), \qquad x = e^{-\beta (\epsilon_j - \mu)}.
$$

Para los **fermiones**, $n_j$ solo puede ser 0 o 1, y la suma es $1 + x$.
Entonces

$$
\boxed{Q_F = \prod_j \left[ 1 + e^{-\beta (\epsilon_j - \mu)} \right]} \tag{54}
$$

y el gran potencial (53) es

$$
\boxed{\Phi_F = -k_B T \sum_j \ln\left( 1 + e^{-\beta (\epsilon_j - \mu)} \right)} \tag{55}
$$

Para los **bosones** hay que sumar una serie geométrica:

$$
\sum_{n_j = 0}^{\infty} x^{n_j} = \frac{1}{1 - x}.
$$

La serie solo converge si $x < 1$, es decir, si $\mu < \epsilon_j$ para todos
los estados. El potencial químico de un gas de bosones siempre está por debajo
de la energía más baja. Con esa condición,

$$
\boxed{Q_B = \prod_j \frac{1}{1 - e^{-\beta (\epsilon_j - \mu)}}} \tag{56}
$$

y

$$
\boxed{\Phi_B = k_B T \sum_j \ln\left( 1 - e^{-\beta (\epsilon_j - \mu)} \right)} \tag{57}
$$

## Las distribuciones de Fermi-Dirac y Bose-Einstein

¿Cuántas partículas hay en promedio en el estado $j$? Basta con usar $P(n_j)$:

$$
\bar{n}_j = \langle n_j \rangle = \frac{1}{Q_j} \sum_{n_j} n_j\, e^{-\beta (\epsilon_j - \mu) n_j}.
$$

El factor $n_j$ sale al derivar la exponencial respecto a $\beta\epsilon_j$, con
$\beta\mu$ fijo. Por eso

$$
\bar{n}_j = -\frac{\partial}{\partial (\beta \epsilon_j)} \ln Q_j. \tag{58}
$$

Para los fermiones, $Q_j = 1 + e^{-\beta (\epsilon_j - \mu)}$ y

$$
\bar{n}_j = \frac{e^{-\beta (\epsilon_j - \mu)}}{1 + e^{-\beta (\epsilon_j - \mu)}}.
$$

Multiplica arriba y abajo por $e^{\beta (\epsilon_j - \mu)}$:

$$
\boxed{\bar{n}_j = \frac{1}{e^{\beta (\epsilon_j - \mu)} + 1}} \tag{59}
$$

Es la **distribución de Fermi-Dirac**. Para los bosones, $\ln Q_j = -\ln\left(
1 - e^{-\beta (\epsilon_j - \mu)} \right)$ y

$$
\bar{n}_j = \frac{e^{-\beta (\epsilon_j - \mu)}}{1 - e^{-\beta (\epsilon_j - \mu)}}.
$$

De la misma forma,

$$
\boxed{\bar{n}_j = \frac{1}{e^{\beta (\epsilon_j - \mu)} - 1}} \tag{60}
$$

Es la **distribución de Bose-Einstein**. Con $\mu = 0$ es el número medio de
fotones que encontramos en el capítulo 11.

{{< svg src="distribuciones.svg" alt="Ocupación media contra beta por épsilon menos mu. La curva de Bose-Einstein crece sin límite cuando la variable se acerca a cero por la derecha. La de Fermi-Dirac va de uno a cero y vale un medio en cero. La de Maxwell-Boltzmann es una exponencial que queda entre las dos. Las tres se juntan a la derecha." caption="Las tres distribuciones. Cuando la ocupación es pequeña, dan lo mismo." >}}

La diferencia entre las dos fórmulas es un signo, pero sus consecuencias son
enormes. La ocupación de un estado de fermiones nunca pasa de 1, y vale justo
1/2 cuando $\epsilon_j = \mu$. La de un estado de bosones crece sin límite
cuando $\epsilon_j$ se acerca a $\mu$.

## Resumen de fórmulas

Para cualquier sistema:

$$
\Phi = F - \mu N = U - TS - \mu N = -pV,
$$

$$
S = -\left( \frac{\partial \Phi}{\partial T} \right)_{V, \mu}, \qquad N = -\left( \frac{\partial \Phi}{\partial \mu} \right)_{T, V} = \sum_j \bar{n}_j.
$$

Para bosones:

$$
\Phi = k_B T \sum_j \ln\left( 1 - e^{-\beta (\epsilon_j - \mu)} \right), \qquad \bar{n}_j = \frac{1}{e^{\beta (\epsilon_j - \mu)} - 1}.
$$

Para fermiones:

$$
\Phi = -k_B T \sum_j \ln\left( 1 + e^{-\beta (\epsilon_j - \mu)} \right), \qquad \bar{n}_j = \frac{1}{e^{\beta (\epsilon_j - \mu)} + 1}.
$$

## El límite clásico

De estas fórmulas tienen que salir los resultados clásicos. Aquí «clásico»
quiere decir que ya no importa si las partículas son bosones o fermiones.

Escribe los dos casos juntos:

$$
\Phi = \mp k_B T \sum_j \ln\left( 1 \pm e^{-\beta (\epsilon_j - \mu)} \right), \tag{61}
$$

$$
\bar{n}_j = \frac{1}{e^{\beta (\epsilon_j - \mu)} \pm 1}. \tag{62}
$$

**En el resto del capítulo, el signo de arriba es para fermiones y el de abajo
para bosones.** Landi usa la regla contraria en estas dos ecuaciones y esta a
partir de la (81).

El signo deja de importar cuando

$$
e^{\beta (\epsilon_j - \mu)} \gg 1. \tag{63}
$$

En ese caso la ecuación (62) se reduce a

$$
\bar{n}_j \approx e^{-\beta (\epsilon_j - \mu)}. \tag{64}
$$

Para el gran potencial, usa el primer término de la serie de Taylor,

$$
\ln(1 \pm x) \approx \pm x, \tag{65}
$$

y los signos se cancelan:

$$
\Phi \approx -k_B T \sum_j e^{-\beta (\epsilon_j - \mu)}. \tag{66}
$$

¿Qué significan estos resultados? Calcula primero el número de partículas con la
ecuación (42):

$$
N = -\left( \frac{\partial \Phi}{\partial \mu} \right)_{T, V} = \sum_j e^{-\beta (\epsilon_j - \mu)}. \tag{67}
$$

Divide la ecuación (64) entre esta. El factor $e^{\beta\mu}$ se cancela:

$$
\boxed{\frac{\bar{n}_j}{N} \approx \frac{e^{-\beta \epsilon_j}}{\sum_i e^{-\beta \epsilon_i}}} \tag{68}
$$

Es la **distribución de Maxwell-Boltzmann**. El cociente $\bar{n}_j/N$ es la
probabilidad de que una partícula esté en el estado $j$, y lo que obtuvimos es
la fórmula de Gibbs para una sola partícula.

Entonces el límite clásico aparece cuando la ocupación de cada estado es muy
pequeña. Casi nunca hay dos partículas en el mismo estado, y por eso da igual si
pueden compartirlo o no.

### Por qué es difícil fijar N

Volvamos al ensamble canónico. Su función de partición era

$$
Z(N) = \sum_{\{n_j\}} e^{-\beta E}\, \delta\left( \sum_j n_j = N \right). \tag{69}
$$

Con una sola partícula es fácil:

$$
Z_1 = e^{-\beta \epsilon_1} + e^{-\beta \epsilon_2} + \cdots = \sum_j e^{-\beta \epsilon_j}. \tag{70}
$$

Con dos partículas ya hay que distinguir. Para bosones,

$$
\begin{aligned}
Z(2) = {} & e^{-\beta (\epsilon_1 + \epsilon_1)} + e^{-\beta (\epsilon_1 + \epsilon_2)} + e^{-\beta (\epsilon_1 + \epsilon_3)} + \cdots \\
& {} + e^{-\beta (\epsilon_2 + \epsilon_2)} + e^{-\beta (\epsilon_2 + \epsilon_3)} + \cdots
\end{aligned}
$$

No es $Z_1^2$, porque en $Z_1^2$ aparecen por separado $e^{-\beta (\epsilon_1 +
\epsilon_2)}$ y $e^{-\beta (\epsilon_2 + \epsilon_1)}$, que son el mismo estado.
Para fermiones, además, faltan los términos con los dos en el mismo estado.

{{< svg src="conteo.svg" alt="Tres cuadrículas de tres por tres que representan los estados de dos partículas. Para partículas distinguibles están marcadas las nueve casillas. Para bosones están marcadas seis: la diagonal y las tres que quedan encima. Para fermiones solo están marcadas las tres casillas encima de la diagonal." caption="Formas de repartir dos partículas en tres estados. Las filas y las columnas son los estados de cada una." >}}

En el ejemplo de la figura hay 9 estados para partículas distinguibles, 6 para
bosones y 3 para fermiones. El conteo de Boltzmann, $Z_1^2/2!$, equivale a
$9/2 = 4.5$, justo en medio. La diferencia viene de la diagonal. Si hay
muchísimos más estados que partículas, la diagonal pesa muy poco y los tres
conteos coinciden.

Con tres partículas o más, las cuentas se complican cada vez más. Por eso
dejamos el ensamble canónico y pasamos al gran canónico.

### La fugacidad

Busquemos ahora la relación entre las dos funciones de partición:

$$
Z(N) = \sum_{\{n_j\}} e^{-\beta E}\, \delta\left( \sum_j n_j = N \right), \tag{71}
$$

$$
Q = \sum_{\{n_j\}} e^{-\beta \sum_j (\epsilon_j - \mu)\, n_j}. \tag{72}
$$

Define la **fugacidad**, que se llama así por razones históricas:

$$
\boxed{z = e^{\beta\mu}} \tag{73}
$$

La ecuación (72) queda

$$
Q = \sum_{\{n_j\}} z^{\sum_j n_j}\, e^{-\beta \sum_j \epsilon_j n_j}.
$$

Agrupa los términos según su número total de partículas:

$$
Q = \sum_{N = 0}^{\infty} z^N \underbrace{\sum_{\{n_j\}} e^{-\beta E}\, \delta\left( \sum_j n_j = N \right)}_{Z(N)}.
$$

Entonces

$$
\boxed{Q = \sum_{N = 0}^{\infty} z^N Z(N)} \tag{74}
$$

Se dice que $Q(z)$ es la **función generadora** de $Z(N)$. Si conoces $Q(z)$, su
serie de Taylor te da todas las $Z(N)$. Es la misma idea de la función
característica del [capítulo
3]({{< relref "/apuntes/física-estadística/3-función-característica" >}}).

### El factorial aparece solo

Aplica esto al límite clásico. La ecuación (66) se puede escribir como

$$
\Phi \approx -\frac{1}{\beta}\, e^{\beta\mu} \sum_j e^{-\beta \epsilon_j} = -\frac{1}{\beta}\, z Z_1.
$$

Como

$$
\Phi = -\frac{1}{\beta} \ln Q, \qquad Q = e^{-\beta\Phi}, \tag{75}
$$

resulta

$$
Q \approx e^{z Z_1}. \tag{76}
$$

Su serie de Taylor es

$$
Q = \sum_{N = 0}^{\infty} \frac{z^N Z_1^N}{N!}. \tag{77}
$$

Compárala con la ecuación (74):

$$
\boxed{Z(N) = \frac{Z_1^N}{N!}} \tag{78}
$$

Es el factor $1/N!$ que en el capítulo 9 tuvimos que agregar con un argumento
aparte. Aquí sale sin pedirlo. Tiene sentido: los números de ocupación solo
dicen cuántas partículas hay en cada estado, así que la indistinguibilidad está
incluida desde el principio.

## La primera corrección cuántica al gas ideal

Ahora aplicamos todo a un gas ideal. Cada estado es $j = (\vec{k}, s)$, donde
$s$ es el estado de espín. Si el espín de la partícula es $S$, entonces $s$ toma
$2S + 1$ valores:

$$
s = S,\ S - 1,\ \ldots,\ -S + 1,\ -S. \tag{79}
$$

Esta $S$ es el espín, no la entropía. Es entero para bosones y semientero para
fermiones. Sin campo magnético, la energía depende solo de $\vec{k}$:

$$
\epsilon_k = \frac{\hbar^2 k^2}{2m}. \tag{80}
$$

La ocupación media de cada estado es

$$
\bar{n}_{\vec{k}, s} = \frac{1}{e^{\beta (\epsilon_k - \mu)} \pm 1}. \tag{81}
$$

Recuerda que el signo de arriba es para fermiones. El número total de partículas
es

$$
N = \sum_{\vec{k}, s} \bar{n}_{\vec{k}, s}, \tag{82}
$$

y la energía total es

$$
U = \sum_{\vec{k}, s} \epsilon_k\, \bar{n}_{\vec{k}, s}. \tag{83}
$$

### La densidad de estados con espín

Para convertir las sumas en integrales usamos la densidad de estados del
capítulo 9. La única novedad es que cada $\vec{k}$ cuenta $2S + 1$ veces, una
por cada estado de espín:

$$
D(\epsilon) = V\, \frac{(2S + 1)(2m)^{3/2}}{4\pi^2 \hbar^3} \sqrt{\epsilon}. \tag{84}
$$

Para abreviar,

$$
D(\epsilon) = \alpha V \sqrt{\epsilon}, \qquad \alpha = \frac{(2S + 1)(2m)^{3/2}}{4\pi^2 \hbar^3}. \tag{85}
$$

Entonces

$$
N = \int_0^{\infty} D(\epsilon)\, \bar{n}(\epsilon)\, d\epsilon, \tag{86}
$$

$$
U = \int_0^{\infty} \epsilon\, D(\epsilon)\, \bar{n}(\epsilon)\, d\epsilon. \tag{87}
$$

Estas integrales no tienen una solución simple. Aquí calculamos solo lo que
cambia al alejarse un poco del límite clásico.

### El número de partículas

En el límite clásico $e^{-\beta (\epsilon - \mu)} \ll 1$. Escribe la ocupación
de modo que aparezca esa cantidad:

$$
\bar{n}(\epsilon) = e^{-\beta (\epsilon - \mu)}\, \frac{1}{1 \pm e^{-\beta (\epsilon - \mu)}}.
$$

Con la aproximación $1/(1 \pm x) \approx 1 \mp x$ obtienes

$$
\bar{n}(\epsilon) \approx e^{-\beta (\epsilon - \mu)} \mp e^{-2\beta (\epsilon - \mu)}. \tag{88}
$$

El primer término es el resultado clásico y el segundo es la corrección. Al
ponerla en la ecuación (86) aparecen dos integrales que ya conoces del capítulo
9:

$$
\int_0^{\infty} \sqrt{\epsilon}\, e^{-\beta\epsilon}\, d\epsilon = \frac{\sqrt{\pi}}{2\beta^{3/2}}, \qquad \int_0^{\infty} \sqrt{\epsilon}\, e^{-2\beta\epsilon}\, d\epsilon = \frac{\sqrt{\pi}}{2(2\beta)^{3/2}}.
$$

El resultado es

$$
N = \alpha V\, \frac{\sqrt{\pi}}{2}\, (k_B T)^{3/2} \left\{ e^{\beta\mu} \mp \frac{e^{2\beta\mu}}{2^{3/2}} \right\}.
$$

Las constantes se simplifican:

$$
\alpha\, \frac{\sqrt{\pi}}{2} = (2S + 1)\, \frac{(2m)^{3/2}}{8\pi^{3/2} \hbar^3} = (2S + 1) \left( \frac{m}{2\pi\hbar^2} \right)^{3/2}.
$$

### La longitud de onda térmica

Conviene definir la **longitud de onda térmica de De Broglie**:

$$
\boxed{\lambda = \sqrt{\frac{2\pi\hbar^2}{m k_B T}}} \tag{89}
$$

Con ella,

$$
N = \frac{(2S + 1) V}{\lambda^3} \left\{ e^{\beta\mu} \mp \frac{e^{2\beta\mu}}{2^{3/2}} \right\}. \tag{90}
$$

Esta ecuación fija el potencial químico:

$$
e^{\beta\mu} \mp \frac{e^{2\beta\mu}}{2^{3/2}} = \frac{\lambda^3 N/V}{2S + 1}, \tag{91}
$$

o, en términos de la fugacidad,

$$
z \mp \frac{z^2}{2^{3/2}} = \frac{\lambda^3 N/V}{2S + 1}. \tag{92}
$$

En el límite clásico $z \ll 1$ y puedes ignorar $z^2$:

$$
z = e^{\beta\mu} = \frac{\lambda^3 N/V}{2S + 1}, \tag{93}
$$

es decir,

$$
\boxed{\beta\mu = \ln\left\{ \frac{\lambda^3 N/V}{2S + 1} \right\}} \tag{94}
$$

### Cuándo un gas es clásico

Para que $z$ sea pequeña, $\lambda^3 N/V$ debe ser pequeño:

$$
\boxed{\frac{N}{V} \ll \frac{1}{\lambda^3}} \tag{95}
$$

Esta condición tiene una lectura física. $V/N$ es el volumen que le toca a cada
partícula, y $\lambda$ es el tamaño típico de su paquete de ondas. El gas es
clásico cuando las partículas están tan separadas que sus ondas no se
superponen. Si bajas la temperatura, $\lambda$ crece. Si comprimes el gas, las
partículas se acercan. En ambos casos aparecen los efectos cuánticos.

{{< svg src="longitud-termica.svg" alt="Dos cajas con el mismo número de partículas en las mismas posiciones. A temperatura alta cada partícula es una mancha pequeña y separada de las demás. A temperatura baja las manchas son grandes y se superponen." caption="El mismo gas a dos temperaturas. Cada círculo tiene el tamaño de la longitud de onda térmica." >}}

Estos son algunos valores aproximados:

| Sistema                      | $\lambda$ (nm) | $\lambda^3 N/V$ |
| ---------------------------- | -------------: | --------------: |
| Gas de ⁴He a 300 K y 1 atm   |           0.05 |        0.000003 |
| ⁴He líquido a 4.2 K          |           0.43 |             1.5 |
| Electrones del cobre a 300 K |            4.3 |            6800 |

El helio a temperatura ambiente es un gas clásico casi perfecto. Los electrones
de un metal están muy lejos de serlo, incluso a temperatura ambiente. El
capítulo 14 trata ese caso.

La ecuación (94) también dice que, cuando $\lambda^3 N/V < 1$,

$$
\mu < 0, \tag{96}
$$

porque el logaritmo de un número menor que 1 es negativo. En el límite clásico,
el potencial químico es negativo.

### La corrección al potencial químico

Para hallar la primera corrección podrías resolver la ecuación (92), que es de
segundo grado. Pero solo buscamos una aproximación, así que basta con poner el
valor clásico (93) en el término $z^2$. Para abreviar, llama

$$
a = \frac{\lambda^3 N/V}{2S + 1}.
$$

Entonces

$$
z = a \pm \frac{z^2}{2^{3/2}} \approx a \pm \frac{a^2}{2^{3/2}},
$$

y

$$
\boxed{\beta\mu \approx \ln\left\{ a \left[ 1 \pm \frac{a}{2^{3/2}} \right] \right\}} \tag{97}
$$

El potencial químico de los fermiones es mayor que el clásico, y el de los
bosones es menor.

{{< svg src="potencial-quimico.svg" alt="Potencial químico contra temperatura. Las tres curvas bajan al subir la temperatura. La de fermiones va por encima de la clásica y la de bosones por debajo." caption="Potencial químico de tres gases con la misma densidad. En la temperatura T₀, la cantidad a vale 1." >}}

### La corrección a la energía

Pon la ocupación (88) en la ecuación (87):

$$
U = \alpha V \int_0^{\infty} \epsilon^{3/2} \left\{ e^{-\beta (\epsilon - \mu)} \mp e^{-2\beta (\epsilon - \mu)} \right\} d\epsilon.
$$

Las integrales son parecidas a las anteriores:

$$
\int_0^{\infty} \epsilon^{3/2}\, e^{-\beta\epsilon}\, d\epsilon = \frac{3\sqrt{\pi}}{4\beta^{5/2}}.
$$

Al juntar las constantes obtienes

$$
U = \frac{3}{2}\, k_B T\, \frac{(2S + 1) V}{\lambda^3} \left\{ z \mp \frac{z^2}{2^{5/2}} \right\}.
$$

Como $(2S + 1) V/\lambda^3 = N/a$,

$$
U = \frac{3}{2}\, N k_B T\, \frac{1}{a} \left\{ z \mp \frac{z^2}{2^{5/2}} \right\}.
$$

Aquí hay que tener cuidado. Queremos todos los términos hasta $a^2$. Entonces en
el primer término debes usar $z$ con su corrección, y en el segundo basta con
$z^2 \approx a^2$:

$$
\begin{aligned}
z \mp \frac{z^2}{2^{5/2}} &\approx a \pm \frac{a^2}{2^{3/2}} \mp \frac{a^2}{2^{5/2}} \\
&= a \pm \frac{a^2}{2^{3/2}} \left( 1 - \frac{1}{2} \right) \\
&= a \pm \frac{a^2}{2^{5/2}}.
\end{aligned}
$$

El resultado es

$$
\boxed{U \approx \frac{3}{2}\, N k_B T \left\{ 1 \pm \frac{1}{2^{5/2}}\, \frac{\lambda^3 N/V}{2S + 1} \right\}} \tag{98}
$$

El principio de exclusión aumenta la energía de los fermiones. La de los bosones
disminuye.

{{< svg src="energia.svg" alt="Energía dividida entre tres medios de N k T contra la cantidad a. La línea clásica vale siempre uno. La curva de fermiones sube casi en línea recta y la de bosones baja. La primera corrección, a trazos, coincide con las curvas cuando a es pequeña." caption="Energía de un gas ideal comparada con la clásica. Las líneas continuas son el cálculo exacto y las líneas a trazos son la primera corrección." >}}

Piensa en lo que dice esta fórmula. Las partículas no interactúan, así que toda
la energía es cinética. Aun así, dos gases a la misma temperatura tienen
energías cinéticas medias distintas. Los efectos cuánticos rompen la
equipartición. Si tratas una mezcla de ³He y ⁴He como dos gases ideales a la
misma temperatura, un átomo de ³He tiene en promedio más energía cinética que
uno de ⁴He.

### La ecuación de estado

Por último, calculemos el gran potencial:

$$
\begin{aligned}
\Phi &= \mp k_B T \sum_{\vec{k}, s} \ln\left( 1 \pm e^{-\beta (\epsilon_k - \mu)} \right) \\
&= \mp k_B T\, \alpha V \int_0^{\infty} \sqrt{\epsilon}\, \ln\left( 1 \pm e^{-\beta (\epsilon - \mu)} \right) d\epsilon.
\end{aligned} \tag{99}
$$

Integra por partes. Toma

$$
u = \ln\left( 1 \pm e^{-\beta (\epsilon - \mu)} \right), \qquad dv = \sqrt{\epsilon}\, d\epsilon.
$$

Entonces

$$
du = \frac{\mp\beta}{e^{\beta (\epsilon - \mu)} \pm 1}\, d\epsilon = \mp\beta\, \bar{n}(\epsilon)\, d\epsilon, \qquad v = \frac{2}{3}\, \epsilon^{3/2}.
$$

El término de los extremos es cero:

$$
\left[ \frac{2}{3}\, \epsilon^{3/2} \ln\left( 1 \pm e^{-\beta (\epsilon - \mu)} \right) \right]_0^{\infty} = 0.
$$

En $\epsilon = 0$ lo anula el factor $\epsilon^{3/2}$, y en el infinito lo anula
la exponencial.

Las notas originales terminan aquí, a mitad de la cuenta. Lo que sigue completa
el cálculo. Queda la integral de $-v\, du$:

$$
\Phi = \mp k_B T\, \alpha V \int_0^{\infty} \frac{2}{3}\, \epsilon^{3/2} \left( \pm\beta\, \bar{n}(\epsilon) \right) d\epsilon.
$$

Los signos se combinan en un solo signo menos, y $k_B T \beta = 1$:

$$
\Phi = -\frac{2}{3}\, \alpha V \int_0^{\infty} \epsilon^{3/2}\, \bar{n}(\epsilon)\, d\epsilon = -\frac{2}{3}\, U.
$$

Como $\Phi = -pV$,

$$
\boxed{pV = \frac{2}{3}\, U}
$$

No hicimos ninguna aproximación en este paso. La relación vale para un gas ideal
clásico, de bosones o de fermiones. Con la energía (98) obtienes la ecuación de
estado:

$$
\boxed{pV \approx N k_B T \left\{ 1 \pm \frac{1}{2^{5/2}}\, \frac{\lambda^3 N/V}{2S + 1} \right\}}
$$

A la misma temperatura y densidad, un gas de fermiones ejerce más presión que
uno clásico, y uno de bosones ejerce menos. En el gas de ⁴He de la tabla, el
cambio es de unas 6 partes en 10 millones. Por eso la ley de los gases ideales
funciona sin saber nada de mecánica cuántica.
