---
title: "El gas ideal con niveles cuánticos"
description:
  "Los niveles de energía de una partícula en una caja, la densidad de estados,
  el calor específico de los gases diatómicos y la paradoja de Gibbs."
lead:
  "Los niveles de energía de una partícula en una caja, la densidad de estados,
  el calor específico de los gases diatómicos y la paradoja de Gibbs."
date: 2026-12-10T11:20:00-05:00
draft: false
weight: 90
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 9 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. El manuscrito salta de la (55) a la (66).
También está disponible la [transcripción en
inglés]({{< relref "/apuntes/física-estadística/landi/landi-09" >}}).

El gas ideal se puede estudiar en tres niveles:

1. **Clásico.** Es el del [capítulo
   6]({{< relref "/apuntes/física-estadística/6-formalismo-de-gibbs" >}}).
2. **Ligeramente cuántico.** Los niveles de energía salen de la mecánica
   cuántica, pero las partículas todavía son distinguibles. Es el tema de este
   capítulo.
3. **Cuántico.** También tiene en cuenta que las partículas son indistinguibles.
   Landi lo deja para el final del curso.

## Cómo aproximar una suma por una integral

En este capítulo vas a convertir varias sumas en integrales. Practica primero
con la **fórmula de Stirling**, que aproxima $\ln N!$ cuando $N$ es grande.

El logaritmo convierte el producto en una suma:

$$
\ln N! = \ln\left[N(N-1)\cdots 1\right] = \sum_{n=1}^{N} \ln n.
$$

La idea es escribirla como una suma de Riemann:

$$
\int_a^b f(x)\, dx \approx \sum_{n=1}^{N} \Delta x\, f(x_n).
$$

Define $x_n = n/N$. Entonces $\ln n = \ln N + \ln x_n$ y

$$
\ln N! = N \ln N + \sum_{n=1}^{N} \ln x_n.
$$

Los puntos $x_n$ están separados por $\Delta x = 1/N$, que es muy pequeño si $N$
es grande. Multiplica la suma que queda por $1 = N \Delta x$:

$$
\sum_{n=1}^{N} \ln x_n = N \sum_{n=1}^{N} \Delta x \ln x_n \approx N \int_0^1
\ln x\, dx.
$$

Los límites salen de $n = 1$, que da $x = 1/N \approx 0$, y de $n = N$, que da
$x = 1$.

{{< svg src="suma-riemann.svg" alt="La curva del logaritmo entre 0 y 1, negativa, con diez rectángulos de igual ancho que cuelgan del eje y llegan hasta la curva." caption="La suma para N = 10. Cada rectángulo mide 1/N de ancho. Con más rectángulos, el área total se acerca a la integral." >}}

La integral se resuelve por partes:

$$
\int_0^1 \ln x\, dx = \left[x \ln x - x\right]_0^1 = -1.
$$

El resultado es la fórmula de Stirling:

$$
\boxed{\ln N! \approx N \ln N - N} \tag{0}
$$

Para $N = 10^4$ el error ya es menor que $0.01\,\%$. En un gas, $N \sim
10^{23}$.

El truco siempre es el mismo: busca la separación entre los puntos, multiplica
por un $1$ que la contenga y reemplaza la suma por una integral.

## La ecuación de Schrödinger

En mecánica cuántica, los observables se convierten en **operadores**. El
hamiltoniano de una partícula en una dimensión es

$$
\hat{H} = \frac{\hat{p}^2}{2m} + V(x), \tag{1}
$$

donde el momento es ahora el operador

$$
\hat{p} = -i\hbar \frac{\partial}{\partial x}. \tag{2}
$$

Los operadores llevan un sombrero y actúan sobre una **función de onda**
$\psi(x)$. El resultado es otra función:

$$
\hat{p}\psi = -i\hbar \frac{\partial \psi}{\partial x}. \tag{3}
$$

Si aplicas $\hat{p}$ dos veces obtienes $\hat{p}^2 = -\hbar^2\,
\partial^2/\partial x^2$. Por lo tanto,

$$
\hat{H}\psi = -\frac{\hbar^2}{2m} \frac{\partial^2 \psi}{\partial x^2} +
V(x)\psi(x). \tag{4}
$$

Una matriz hace algo parecido: actúa sobre un vector y produce otro vector. El
caso más importante es cuando el vector que sale es un múltiplo del que entra:

$$
A x = \lambda x. \tag{5}
$$

Aquí $x$ es un autovector y $\lambda$ es su autovalor. Con el hamiltoniano se
hace lo mismo:

$$
\hat{H}\psi = E\psi. \tag{6}
$$

La función $\psi$ es una **autofunción** y $E$ es una **autoenergía**. Esos
valores de $E$ son los niveles de energía que necesita la distribución de Gibbs.

### Las autofunciones del momento

Empieza por el momento, que es más sencillo:

$$
\hat{p}\psi = \lambda\psi. \tag{7}
$$

Con la ecuación (2), esto es

$$
\frac{\partial \psi}{\partial x} = \frac{i\lambda}{\hbar}\psi. \tag{8}
$$

La derivada de $\psi$ es una constante por $\psi$, así que la solución es una
exponencial, $\psi = e^{i\lambda x/\hbar}$. Conviene llamar $k = \lambda/\hbar$
y escribir

$$
\psi_k(x) = e^{ikx}. \tag{9}
$$

Entonces

$$
\boxed{\hat{p}\psi_k(x) = \hbar k\, \psi_k(x)} \tag{10}
$$

Los autovalores del momento son $\hbar k$. Por ahora, $k$ puede ser cualquier
número real. Se llama **número de onda** y tiene unidades de 1/longitud.

### La partícula en una caja periódica

La densidad de probabilidad de encontrar la partícula en $x$ es

$$
P(x) = |\psi(x)|^2, \tag{11}
$$

y debe estar normalizada:

$$
\int_{-\infty}^{\infty} |\psi(x)|^2\, dx = 1. \tag{12}
$$

Las funciones $e^{ikx}$ no lo cumplen. Como $|e^{ikx}|^2 = 1$, la integral es
infinita. No hay ningún error en el cálculo: $e^{ikx}$ es una onda plana y ocupa
todo el espacio.

Para evitar el problema, supón que la partícula está en una caja de longitud $L$
con **condiciones de contorno periódicas**:

$$
\boxed{\psi(x + L) = \psi(x)} \tag{13}
$$

Es como si el final de la caja estuviera unido al comienzo. Así, todos los
puntos de la caja siguen siendo equivalentes. Ahora basta con normalizar entre
$0$ y $L$. Como $\int_0^L |e^{ikx}|^2\, dx = L$, las funciones normalizadas son

$$
\boxed{\psi_k(x) = \frac{1}{\sqrt{L}}\, e^{ikx}} \tag{14}
$$

La condición (13) exige además que $e^{ik(x+L)} = e^{ikx}$, es decir,

$$
e^{ikL} = 1. \tag{15}
$$

Esto solo ocurre si $kL$ es un múltiplo entero de $2\pi$:

$$
\boxed{k = \frac{2\pi n}{L}, \qquad n = 0, \pm 1, \pm 2, \ldots} \tag{16}
$$

El momento $\hbar k$ quedó **cuantizado**. Los valores permitidos de $k$ están
separados por

$$
\Delta k = \frac{2\pi}{L}, \tag{17}
$$

así que en una caja grande están muy juntos.

{{< svg src="valores-k.svg" alt="Un eje k con cinco puntos a igual distancia: menos 4π/L, menos 2π/L, 0, 2π/L y 4π/L." caption="Los valores permitidos de k. La separación Δk disminuye cuando la caja crece." >}}

Esta cuantización es un truco matemático, igual que la caja periódica. Es muy
cómodo y se usa también en los libros avanzados de materia condensada y de
física de partículas. En resumen:

$$
\boxed{\begin{aligned} \hat{p}\psi_k &= \hbar k\, \psi_k \\ \psi_k(x) &=
\frac{1}{\sqrt{L}}\, e^{ikx} \\ k &= \frac{2\pi n}{L}, \quad n = 0, \pm 1, \pm
2, \ldots \end{aligned}} \tag{18}
$$

### La energía de una partícula libre

Dentro de la caja no hay potencial, de modo que

$$
\hat{H} = \frac{\hat{p}^2}{2m}, \tag{19}
$$

y buscas las soluciones de

$$
\hat{H}\psi = E\psi. \tag{20}
$$

Ya las conoces. Si $x$ es autovector de una matriz $A$ con autovalor $\lambda$,
también es autovector de $cA^2$, con autovalor $c\lambda^2$. Aquí pasa lo mismo
con $\hat{p}$:

$$
\hat{H}\psi_k = \frac{\hat{p}}{2m}\left(\hat{p}\psi_k\right) = \frac{\hbar
k}{2m}\, \hat{p}\psi_k = \frac{\hbar^2 k^2}{2m}\, \psi_k.
$$

Las funciones $\psi_k$ también son autofunciones de $\hat{H}$, con energías

$$
\boxed{E_k = \frac{\hbar^2 k^2}{2m}} \tag{21}
$$

Esto vale solo para la partícula libre. Si hubiera un potencial $V(x)$, al
aplicar $\hat{H}$ a $\psi_k$ saldría el factor $\hbar^2 k^2/2m + V(x)$. Ese
factor depende de $x$, así que no es un autovalor.

### Relaciones de dispersión

La ecuación (21) es el primer ejemplo de una **relación de dispersión**:

$$
\boxed{\begin{aligned} &\text{relación de dispersión:} \\ &\text{la energía en
función del momento} \end{aligned}} \tag{22}
$$

Con $p = \hbar k$, la de una partícula no relativista es

$$
E = \frac{p^2}{2m}. \tag{23}
$$

La de los fotones es

$$
\omega = c|k|. \tag{24}
$$

Aquí aparecen $\omega$ y $k$ en lugar de $E$ y $p$, pero $E = \hbar\omega$ y
$p = \hbar k$. Por eso la ecuación (24) dice lo mismo que

$$
\boxed{E = c|p|} \tag{25}
$$

Esta es la relación de una partícula **sin masa**, o ultrarrelativista. El caso
general contiene a las dos:

$$
\boxed{E = \sqrt{m^2c^4 + p^2c^2}} \tag{26}
$$

Si $pc \gg mc^2$, se reduce a la ecuación (25). Si $pc \ll mc^2$, se reduce a la
ecuación (23) más la energía en reposo $mc^2$, que es una constante.

{{< svg src="dispersion.svg" alt="Tres curvas de energía contra momento. La relativista empieza en 1, sigue al principio a la parábola no relativista y después se acerca a la recta sin masa." caption="La energía E/mc² en función del momento p/mc. La curva no relativista incluye la energía en reposo." >}}

En un sólido, los átomos cambian la relación de dispersión de los electrones. Un
ejemplo muy común es

$$
E = \text{const} \cdot (1 - \cos ka), \tag{27}
$$

donde $a$ es la distancia entre átomos vecinos. Si $ka \ll 1$, la energía es
proporcional a $k^2$, como en una partícula libre. Para valores grandes de $ka$
es muy distinta.

El **grafeno**, una lámina de carbono de un átomo de espesor, es un caso
extremo. La interacción con los iones de carbono cambia la relación de los
electrones de la forma (23) a la forma (25):

$$
\boxed{\text{electrón en grafeno:} \quad E \simeq \text{const} \times |p|}
\tag{28}
$$

Los electrones del grafeno se mueven casi como partículas sin masa. De ahí
vienen prácticamente todas sus propiedades especiales.

## De una a tres dimensiones

En tres dimensiones el hamiltoniano es

$$
\hat{H} = \frac{\hat{p}_x^2 + \hat{p}_y^2 + \hat{p}_z^2}{2m}. \tag{29}
$$

Las autofunciones son el producto de las de cada dirección:

$$
\boxed{\psi_{\vec{k}}(\vec{r}) = \frac{1}{\sqrt{V}}\, e^{i\vec{k} \cdot
\vec{r}}} \tag{30}
$$

donde $V = L^3$ es el volumen de la caja. Cada componente del momento cumple

$$
\hat{p}_i \psi_{\vec{k}} = \hbar k_i\, \psi_{\vec{k}}, \qquad i = x, y, z,
\tag{31}
$$

y cada componente de $\vec{k}$ tiene su propio número entero:

$$
k_i = \frac{2\pi}{L}\, n_i, \qquad n_i = 0, \pm 1, \pm 2, \ldots \tag{32}
$$

Las energías son

$$
\boxed{E_{\vec{k}} = \frac{\hbar^2}{2m}\left(k_x^2 + k_y^2 + k_z^2\right)}
\tag{33}
$$

Cada estado queda definido por los tres números cuánticos $(k_x, k_y, k_z)$.

## La función de partición

Pon la partícula en contacto con un baño a temperatura $T$. La función de
partición es la suma sobre todos los estados:

$$
Z_1 = \sum_{k_x, k_y, k_z} e^{-\beta\hbar^2 (k_x^2 + k_y^2 + k_z^2)/2m}.
\tag{34}
$$

La exponencial de una suma es un producto, así que $Z_1$ es el producto de tres
sumas iguales, una por dirección. Para calcular una de ellas, usa el truco del
comienzo. La separación entre los valores de $k_x$ es $\Delta k_x = 2\pi/L$.
Multiplica por $1 = (L/2\pi)\Delta k_x$:

$$
\begin{aligned} \sum_{k_x} e^{-\beta\hbar^2 k_x^2/2m} &= \frac{L}{2\pi}
\sum_{k_x} \Delta k_x\, e^{-\beta\hbar^2 k_x^2/2m} \\ &\approx \frac{L}{2\pi}
\int_{-\infty}^{\infty} e^{-\beta\hbar^2 k_x^2/2m}\, dk_x. \end{aligned}
$$

Es una integral gaussiana:

$$
\int_{-\infty}^{\infty} e^{-ax^2}\, dx = \sqrt{\frac{\pi}{a}}. \tag{35}
$$

Con $a = \beta\hbar^2/2m$, cada suma vale

$$
\frac{L}{2\pi} \left(\frac{2\pi m}{\beta\hbar^2}\right)^{1/2} =
\frac{L}{2\pi\hbar} \left(2\pi m k_B T\right)^{1/2}.
$$

El producto de las tres es

$$
\boxed{Z_1 = \frac{V}{(2\pi\hbar)^3} \left(2\pi m k_B T\right)^{3/2}} \tag{36}
$$

### El significado de h³

El resultado clásico del [capítulo
6]({{< relref "/apuntes/física-estadística/6-formalismo-de-gibbs" >}}) era casi
igual:

$$
Z_1^c = V \left(2\pi m k_B T\right)^{3/2}. \tag{37}
$$

Solo falta el factor $(2\pi\hbar)^3 = h^3$. Ese factor tiene una interpretación
física. La función de partición clásica es

$$
Z_1^c = \int e^{-\beta H}\, d^3r\, d^3p, \tag{38}
$$

y tiene unidades: las de (posición × momento)³, que son las de $h^3$. Esto es
incómodo, porque $F = -k_B T \ln Z$ y el logaritmo debería recibir un número sin
unidades. La versión cuántica, $Z = \sum_n e^{-\beta E_n}$, no tiene ese
problema.

La comparación sugiere que $h^3$ es la unidad natural de volumen en el espacio
de fases: cada estado cuántico ocupa un volumen $h^3$. El principio de
incertidumbre de Heisenberg, $\Delta x\, \Delta p \sim h$, apunta a lo mismo.

Muchos textos corrigen la teoría clásica «a mano» y definen

$$
Z_1^c = \int e^{-\beta H}\, \frac{d^3r\, d^3p}{h^3}. \tag{39}
$$

A Landi no le gusta esta solución. Si no quieres los defectos de la teoría
clásica, usa la teoría cuántica. Corregirla a mano hace que los cálculos
parezcan arbitrarios y confunde el papel de $Z$ como constante de normalización
de la densidad de probabilidad.

El factor $h^3$ no cambia la energía interna ni la capacidad calorífica. A la
entropía solo le suma una constante, y a la energía libre, un término
proporcional a $T$.

## La densidad de estados

Hay otra forma de calcular $Z_1$. El resultado es el mismo, pero el método sirve
para muchos otros problemas.

En la suma (34), los números $k_x$, $k_y$ y $k_z$ solo aparecen dentro de la
energía $E_{\vec{k}}$. Como los valores de $\vec{k}$ están muy juntos, los de la
energía también. Entonces puedes cambiar la suma sobre $\vec{k}$ por una
integral sobre $E$. Para cualquier función $f$:

$$
\boxed{\sum_{k_x, k_y, k_z} f(E_{\vec{k}}) \approx \int_0^{\infty} D(E) f(E)\,
dE} \tag{40}
$$

La función $D(E)$ se llama **densidad de estados**. El número de estados con
energía entre $E$ y $E + dE$ es $D(E)\, dE$.

Para hallarla, convierte primero la suma en una integral sobre $\vec{k}$, con un
factor $L/2\pi$ por dirección:

$$
\sum_{k_x, k_y, k_z} f(E_{\vec{k}}) \approx \frac{V}{(2\pi)^3} \int
f(E_{\vec{k}})\, d^3k.
$$

La energía depende solo del módulo $k = |\vec{k}|$. En coordenadas esféricas, la
integral sobre los ángulos da $4\pi$:

$$
\frac{V}{(2\pi)^3} \int f(E_{\vec{k}})\, d^3k = \frac{V}{(2\pi)^3}\, 4\pi
\int_0^{\infty} f(E_k)\, k^2\, dk.
$$

Ahora cambia la variable $k$ por $E = \hbar^2 k^2/2m$:

$$
k = \frac{(2m)^{1/2}}{\hbar} \sqrt{E}, \qquad dk = \frac{(2m)^{1/2}}{\hbar}
\frac{dE}{2\sqrt{E}}.
$$

De aquí sale

$$
k^2\, dk = \frac{1}{2} \frac{(2m)^{3/2}}{\hbar^3} \sqrt{E}\, dE.
$$

Al juntar los factores y comparar con la ecuación (40), obtienes

$$
\boxed{D(E) = \frac{V}{4\pi^2} \frac{(2m)^{3/2}}{\hbar^3} \sqrt{E}} \tag{41}
$$

{{< svg src="densidad-estados.svg" alt="La densidad de estados empieza en cero y crece como la raíz cuadrada de la energía. Una franja angosta bajo la curva marca un intervalo dE." caption="La densidad de estados de una partícula libre en tres dimensiones. El área de la franja es el número de estados en el intervalo dE." >}}

Cuanto mayor es la energía, más estados hay disponibles. La función de partición
queda

$$
Z_1 = \int_0^{\infty} e^{-\beta E} D(E)\, dE. \tag{42}
$$

Puedes comprobar que da lo mismo que antes. Como

$$
\int_0^{\infty} e^{-\beta E} \sqrt{E}\, dE = \frac{\sqrt{\pi}}{2\beta^{3/2}},
$$

resulta

$$
Z_1 = \frac{V}{8\pi^{3/2}} \frac{(2m)^{3/2}}{\hbar^3 \beta^{3/2}} =
\frac{V}{(2\pi\hbar)^3} \left(2\pi m k_B T\right)^{3/2},
$$

que es la ecuación (36).

## Gases con estructura interna

Para $N$ partículas distinguibles que no interactúan,

$$
Z = Z_1^N = \frac{V^N}{(2\pi\hbar)^{3N}} \left(2\pi m k_B T\right)^{3N/2}.
\tag{43}
$$

La energía interna es $U = -\partial \ln Z/\partial \beta$. Solo importa el
factor que depende de la temperatura, $\beta^{-3N/2}$:

$$
U = \frac{3N}{2}\, k_B T. \tag{44}
$$

La capacidad calorífica es $C = \partial U/\partial T = 3Nk_B/2$ y el calor
específico por partícula es

$$
c = \frac{C}{N} = \frac{3}{2}\, k_B. \tag{45}
$$

Compara con los valores medidos a 300 K. Para los gases monoatómicos:

| Gas | $c$ (J/mol K) | $c/k_B$ |
| --- | ------------: | ------: |
| He  |          12.5 |   1.503 |
| Ar  |          12.5 |   1.503 |
| Xe  |          12.7 |   1.528 |
| Kr  |          12.3 |   1.480 |

Todos están muy cerca de $3/2$. Pero los gases diatómicos dan valores más altos:

| Gas | $c$ (J/mol K) | $c/k_B$ |
| --- | ------------: | ------: |
| H₂  |         20.18 |   2.427 |
| CO  |          20.2 |    2.43 |
| N₂  |          19.9 |    2.39 |
| Cl₂ |          25.4 |    3.06 |

En el manuscrito, el cloro tiene 24.1 J/mol K, que no corresponde a 3.06. Aquí
la tabla usa 25.4, el valor que sí corresponde.

Estos gases también son ideales. En un gas ideal puedes despreciar las
interacciones **entre** las moléculas, y eso siempre se consigue con un gas
suficientemente diluido. La diferencia tiene que venir de la **estructura
interna** de cada molécula. Una molécula diatómica puede rotar y vibrar.

{{< svg src="molecula.svg" alt="Dos moléculas de dos átomos. En la primera, dos flechas curvas muestran que gira alrededor de un punto entre los átomos. En la segunda, el enlace es un resorte y los átomos se acercan y se alejan." caption="Los dos movimientos internos de una molécula diatómica." >}}

### Por qué no cuentan los electrones

Un átomo de helio también tiene estructura interna: sus electrones podrían
guardar energía en los estados excitados. ¿Por qué no se nota en el calor
específico?

Recuerda el sistema de dos niveles del [capítulo
7]({{< relref "/apuntes/física-estadística/7-sistemas-cuánticos" >}}), con
energías $0$ y $\epsilon$. Su calor específico es

$$
c = k_B \left(\frac{\epsilon}{k_B T}\right)^2 \frac{e^{\epsilon/k_B
T}}{\left(e^{\epsilon/k_B T} + 1\right)^2}. \tag{46}
$$

Tiene un máximo de $0.44\, k_B$ en $k_B T \approx 0.42\, \epsilon$. Si $k_B T
\ll \epsilon$, casi nunca se ocupa el estado excitado y el sistema no puede
guardar energía térmica. En ese límite el $1$ del denominador no importa:

$$
c \simeq k_B \left(\frac{\epsilon}{k_B T}\right)^2 e^{-\epsilon/k_B T}.
$$

La exponencial domina sobre el factor que la acompaña:

$$
\boxed{c \sim e^{-\epsilon/k_B T} \quad \text{si} \quad k_B T \ll \epsilon}
\tag{47}
$$

Para que un grado de libertad contribuya, $k_B T$ debe ser comparable con la
separación $\epsilon$ entre sus niveles. Conviene recordar este número:

$$
\boxed{T = 300\ \text{K} \quad \Rightarrow \quad k_B T = 0.026\ \text{eV}}
\tag{48}
$$

Los niveles electrónicos de un átomo están separados por energías del orden de 1
eV. Entonces $k_B T/\epsilon \sim 0.026$, y la ecuación (46) da $c/k_B \sim
10^{-14}$. Por eso los electrones no cuentan.

Con la energía cinética no hay ese problema. La separación entre sus niveles
depende de $\Delta k = 2\pi/L$, que es diminuta en una caja grande. Para un
átomo de helio en una caja de 1 cm, la primera energía por encima de cero es del
orden de $10^{-18}$ eV. Los niveles son casi continuos y es muy fácil
excitarlos.

### La vibración

La vibración de una molécula es un oscilador armónico, con energías

$$
E_{\text{vib}} = \hbar\omega\left(n + \frac{1}{2}\right), \qquad n = 0, 1, 2,
\ldots
$$

Para el CO, $\hbar\omega$ es del orden de 0.2 eV. A 300 K,

$$
\frac{k_B T}{\hbar\omega} \simeq \frac{0.026}{0.2} = 0.13.
$$

El calor específico del oscilador, también del [capítulo
7]({{< relref "/apuntes/física-estadística/7-sistemas-cuánticos" >}}), se parece
al de dos niveles:

$$
c = k_B \left(\frac{\hbar\omega}{k_B T}\right)^2 \frac{e^{\hbar\omega/k_B
T}}{\left(e^{\hbar\omega/k_B T} - 1\right)^2}. \tag{49}
$$

Con estos números, $c \approx 0.027\, k_B$. A temperatura ambiente, la vibración
del CO casi no contribuye. No puede explicar el salto de $1.5$ a cerca de $2.5$.

El cloro es distinto. Su molécula es más pesada y su enlace es más débil, así
que vibra con una energía menor, de unos 0.07 eV. La ecuación (49) da entonces
cerca de $0.57\, k_B$. Por eso su calor específico es mayor que el de los otros
gases de la tabla.

### La rotación

Queda la rotación. La energía de un cuerpo con momento angular $L$ es

$$
E_{\text{rot}} = \frac{L^2}{2I}, \tag{50}
$$

donde $I$ es el momento de inercia. Para dos masas $m_1$ y $m_2$ separadas por
una distancia $r_0$,

$$
I = \frac{m_1 m_2}{m_1 + m_2}\, r_0^2. \tag{51}
$$

En el CO, las masas son 12 y 16 g/mol. La masa reducida es 6.9 g/mol, es decir,
$1.15 \times 10^{-26}$ kg por molécula. La distancia entre los átomos es $r_0
\approx 1.13 \times 10^{-10}$ m. Por lo tanto,

$$
I \approx 1.5 \times 10^{-46}\ \text{kg m}^2.
$$

En mecánica cuántica, los autovalores de $\hat{L}^2$ son $\hbar^2 \ell(\ell +
1)$, con $\ell = 0, 1, 2, \ldots$ Las energías de rotación son entonces

$$
E_{\text{rot}} = \frac{\hbar^2}{2I}\, \ell(\ell + 1).
$$

Para el CO,

$$
\frac{\hbar^2}{2I} \approx 3.7 \times 10^{-23}\ \text{J} \approx 0.00023\
\text{eV}. \tag{52}
$$

Esta energía es mucho menor que la de vibración y también mucho menor que $k_B
T$. A temperatura ambiente, las moléculas guardan bastante energía en la
rotación y casi nada en la vibración.

{{< svg src="escalas.svg" alt="Un eje logarítmico de energía. La rotación está cerca de 0.0002 eV, la energía térmica a 300 K en 0.026 eV, la vibración en 0.2 eV y los electrones en 1 eV." caption="Las energías del CO comparadas con la energía térmica. Solo la rotación queda muy por debajo." >}}

## El calor específico de la rotación

Las energías son

$$
E_\ell = \frac{\hbar^2}{2I}\, \ell(\ell + 1), \qquad \ell = 0, 1, 2, \ldots
\tag{53}
$$

El momento angular tiene además otro número cuántico, que no cambia la energía:

$$
m_\ell = -\ell, -\ell + 1, \ldots, \ell - 1, \ell. \tag{54}
$$

Cada nivel $E_\ell$ contiene entonces $2\ell + 1$ estados. La función de
partición suma sobre todos ellos:

$$
Z_{\text{rot}} = \sum_{\ell, m_\ell} e^{-\beta E_\ell} = \sum_{\ell=0}^{\infty}
(2\ell + 1)\, e^{-\beta E_\ell}, \tag{55}
$$

es decir,

$$
Z_{\text{rot}} = \sum_{\ell=0}^{\infty} (2\ell + 1)\,
e^{-\beta\hbar^2 \ell(\ell + 1)/2I}. \tag{66}
$$

Esta suma no tiene una fórmula sencilla. Pero a 300 K el número que multiplica a
$\ell(\ell + 1)$ es muy pequeño:

$$
\frac{\beta\hbar^2}{2I} \approx \frac{0.00023}{0.026} \approx 0.0088 \ll 1.
\tag{67}
$$

Por eso puedes aproximarla por una integral. Define

$$
x_\ell = \frac{\beta\hbar^2}{2I}\, \ell(\ell + 1).
$$

La separación entre dos valores seguidos es

$$
\Delta x_\ell = x_{\ell+1} - x_\ell = \frac{\beta\hbar^2}{2I}\, 2(\ell + 1).
$$

Despeja un $1$ de esta igualdad y ponlo dentro de la suma:

$$
Z_{\text{rot}} = \frac{2I}{\beta\hbar^2} \sum_{\ell=0}^{\infty} \frac{2\ell +
1}{2(\ell + 1)}\, e^{-x_\ell}\, \Delta x_\ell.
$$

Los términos importantes llegan hasta $x_\ell \sim 1$, que en el CO corresponde
a $\ell \sim 10$. Para esos valores, la fracción es casi $1$. Por ejemplo, con
$\ell = 10$ es $21/22$. Si la reemplazas por $1$, queda una suma de Riemann:

$$
Z_{\text{rot}} \approx \frac{2I}{\beta\hbar^2} \int_0^{\infty} e^{-x}\, dx.
$$

La integral vale $1$. Entonces

$$
\boxed{Z_{\text{rot}} = \frac{2I}{\beta\hbar^2}} \tag{68}
$$

Para el CO a 300 K, esta fórmula da 113.6 y la suma exacta da 114.0.

Como $Z_{\text{rot}}$ es proporcional a $1/\beta$, la energía media de rotación
es

$$
U_{\text{rot}} = -\frac{\partial}{\partial\beta} \ln Z_{\text{rot}} =
\frac{1}{\beta} = k_B T, \tag{69}
$$

y su contribución al calor específico es

$$
c_{\text{rot}} = \frac{\partial U_{\text{rot}}}{\partial T} = k_B. \tag{70}
$$

El calor específico total de la molécula diatómica es

$$
c = \frac{3}{2}\, k_B + k_B = \frac{5}{2}\, k_B, \tag{71}
$$

muy cerca de los valores medidos para H₂, CO y N₂.

### La escalera del calor específico

Cada movimiento empieza a contribuir cuando $k_B T$ se acerca a la separación
entre sus niveles. Por eso el calor específico sube por escalones:

- A temperaturas muy bajas solo cuenta la traslación: $3/2$.
- Después se suma la rotación: $5/2$.
- A temperaturas muy altas se suma la vibración, que también aporta $k_B$:
  $7/2$.

{{< svg src="calor-diatomico.svg" alt="El calor específico en unidades de la constante de Boltzmann contra la temperatura en escala logarítmica. Vale 3/2 por debajo de 1 K, sube a 5/2 cerca de 2 K, sigue plano hasta unos 300 K y llega a 7/2 cerca de 10 000 K." caption="El calor específico en unidades de la constante de Boltzmann, calculado con las energías del CO de este capítulo. La temperatura está en kelvin y en escala logarítmica. El punto marca los 300 K." >}}

La curva es la de un gas ideal. El CO real deja de ser un gas mucho antes de
llegar al primer escalón, y a temperaturas muy altas sus moléculas se rompen.

## El calor específico del aluminio

La ecuación (47) también aparece en los sólidos. Landi muestra las mediciones de
[N. E. Phillips, Phys. Rev. **114**, 676 (1959)](https://doi.org/10.1103/PhysRev.114.676),
que midió la capacidad calorífica del aluminio entre 0.1 y 2 K.

Por debajo de unos 1.2 K, el aluminio es superconductor. Para excitar sus
electrones hace falta una energía mínima $\epsilon$, llamada **brecha**. Por eso
el calor específico cae como $e^{-\epsilon/k_B T}$ cuando $T$ baja.

Un campo magnético de 300 gauss destruye la superconductividad. La brecha
desaparece y el calor específico pasa a ser una recta.

{{< svg src="aluminio.svg" alt="El calor específico contra la temperatura. Con campo magnético es una recta que sale del origen. Sin campo es casi cero a temperaturas bajas, cruza la recta, llega a más del doble de ella en la temperatura crítica y ahí cae de golpe a la recta." caption="El calor específico de los electrones de un superconductor, calculado con la teoría BCS. No son los datos de Phillips. Por encima de la temperatura crítica, las dos curvas coinciden." >}}

Medir el calor específico es entonces una forma de saber si un material tiene
una brecha y de estimar su tamaño.

## La paradoja de Gibbs

Vuelve al gas monoatómico y calcula su entropía. De la ecuación (43), con
$2\pi\hbar = h$, sale la energía libre:

$$
F = -k_B T \ln Z = -Nk_B T \ln\left[\frac{V}{h^3} \left(2\pi m k_B
T\right)^{3/2}\right].
$$

Como $S = (U - F)/T$ y $U = 3Nk_B T/2$,

$$
S = \frac{3}{2} Nk_B + Nk_B \ln\left[\frac{V}{h^3} \left(2\pi m k_B
T\right)^{3/2}\right]. \tag{72}
$$

Si separas el volumen,

$$
\boxed{\begin{aligned} S = {} & Nk_B \ln V \\ & {} + \frac{3}{2} Nk_B \left[1 +
\ln\left(\frac{2\pi m k_B T}{h^2}\right)\right] \end{aligned}} \tag{73}
$$

Aquí hay un problema. La energía es **extensiva**: si multiplicas el número de
partículas y el volumen por $\alpha$, la energía también se multiplica por
$\alpha$:

$$
U(\alpha N, \alpha V) = \alpha\, U(N, V). \tag{74}
$$

La entropía (73) no cumple eso, por culpa del término $N \ln V$.

### Quitar una pared

Un ejemplo muestra por qué es grave. Una pared divide una caja en dos mitades
iguales. Cada una tiene $N$ partículas del mismo gas en un volumen $V$, a la
misma temperatura. Ahora quita la pared.

{{< svg src="paradoja.svg" alt="A la izquierda, una caja dividida por una pared, con N partículas y volumen V en cada lado. A la derecha, la misma caja sin la pared, con 2N partículas y volumen 2V." caption="Al quitar la pared entre dos mitades iguales del mismo gas, nada cambia a escala macroscópica." >}}

Según la ecuación (73), la entropía aumenta:

$$
\Delta S = 2Nk_B \ln(2V) - 2Nk_B \ln V = 2Nk_B \ln 2.
$$

Pero no pasó nada. Si vuelves a poner la pared, recuperas el estado inicial. La
entropía no debería cambiar. Esta es la **paradoja de Gibbs**.

### La corrección

Landi cuenta que Boltzmann fue el primero en notar que esto se arregla si sumas
a mano el término $-k_B \ln N!$. Con la fórmula de Stirling,

$$
-k_B \ln N! \approx -Nk_B \ln N + Nk_B.
$$

En lugar de la ecuación (73) obtienes

$$
\boxed{\begin{aligned} S = {} & Nk_B \ln\left(\frac{V}{N}\right) + \frac{5}{2}
Nk_B \\ & {} + \frac{3}{2} Nk_B \ln\left(\frac{2\pi m k_B T}{h^2}\right)
\end{aligned}} \tag{75}
$$

Es la **ecuación de Sackur-Tetrode**. Ahora el volumen aparece solo en el
cociente $V/N$, que no cambia si multiplicas $N$ y $V$ por $\alpha$. Por lo
tanto, $S(\alpha N, \alpha V) = \alpha\, S(N, V)$.

En el ejemplo de la pared, $2V/2N = V/N$ y $\Delta S = 0$, como debe ser.

### De dónde sale el factorial

El término $k_B \ln N!$ tiene un significado físico: las partículas son
**indistinguibles**.

Llama

$$
y_i = (\vec{r}_i, \vec{p}_i) \tag{76}
$$

al microestado de la partícula $i$. La probabilidad de Gibbs es

$$
P(y_1, \ldots, y_N) = \frac{e^{-\beta H(y_1, \ldots, y_N)}}{Z}, \tag{77}
$$

con

$$
Z = \int e^{-\beta H}\, dy_1 \cdots dy_N. \tag{78}
$$

Toma tres partículas. $P(y_1, y_2, y_3)$ es la probabilidad de que la partícula
1 esté en $y_1$, la 2 en $y_2$ y la 3 en $y_3$. Ningún experimento puede medir
eso, porque las partículas no llevan etiquetas. Solo puedes saber que una está
en $y_1$, otra en $y_2$ y otra en $y_3$.

Para obtener esa probabilidad, suma todas las formas de repartir las tres
partículas entre los tres microestados:

$$
\begin{aligned} & P(y_1, y_2, y_3) + P(y_1, y_3, y_2) + P(y_2, y_1, y_3) \\ & {} +
P(y_3, y_2, y_1) + P(y_2, y_3, y_1) + P(y_3, y_1, y_2). \end{aligned}
$$

Son $3! = 6$ formas, y todas describen la misma situación física. Si integras
sobre todos los valores de $y_1$, $y_2$ y $y_3$, cuentas cada situación $3!$
veces. Con $N$ partículas la cuentas $N!$ veces. Para contarla una sola vez,
divide:

$$
\boxed{Z = \frac{Z_1^N}{N!}} \tag{79}
$$

La energía libre es entonces

$$
F = -Nk_B T \ln Z_1 + k_B T \ln N!,
$$

y en $S = (U - F)/T$ aparece justo el término $-k_B \ln N!$. La energía interna
y el calor específico no cambian, porque $N!$ no depende de la temperatura.

En resumen, si las partículas son indistinguibles, la función de partición lleva
un factor $1/N!$ para contar bien los estados.

Este factor es una aproximación. Funciona cuando hay muchos más estados
disponibles que partículas, de modo que casi nunca coinciden dos en el mismo
estado. En el helio a 300 K y presión atmosférica hay unos 300 000 estados por
partícula, $Z_1/N$, y la aproximación es excelente. A temperaturas muy bajas o
densidades muy altas deja de valer, y hace falta el gas ideal cuántico, el
tercer nivel de la lista del comienzo.
