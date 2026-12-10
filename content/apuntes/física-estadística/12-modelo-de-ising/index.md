---
title: "Ferromagnetismo y modelo de Ising"
description:
  "Por qué un imán pierde su magnetización al calentarse: el modelo de Ising en
  una dimensión, la matriz de transferencia, el campo medio y la teoría de
  Landau."
lead:
  "Por qué un imán pierde su magnetización al calentarse: el modelo de Ising en
  una dimensión, la matriz de transferencia, el campo medio y la teoría de
  Landau."
date: 2026-12-10T12:10:00-05:00
draft: false
weight: 120
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 12 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas de Gabriel Landi (Universidade de São Paulo). Se publica con su
permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del original. Las ecuaciones conservan los números del original,
que en este capítulo empiezan con 3, para que puedas compararlas. También está
disponible la [transcripción en
inglés]({{< relref "/apuntes/física-estadística/landi/landi-12" >}}).

En los capítulos anteriores las partículas casi no se hablaban entre sí. Aquí
cada espín influye en sus vecinos, y de esa influencia sale algo nuevo: una
**transición de fase**.

En este capítulo medimos la temperatura en unidades de energía, es decir, $k_B =
1$ y $\beta = 1/T$.

## El ferromagnetismo

En algunos materiales, sobre todo los que contienen hierro, cobalto o níquel,
los espines de los electrones tienden a apuntar en la misma dirección. Por eso
el material tiene magnetización incluso sin campo magnético. Esto es el
**ferromagnetismo**. Su origen es un efecto cuántico, la **interacción de
intercambio**, que depende de cuánto se superponen las funciones de onda de
electrones vecinos.

El orden disminuye cuando sube la temperatura. A la **temperatura crítica**
$T_c$, o **temperatura de Curie**, la magnetización desaparece. Por debajo de
$T_c$ el material es ferromagnético. Por encima se comporta como los
paramagnetos del [capítulo
7]({{< relref "/apuntes/física-estadística/7-sistemas-cuánticos" >}}).

{{< svg src="magnetizacion.svg" alt="La magnetización empieza en su valor máximo a temperatura cero, baja cada vez más rápido y llega a cero en la temperatura crítica." caption="Magnetización de un ferromagneto sin campo. En la temperatura crítica se anula." >}}

La tabla muestra valores aproximados para algunos materiales. $\mu$ es el
momento magnético por átomo, en magnetones de Bohr, y $H_c$ es el campo
coercitivo, que definimos más abajo.

| Material | Temperatura crítica (K) | $\mu$ ($\mu_B$) | $H_c$ (kA/m) |
| -------- | ----------------------: | --------------: | -----------: |
| Fe₃O₄    |                     858 |                 |              |
| Fe       |                    1043 |            2.22 |         0.16 |
| Co       |                    1400 |            1.72 |          0.8 |
| Ni       |                     627 |             0.6 |        0.056 |
| EuO      |                      69 |                 |              |
| Nd₂Fe₁₄B |                     585 |                 |          900 |
| Gd       |                     292 |                 |              |

La magnetita, Fe₃O₄, fue el primer material magnético que se conoció. En rigor
es ferrimagnética, pero la idea es la misma. El gadolinio tiene una temperatura
crítica de 19 °C: es ferromagnético en un día frío y paramagnético en un día
caluroso.

### El lazo de histéresis

Para las aplicaciones importa sobre todo cómo cambia la magnetización $M$ con el
campo $H$ por debajo de $T_c$. La curva típica es un **lazo de histéresis**.

{{< svg src="lazo.svg" alt="Lazo de magnetización contra campo: la curva 1 sale del origen, la curva 2 baja desde la saturación y cruza el eje vertical en la remanencia y el horizontal en el campo coercitivo, y la curva 3 regresa por la derecha." caption="Lazo de histéresis. La curva 1 es la primera magnetización, la 2 corresponde a bajar el campo y la 3 a subirlo de nuevo." >}}

1. Tomas una muestra sin magnetizar y aplicas un campo. La magnetización crece
   hasta saturarse.
2. Reduces el campo. Cuando llega a cero, $M$ no vuelve a cero: se queda en un
   valor llamado **remanencia**. Para anular $M$ necesitas un campo en sentido
   opuesto, el **campo coercitivo** $H_c$.
3. Subes otra vez el campo y la magnetización regresa por otro camino.

«Histéresis» significa retraso: la magnetización va siempre detrás del campo. En
un paramagneto, en cambio, cada campo determina una sola magnetización.

El campo coercitivo mide cuánto resiste un imán a que lo desmagneticen. El
Nd₂Fe₁₄B, desarrollado en 1982, es un imán **duro**: su $H_c$ es más de 5000
veces el del hierro y equivale a un campo $\mu_0 H_c$ de más de 1 T. Por eso se
usa, por ejemplo, en los motores de los autos eléctricos.

### Dominios e interacción dipolar

La interacción de intercambio alinea los espines, pero no prefiere ninguna
dirección. Sin embargo, la forma de la muestra importa mucho. En la aguja de una
brújula, la magnetización tiende a quedarse a lo largo de la aguja.

La causa es la **interacción dipolar**. Cada espín es un dipolo magnético y
produce un campo que actúa sobre todos los demás. Esta interacción no hace falta
para que exista la transición de fase, pero dentro de la fase ferromagnética
compite con el intercambio:

- A distancias muy cortas gana el intercambio, y los espines apuntan todos en la
  misma dirección.
- A distancias mayores, tener todo el material alineado cuesta mucha energía
  dipolar. El material se divide en **dominios magnéticos**, cada uno con su
  propia dirección.

Lo que mides es la suma de todos los dominios. En el campo coercitivo esa suma
es cero.

Si aplicas un campo a un trozo de hierro y lo retiras, la muestra queda
magnetizada. Pero el hierro es **blando**: un golpe de martillo basta para que
los dominios vuelvan a formarse y la magnetización se pierda. Para conseguir un
imán duro hay que lograr que cambiar la dirección de los espines cueste energía.
Antes se aprovechaba la forma, como en los imanes en U. En el Nd₂Fe₁₄B se
aprovecha la estructura cristalina. La mayor parte del momento magnético viene
del hierro, y el neodimio y el boro dan lugar a un cristal en el que los espines
prefieren un eje. Esto se llama **anisotropía magnetocristalina**.

### El plan

El **modelo de Ising** es el modelo más simple del ferromagnetismo. Wilhelm Lenz
lo propuso en 1920 y se lo dio como tema de tesis a su estudiante Ernst Ising.
En una dimensión la solución exacta es sencilla, y la veremos aquí. En dos
dimensiones también existe, pero es bastante más complicada. En tres dimensiones
nadie la ha encontrado.

Después estudiaremos una aproximación, el **campo medio**, que aparece en muchas
otras áreas de la física.

## El modelo de Ising en una dimensión

Toma una cadena de $N$ sitios con un espín en cada uno. El hamiltoniano es

$$
H = -J \sum_{i=1}^{N-1} \sigma_i^z \sigma_{i+1}^z, \tag{3.1}
$$

donde $\sigma_i^z$ es la matriz de Pauli del sitio $i$. Por ahora no hay campo
magnético. Suponemos $J > 0$, que favorece a los vecinos alineados, y una cadena
abierta, con dos extremos.

{{< svg src="cadena.svg" alt="Cadena de seis sitios unidos por enlaces J, con los sitios n menos uno, n y n más uno marcados." caption="Cada espín vale +1 o −1 e interactúa solo con sus vecinos." >}}

El hamiltoniano ya es diagonal en la base $|\sigma_1, \ldots, \sigma_N\rangle$,
con $\sigma_i = \pm 1$. Sus energías son

$$
E = -J \sum_{i=1}^{N-1} \sigma_i \sigma_{i+1}. \tag{3.2}
$$

Hay $N$ espines, pero solo $N - 1$ enlaces. La energía más baja se obtiene con
todos los espines hacia arriba, o todos hacia abajo:

$$
E_{\text{gs}} = -(N-1) J. \tag{3.3}
$$

El estado fundamental es ferromagnético. La pregunta es si el orden sobrevive a
una temperatura mayor que cero. Para responderla necesitamos la función de
partición

$$
Z = \text{tr}(e^{-\beta H}) = \sum_{\sigma_1, \ldots, \sigma_N} e^{-\beta E}. \tag{3.4}
$$

La suma tiene $2^N$ términos. Como los espines interactúan, $Z$ ya no es el
producto de las funciones de partición de cada partícula.

En este caso hay un truco. Suma primero sobre el último espín, $\sigma_N$, que
aparece en un solo enlace:

$$
\sum_{\sigma_N} e^{\beta J \sigma_{N-1} \sigma_N} = 2\cosh(\beta J \sigma_{N-1}) = 2\cosh(\beta J).
$$

El último paso usa que el coseno hiperbólico es par y que $\sigma_{N-1} = \pm
1$. El resultado no depende de $\sigma_{N-1}$, así que sale de la suma:

$$
Z = 2\cosh(\beta J) \sum_{\sigma_1, \ldots, \sigma_{N-1}} e^{\beta J (\sigma_1\sigma_2 + \ldots + \sigma_{N-2}\sigma_{N-1})}.
$$

Queda la función de partición de una cadena con $N - 1$ espines. Al repetir el
procedimiento obtienes un factor $2\cosh(\beta J)$ por cada enlace. Al final
queda la suma sobre $\sigma_1$, que da 2:

$$
\boxed{Z = 2\,[2\cosh(\beta J)]^{N-1}} \tag{3.5}
$$

### ¿Están todos alineados?

Con todos los espines hacia arriba la energía es $-(N-1)J$, y la probabilidad de
ese estado es

$$
P(\text{todos arriba}) = \frac{1}{2} \left( \frac{e^{\beta J}}{2\cosh(\beta J)} \right)^{N-1}. \tag{3.6}
$$

Por simetría, la probabilidad de que todos apunten hacia abajo es la misma.

{{< svg src="todos-arriba.svg" alt="Cinco curvas que parten de un medio a temperatura cero. Cuanto mayor es N, antes y más bruscamente caen a cero." caption="Probabilidad de que todos los espines apunten hacia arriba, ecuación (3.6), para N = 2, 5, 10, 100 y 10⁸." >}}

Al crecer $N$, la caída es más brusca y ocurre a una temperatura más baja. En el
límite $N \to \infty$ la probabilidad es cero a cualquier temperatura $T > 0$ y
salta a $1/2$ en $T = 0$. Esto sugiere que cualquier temperatura destruye el
orden. Para confirmarlo hay que mirar las cantidades termodinámicas.

### Propiedades térmicas

Para $N$ grande podemos cambiar $N - 1$ por $N$. Entonces

$$
\begin{aligned}
F &= -T\ln Z = -T\ln 2 - NT\ln[2\cosh(J/T)], \\
U &= -\frac{\partial}{\partial\beta} \ln Z = -NJ\tanh(J/T), \\
C &= \frac{\partial U}{\partial T} = N \left(\frac{J}{T}\right)^2 \text{sech}^2(J/T).
\end{aligned}
$$

La entropía es $S = (U - F)/T$:

$$
S = \ln 2 + N \left[ \ln[2\cosh(J/T)] - \frac{J}{T}\tanh(J/T) \right].
$$

{{< svg src="termica.svg" alt="La energía sube desde menos uno hacia cero, la capacidad calorífica tiene un máximo cerca de 0.83 y la entropía crece desde cero hasta el logaritmo de 2." caption="Energía, capacidad calorífica y entropía por espín, sin campo." >}}

Todas las curvas son suaves: no hay transición de fase a $T > 0$. La capacidad
calorífica tiene un máximo cerca de $T = 0.83\,J$, pero no diverge.

El término $\ln 2$ de la entropía es despreciable frente al que crece con $N$,
pero tiene un significado. En $T = 0$ la entropía es el logaritmo de la
degeneración del estado fundamental, como vimos en el [capítulo
8]({{< relref "/apuntes/física-estadística/8-leyes-de-la-termodinámica" >}}).
Aquí hay dos estados fundamentales: todos arriba o todos abajo. En el otro
extremo, cuando $T \to \infty$, los $2^N$ estados son igual de probables y la
entropía tiende a $N\ln 2$.

¿Y la magnetización? La fórmula $M = -\partial F/\partial h$ no sirve todavía,
porque $F$ no contiene $h$. Si calculas el promedio de

$$
\mathcal{M} = \sum_{n=1}^{N} \sigma_n
$$

obtienes cero: a cada estado con $\mathcal{M}$ positivo le corresponde otro con
el signo contrario y la misma probabilidad. Para saber si hay orden debemos
aplicar un campo y ver qué queda cuando lo retiramos. Lo haremos más adelante.

### De enlaces a sitios

La ecuación (3.5) se parece mucho a la función de partición de espines
independientes en un campo, $Z = [2\cosh(\beta h)]^N$. No es una coincidencia.
Define las variables

$$
\tau_1 = \sigma_1, \qquad \tau_n = \sigma_n \sigma_{n-1} \quad (n = 2, \ldots, N).
$$

También valen $\pm 1$. Como $\sigma_n^2 = 1$, la transformación se invierte con
facilidad:

$$
\sigma_n = \tau_n \tau_{n-1} \ldots \tau_2 \tau_1.
$$

Con estas variables la energía es una suma de términos independientes:

$$
E = -J(\tau_2 + \tau_3 + \ldots + \tau_N).
$$

Cada **enlace** se convirtió en un **sitio**. Es un ejemplo de **transformación
de dualidad**: la cadena equivale a $N - 1$ espines libres en un «campo
magnético» $J$. La función de partición se factoriza,

$$
\begin{aligned}
Z &= \left( \sum_{\tau_1} 1 \right) \left( \sum_{\tau_2} e^{\beta J \tau_2} \right) \ldots \left( \sum_{\tau_N} e^{\beta J \tau_N} \right) \\
&= 2\,[2\cosh(\beta J)]^{N-1},
\end{aligned}
$$

y recuperamos la ecuación (3.5).

### Función de correlación

La función de correlación $\langle \sigma_n \sigma_{n+r} \rangle$ mide cuánto
sabe un espín de otro que está a $r$ sitios de distancia. Con las variables
$\tau$ el cálculo es corto. Como $\sigma^2 = 1$, puedes insertar los espines
intermedios:

$$
\begin{aligned}
\sigma_n \sigma_{n+r} &= (\sigma_n \sigma_{n+1})(\sigma_{n+1}\sigma_{n+2}) \ldots (\sigma_{n+r-1}\sigma_{n+r}) \\
&= \tau_{n+1}\tau_{n+2} \ldots \tau_{n+r}.
\end{aligned}
$$

Las $\tau$ son independientes, así que el promedio del producto es el producto
de los promedios. Cada uno vale

$$
\langle \tau \rangle = \frac{e^{\beta J} - e^{-\beta J}}{2\cosh(\beta J)} = \tanh(\beta J).
$$

Por lo tanto

$$
\boxed{\langle \sigma_n \sigma_{n+r} \rangle = \tanh^r(J/T)} \tag{3.7}
$$

La correlación decae de forma exponencial con la distancia. Se suele escribir
como $e^{-r/\xi}$, donde $\xi$ es la **longitud de correlación**. En nuestro
caso

$$
\xi = -\frac{1}{\ln\tanh(J/T)}. \tag{3.8}
$$

{{< svg src="correlacion.svg" alt="Puntos que bajan de 1 a casi 0 entre las distancias 0 y 20. Una línea marca la longitud de correlación, 3.7." caption="Correlación entre dos espines a distancia r, con J/T = 1. En la longitud de correlación ha bajado a 1/e." >}}

Cuando $T \to 0$, la longitud de correlación diverge: dos espines muy lejanos
quedan perfectamente correlacionados. Esa correlación de largo alcance es la
señal del orden ferromagnético, que aquí solo existe en $T = 0$.

### Susceptibilidad

En el capítulo 7 vimos que la susceptibilidad mide las fluctuaciones de la
magnetización:

$$
\chi = -\frac{\partial^2 F}{\partial h^2} = \frac{1}{T} \left[ \langle \mathcal{M}^2 \rangle - \langle \mathcal{M} \rangle^2 \right].
$$

Sin campo $\langle \mathcal{M} \rangle = 0$. Al desarrollar el cuadrado de
$\mathcal{M}$ aparece la función de correlación:

$$
\chi = \frac{1}{T} \sum_{n,m} \langle \sigma_n \sigma_m \rangle.
$$

Los $N$ términos con $n = m$ valen 1. Los demás dependen solo de la distancia
$r$, y cada distancia aparece unas $2N$ veces, una por cada lado. Para $N$
grande,

$$
\chi = \frac{N}{T} \left[ 1 + 2\sum_{r=1}^{\infty} \tanh^r(\beta J) \right].
$$

Es una serie geométrica que converge porque $\tanh(\beta J) < 1$. El resultado
es

$$
\chi = \frac{N}{T} \, \frac{1 + \tanh(J/T)}{1 - \tanh(J/T)} = \frac{N}{T} \, e^{2J/T}. \tag{3.9}
$$

{{< svg src="divergencia.svg" alt="En escala logarítmica, la susceptibilidad y la longitud de correlación crecen sin límite cuando la temperatura baja a cero." caption="Susceptibilidad por espín (línea continua) y longitud de correlación (a trazos), en escala logarítmica. Las dos divergen cuando la temperatura tiende a cero." >}}

Sin interacción, $J = 0$, queda la ley de Curie, $\chi = N/T$. Con interacción,
la susceptibilidad crece mucho más rápido al enfriar.

## La matriz de transferencia

Ahora aplicamos un campo $h$. Conviene cerrar la cadena en un anillo, de modo
que $\sigma_{N+1} = \sigma_1$. La energía es

$$
E = -J \sum_{n=1}^{N} \sigma_n \sigma_{n+1} - h \sum_{n=1}^{N} \sigma_n \tag{3.10}
$$

y la función de partición es

$$
Z = \sum_{\sigma_1, \ldots, \sigma_N} \exp\left( \beta J \sum_{n=1}^{N} \sigma_n\sigma_{n+1} + \beta h \sum_{n=1}^{N} \sigma_n \right). \tag{3.11}
$$

El truco anterior ya no funciona. Usaremos la **matriz de transferencia**, un
método que sirve también para otros modelos. Define la función

$$
V(\sigma_1, \sigma_2) = \exp\left( \beta J \sigma_1\sigma_2 + \frac{\beta h}{2}(\sigma_1 + \sigma_2) \right). \tag{3.12}
$$

El campo de cada sitio se reparte entre sus dos enlaces. Así, $Z$ es una suma de
productos:

$$
Z = \sum_{\sigma_1, \ldots, \sigma_N} V(\sigma_1, \sigma_2)\, V(\sigma_2, \sigma_3) \ldots V(\sigma_N, \sigma_1). \tag{3.13}
$$

Compara esto con la traza del cubo de una matriz $A$:

$$
\text{tr}(A^3) = \sum_{i,j,k} A_{i,j}\, A_{j,k}\, A_{k,i}.
$$

Tiene la misma estructura: cada índice aparece dos veces y el último se une con
el primero. Por eso podemos leer $V(\sigma_i, \sigma_j)$ como los elementos de
una matriz. Cada espín toma dos valores, así que la matriz es de $2 \times 2$:

$$
\begin{aligned}
V &= \begin{pmatrix} V(1,1) & V(1,-1) \\ V(-1,1) & V(-1,-1) \end{pmatrix} \\
&= \begin{pmatrix} e^{\beta(J+h)} & e^{-\beta J} \\ e^{-\beta J} & e^{\beta(J-h)} \end{pmatrix}.
\end{aligned} \tag{3.14}
$$

Repartimos el campo entre los dos enlaces para que $V$ fuera simétrica. La
función de partición es simplemente

$$
Z = \text{tr}(V^N). \tag{3.15}
$$

La matriz $V$ lleva la información de un sitio al siguiente, y de ahí viene su
nombre.

Faltan dos resultados del álgebra lineal. La traza de una matriz es la suma de
sus autovalores, y los autovalores de $V^N$ son los de $V$ elevados a la $N$. La
ecuación característica de $V$ es

$$
\lambda^2 - 2\lambda e^{\beta J}\cosh(\beta h) + e^{2\beta J} - e^{-2\beta J} = 0,
$$

y sus soluciones son

$$
\lambda_\pm = e^{\beta J}\cosh(\beta h) \pm \sqrt{e^{-2\beta J} + e^{2\beta J}\sinh^2(\beta h)}. \tag{3.16}
$$

Entonces

$$
Z = \lambda_+^N + \lambda_-^N = \lambda_+^N \left[ 1 + \left( \frac{\lambda_-}{\lambda_+} \right)^N \right]. \tag{3.17}
$$

Como $\lambda_- < \lambda_+$, el segundo término desaparece en el límite
termodinámico $N \to \infty$:

$$
\boxed{Z = \lambda_+^N} \tag{3.18}
$$

Esta idea vale para cualquier problema que se resuelva con una matriz de
transferencia: _la función de partición es el mayor autovalor elevado a la $N$_.
Se parece al resultado $Z = Z_1^N$ de las partículas independientes, aunque aquí
las partículas sí interactúan.

De forma explícita,

$$
Z = \left[ e^{\beta J}\cosh(\beta h) + \sqrt{e^{-2\beta J} + e^{2\beta J}\sinh^2(\beta h)} \right]^N. \tag{3.19}
$$

Cuando $h \to 0$ y $N$ es grande recuperas la ecuación (3.5). La energía libre
es

$$
F = -NT\ln\lambda_+ \tag{3.20}
$$

y la magnetización por espín, $m = M/N$, resulta

$$
\boxed{m = -\frac{1}{N}\frac{\partial F}{\partial h} = \frac{e^{\beta J}\sinh(\beta h)}{\sqrt{e^{-2\beta J} + e^{2\beta J}\sinh^2(\beta h)}}} \tag{3.21}
$$

{{< svg src="campo.svg" alt="Dos curvas de magnetización contra campo que pasan por el origen. La de espines acoplados sube mucho más rápido que la de espines libres." caption="Magnetización de la cadena, ecuación (3.21), sin interacción y con βJ = 1." >}}

Si $J = 0$ queda $m = \tanh(\beta h)$, el resultado de los espines
independientes. La interacción hace que la curva suba más rápido, pero $m$
siempre tiende a cero cuando $h \to 0$. Esto demuestra que la cadena no es
ferromagnética a ninguna temperatura $T > 0$.

### Matrices de 2 × 2 con matrices de Pauli

Para calcular correlaciones necesitamos también los autovectores de $V$. Con
matrices de $2 \times 2$ conviene usar las matrices de Pauli, porque cualquiera
se puede escribir como

$$
A = a_0 + \vec{a} \cdot \vec{\sigma}, \tag{3.22}
$$

donde $\vec{a} \cdot \vec{\sigma} = a_x\sigma_x + a_y\sigma_y + a_z\sigma_z$. Si
$\vec{a}$ es real, con módulo $a$ y dirección $\vec{n} = \vec{a}/a$, queda

$$
A = a_0 + a\,(\vec{n} \cdot \vec{\sigma}). \tag{3.23}
$$

Los autovectores de $A$ son los de

$$
\vec{n} \cdot \vec{\sigma} = \begin{pmatrix} n_z & n_x - i n_y \\ n_x + i n_y & -n_z \end{pmatrix},
$$

cuyos autovalores son $\pm 1$. Los autovalores de $A$ son entonces

$$
a_0 \pm a. \tag{3.24}
$$

Escribe $\vec{n}$ en coordenadas esféricas: $n_x = \sin\theta\cos\phi$, $n_y =
\sin\theta\sin\phi$ y $n_z = \cos\theta$. Los autovectores son

$$
\begin{aligned}
|v_+\rangle &= \begin{pmatrix} \cos(\theta/2) \\ e^{i\phi}\sin(\theta/2) \end{pmatrix}, \\
|v_-\rangle &= \begin{pmatrix} -e^{-i\phi}\sin(\theta/2) \\ \cos(\theta/2) \end{pmatrix}.
\end{aligned} \tag{3.25}
$$

### Autovectores de la matriz de transferencia

La matriz (3.14) tiene esa forma:

$$
V = e^{\beta J}\cosh(\beta h) + e^{-\beta J}\sigma_x + e^{\beta J}\sinh(\beta h)\,\sigma_z. \tag{3.26}
$$

Aquí $a_0 = e^{\beta J}\cosh(\beta h)$, y el módulo $a$ es la raíz de la
ecuación (3.16), así que los autovalores coinciden. No hay componente $y$, por
lo que $\phi = 0$. El ángulo $\theta$ cumple

$$
\tan\theta = \frac{e^{-2\beta J}}{\sinh(\beta h)}, \tag{3.27}
$$

y los autovectores son

$$
|v_+\rangle = \begin{pmatrix} \cos(\theta/2) \\ \sin(\theta/2) \end{pmatrix}, \qquad |v_-\rangle = \begin{pmatrix} -\sin(\theta/2) \\ \cos(\theta/2) \end{pmatrix}. \tag{3.28}
$$

### Otra forma de calcular la magnetización

El promedio de un espín es

$$
\langle \sigma_1 \rangle = \frac{1}{Z} \sum_{\sigma_1, \ldots, \sigma_N} \sigma_1 V(\sigma_1, \sigma_2) \ldots V(\sigma_N, \sigma_1).
$$

Multiplicar por $\sigma_1$ equivale a cambiar la primera matriz $V$ por
$\sigma_z V$. Para un sitio cualquiera,

$$
\langle \sigma_n \rangle = \frac{1}{Z}\,\text{tr}(V^{n-1}\sigma_z V^{N-n+1}). \tag{3.29}
$$

La traza no cambia si permutas sus factores de forma cíclica, así que

$$
\langle \sigma_n \rangle = \frac{1}{Z}\,\text{tr}(\sigma_z V^N). \tag{3.30}
$$

El resultado no depende de $n$: todos los sitios del anillo son equivalentes.
Calcula la traza en la base de autovectores de $V$. Cuando $N \to \infty$ solo
sobrevive el término con $\lambda_+$, y queda

$$
\boxed{\langle \sigma_n \rangle = \langle v_+|\sigma_z|v_+ \rangle} \tag{3.31}
$$

Esta fórmula dice algo profundo. A la izquierda hay un promedio térmico de una
cadena muy larga. A la derecha hay un valor esperado cuántico de un solo sistema
de dos niveles, como si $|v_+\rangle$ fuera su estado fundamental. La matriz de
transferencia cambió un problema térmico en una dimensión por un problema
cuántico con una dimensión menos. En dos dimensiones ocurre algo parecido, pero
la matriz lleva de una fila a la siguiente. Si cada fila tiene $N$ espines, la
matriz es de $2^N \times 2^N$.

Comprobemos que el resultado es el mismo de antes:

$$
\langle \sigma_n \rangle = \cos^2(\theta/2) - \sin^2(\theta/2) = \cos\theta,
$$

que coincide con la ecuación (3.21). El ángulo $\theta$ tiene entonces un
significado físico: su coseno es la magnetización.

### Correlaciones con campo

Con el mismo razonamiento,

$$
\langle \sigma_n \sigma_{n+r} \rangle = \frac{1}{Z}\,\text{tr}(\sigma_z V^r \sigma_z V^{N-r}).
$$

En el límite $N \to \infty$ queda

$$
\langle \sigma_n \sigma_{n+r} \rangle = \frac{\langle v_+|\sigma_z V^r \sigma_z|v_+ \rangle}{\lambda_+^r}. \tag{3.32}
$$

Para terminar usa que $\sigma_z|v_+\rangle = \cos\theta\,|v_+\rangle -
\sin\theta\,|v_-\rangle$. Obtienes

$$
\langle \sigma_n \sigma_{n+r} \rangle = \cos^2\theta + \left( \frac{\lambda_-}{\lambda_+} \right)^r \sin^2\theta. \tag{3.33}
$$

Para dos espines muy lejanos queda $\cos^2\theta$, que es el producto de sus
promedios. Si lo restas obtienes la **correlación conectada**:

$$
\begin{aligned}
G(r) &= \langle \sigma_n\sigma_{n+r} \rangle - \langle \sigma_n \rangle \langle \sigma_{n+r} \rangle \\
&= \left( \frac{\lambda_-}{\lambda_+} \right)^r \sin^2\theta.
\end{aligned} \tag{3.34}
$$

Cuando $h \to 0$ el ángulo es $\theta = \pi/2$, el cociente
$\lambda_-/\lambda_+$ es $\tanh(\beta J)$ y recuperas la ecuación (3.7).

## El argumento de Peierls

Hacia 1925 Ising encontró que la cadena no tiene transición de fase, salvo en
$T = 0$, y concluyó que tampoco la habría en más dimensiones. Esa conclusión es
falsa: la dimensión importa mucho. Rudolf Peierls lo explicó en 1936 con un
argumento sencillo.

Parte del estado fundamental, con todos los espines hacia arriba, y voltea un
bloque de $L$ espines. ¿Conviene formar ese dominio? A temperatura finita el
sistema no busca la menor energía, sino la menor energía _libre_, $F = U - TS$.

### En una dimensión

{{< svg src="dominio-1d.svg" alt="Cadena de flechas hacia arriba con un bloque de flechas hacia abajo de longitud L." caption="Un dominio de longitud L en una cadena. Solo se rompen dos enlaces." >}}

Cada borde del dominio cuesta una energía $2J$, y hay dos bordes. La energía es
$E_0 + 4J$ para cualquier tamaño, donde $E_0$ es la del estado fundamental. Si
dejas fijo un extremo, el otro puede estar en cualquiera de unos $L$ sitios. El
número de configuraciones es del orden de $L$ y la entropía es $S \sim \ln L$:

$$
F = E_0 + 4J - T\ln L.
$$

El costo no crece con $L$, pero la entropía sí. A cualquier temperatura $T > 0$
existe un tamaño a partir del cual formar el dominio reduce la energía libre. El
orden no puede sobrevivir.

### En dos dimensiones

{{< svg src="dominio-2d.svg" alt="Red cuadrada de flechas hacia arriba con una isla irregular de flechas hacia abajo rodeada por una línea." caption="Un dominio en dos dimensiones. La energía que cuesta es proporcional a su perímetro, que aquí es L = 22." >}}

Ahora $L$ es el perímetro del dominio. Hay $L$ enlaces rotos y la energía es
$E_0 + 2JL$: crece con el tamaño. El número de contornos de perímetro $L$ es del
orden de $c^L$, con $c$ entre 2 y 3. La energía libre es

$$
F \simeq E_0 + 2JL - TL\ln c.
$$

Los dos términos crecen igual con $L$, así que gana el de mayor coeficiente. Si

$$
T > \frac{2J}{\ln c}
$$

conviene formar dominios cada vez más grandes y el orden se destruye. Si $T$ es
menor, el estado magnetizado resiste. Por lo tanto, a baja temperatura hay una
fase ferromagnética.

La estimación da una temperatura crítica entre $1.8\,J$ y $2.9\,J$. El valor
exacto para la red cuadrada es $2.269\,J$.

La mayor dimensión en la que un modelo no tiene transición de fase se llama
**dimensión crítica inferior**. Para el modelo de Ising es 1.

## La aproximación de campo medio

El campo medio es la aproximación más usada para sistemas que interactúan. En
ella se basan, por ejemplo, el método de Hartree-Fock para los electrones de
átomos y moléculas y la teoría BCS de la superconductividad.

Considera el modelo de Ising en una red de $d$ dimensiones: una cadena, una red
cuadrada, una red cúbica. La energía es

$$
E = -J \sum_{\langle i,j \rangle} \sigma_i\sigma_j - h \sum_i \sigma_i, \tag{3.35}
$$

donde $\langle i,j \rangle$ indica una suma sobre pares de vecinos.

{{< svg src="red.svg" alt="Red cuadrada con un sitio resaltado y dos de sus enlaces marcados, uno hacia la derecha y otro hacia arriba." caption="Si a cada sitio le asignas dos enlaces, uno a la derecha y otro hacia arriba, cuentas cada enlace de la red una sola vez." >}}

En dos dimensiones hay dos enlaces por sitio. En general hay $Nd$ enlaces, si la
red se cierra sobre sí misma. Queremos calcular

$$
Z = \sum_{\{\sigma\}} e^{-\beta E}, \tag{3.36}
$$

donde la suma recorre todas las configuraciones de los espines.

La idea es separar cada espín en su promedio y su **fluctuación**:

$$
\delta\sigma_i = \sigma_i - \langle \sigma_i \rangle. \tag{3.37}
$$

Todos los sitios son equivalentes, así que el promedio es el mismo en todos:

$$
\langle \sigma_i \rangle = m. \tag{3.38}
$$

El producto de dos vecinos es, sin aproximar nada,

$$
\sigma_i\sigma_j = m^2 + m(\delta\sigma_i + \delta\sigma_j) + \delta\sigma_i\,\delta\sigma_j.
$$

**La aproximación consiste en despreciar el último término.** Si las
fluctuaciones son pequeñas, su producto lo es todavía más. Entonces

$$
\sigma_i\sigma_j \simeq -m^2 + m(\sigma_i + \sigma_j).
$$

Al sumar sobre los $Nd$ enlaces, cada espín aparece $2d$ veces, una por cada
vecino. La energía queda

$$
E = JNdm^2 - (h + 2Jdm) \sum_i \sigma_i. \tag{3.39}
$$

Es la energía de $N$ espines _independientes_ en un campo efectivo $h + 2Jdm$.
Su función de partición ya la conocemos:

$$
Z = e^{-\beta JNdm^2} \left[ 2\cosh(\beta h + 2\beta Jdm) \right]^N. \tag{3.40}
$$

Falta encontrar $m$. Para espines independientes $\langle \sigma_i \rangle =
\tanh(\beta h)$. Aquí el campo es el efectivo y el promedio es el propio $m$, de
modo que

$$
\boxed{m = \tanh(\beta h + 2\beta Jdm)} \tag{3.41}
$$

Esta es la **ecuación de Curie-Weiss**. Es una ecuación _autoconsistente_: $m$
aparece en los dos lados.

Weiss llegó a ella en 1907 por otro camino. Supuso que cada espín siente, además
del campo externo, un «campo molecular» $\lambda m$ creado por todos los demás.
En nuestro modelo $\lambda = 2Jd$. Si ese campo fuera magnético, tendría que ser
enorme. Unos veinte años después, Heisenberg mostró que el origen es la
interacción de intercambio, que es electrostática. Aun así, la idea de Weiss es
valiosa porque describe una _retroalimentación_: los espines crean el campo que
los alinea.

### Sin campo

Con $h = 0$ la ecuación es

$$
m = \tanh(2\beta Jdm). \tag{3.42}
$$

Puedes resolverla con un gráfico: busca dónde se cortan la recta $m$ y la curva
$\tanh(2\beta Jdm)$.

{{< svg src="grafica.svg" alt="La recta m corta a la curva más empinada en tres puntos, y a las otras dos solo en el origen." caption="Solución gráfica de la ecuación (3.42) para 2βJd = 0.5, 1 y 2. Solo en el último caso hay soluciones distintas de cero." >}}

Todo depende de la pendiente de la curva en el origen. Para $x$ pequeño,

$$
\tanh(x) \simeq x - \frac{x^3}{3}, \tag{3.43}
$$

y la ecuación (3.42) se convierte en

$$
m \simeq 2\beta Jdm - \frac{(2\beta Jd)^3}{3}\,m^3. \tag{3.44}
$$

Una solución es siempre $m = 0$. Las otras cumplen

$$
\frac{(2\beta Jd)^3}{3}\,m^2 = 2\beta Jd - 1, \tag{3.45}
$$

y solo son reales y distintas de cero si $2\beta Jd > 1$. Esto define la
temperatura crítica

$$
\boxed{T_c = 2Jd} \tag{3.46}
$$

Crece con $J$, porque una interacción más fuerte resiste mejor la agitación
térmica. También crece con $d$, porque cada espín tiene más vecinos.

Compara este resultado con los exactos. En una dimensión el campo medio predice
$T_c = 2J$, pero ya sabemos que la cadena no tiene transición. En dos
dimensiones predice $4J$ en lugar de $2.269\,J$. Despreciar las fluctuaciones
exagera el orden, y el error es menor cuantos más vecinos hay.

{{< svg src="soluciones.svg" alt="Por encima de la temperatura crítica la única solución es cero. Por debajo aparecen dos ramas simétricas estables y la solución cero se vuelve inestable." caption="Soluciones de la ecuación (3.42). Por debajo de la temperatura crítica hay tres." >}}

Por debajo de $T_c$ hay tres soluciones. Más adelante veremos que $m = 0$ es
inestable. Las otras dos tienen el mismo tamaño y signos opuestos, porque arriba
y abajo son equivalentes. Cerca de $T_c$, la ecuación (3.45) da

$$
m^2 = \frac{3T^2}{T_c^3}\,(T_c - T) \qquad (T < T_c). \tag{3.47}
$$

¿Y las correlaciones? Escribe cada espín como promedio más fluctuación:

$$
\langle \sigma_n\sigma_{n+r} \rangle = \langle (m + \delta\sigma_n)(m + \delta\sigma_{n+r}) \rangle. \tag{3.48}
$$

El promedio de una fluctuación es cero y el producto de dos se desprecia. Queda

$$
\langle \sigma_n\sigma_{n+r} \rangle = m^2, \tag{3.49}
$$

sin ninguna dependencia de la distancia. Es el precio de la aproximación.

### Con campo

Despeja $h$ de la ecuación (3.41) y usa $2Jd = T_c$:

$$
h = -T_c m + T\tanh^{-1}(m). \tag{3.50}
$$

Es la **ecuación de estado** del sistema, como $pV = NT$ para el gas ideal. El
campo $h$ hace el papel de $-p$ y la magnetización $m$ el de $V/N$.

{{< svg src="con-campo.svg" alt="Sin campo la magnetización se anula en la temperatura crítica. Con un campo pequeño pasa suavemente por ella y deja una cola." caption="Magnetización contra temperatura sin campo y con un campo pequeño. El campo borra la transición." >}}

Cerca del punto crítico $m$ es pequeña y $\tanh^{-1}(m) \simeq m + m^3/3$.
Entonces

$$
h \simeq (T - T_c)\,m + \frac{T}{3}\,m^3. \tag{3.51}
$$

Justo en $T = T_c$ queda

$$
m = \left( \frac{3h}{T_c} \right)^{1/3}. \tag{3.52}
$$

La susceptibilidad por espín es

$$
\chi = \left. \frac{\partial m}{\partial h} \right|_{h=0}. \tag{3.53}
$$

Deriva la ecuación (3.51) respecto a $h$ y despeja:

$$
\chi = \frac{1}{(T - T_c) + Tm^2}. \tag{3.54}
$$

Por encima de $T_c$ tenemos $m = 0$ y resulta la **ley de Curie-Weiss**:

$$
\chi = \frac{1}{T - T_c} \qquad (T > T_c). \tag{3.55}
$$

El material es paramagnético, pero la interacción modifica la ley de Curie, que
era $\chi = 1/T$. En los materiales reales se mide $\chi = C/(T - \theta)$, con
$\theta$ cercana a $T_c$ pero no idéntica. Por debajo de $T_c$, la ecuación
(3.47) da, muy cerca del punto crítico,

$$
\chi = \frac{1}{2(T_c - T)} \qquad (T < T_c). \tag{3.56}
$$

{{< svg src="susceptibilidad.svg" alt="La susceptibilidad crece sin límite al acercarse a la temperatura crítica por los dos lados." caption="Susceptibilidad por espín, calculada con la ecuación de estado (3.50). Diverge a los dos lados de la temperatura crítica." >}}

### Energía y calor específico

El promedio de la energía (3.39) es

$$
U = -Nhm - NJdm^2. \tag{3.57}
$$

Sin campo, la capacidad calorífica es

$$
C = \frac{\partial U}{\partial T} = -NJd\,\frac{\partial m^2}{\partial T}. \tag{3.58}
$$

{{< svg src="calor.svg" alt="El calor específico crece desde cero hasta 1.5 en la temperatura crítica y allí cae de golpe a cero." caption="Calor específico por espín, c = C/N, en la aproximación de campo medio." >}}

Por debajo de $T_c$ el calor específico crece, porque $m^2$ cae cada vez más
rápido, y llega a $3/2$ por espín. Por encima $m = 0$ y el calor específico es
cero. En $T_c$ hay un salto, pero no una divergencia.

## Exponentes críticos y universalidad

La magnetización es un **parámetro de orden**: una cantidad que es cero en una
fase y distinta de cero en la otra. Cerca del punto crítico interesa _cómo_
tiende a cero, sin importar los prefactores. Se escribe

$$
m \sim (T_c - T)^\beta. \tag{3.59}
$$

El número $\beta$ es un **exponente crítico**. No tiene nada que ver con $1/T$:
por desgracia se usa la misma letra. Otras cantidades tienen sus propios
exponentes. La susceptibilidad, el calor específico y la longitud de correlación
se comportan como

$$
\chi \sim \frac{1}{|T - T_c|^\gamma}, \tag{3.60}
$$

$$
c \sim \frac{1}{|T - T_c|^\alpha}, \tag{3.61}
$$

$$
\xi \sim \frac{1}{|T - T_c|^\nu}, \tag{3.63}
$$

y justo en $T = T_c$ la magnetización depende del campo como

$$
m \sim |h|^{1/\delta}. \tag{3.62}
$$

Lo sorprendente es que, si las interacciones son de corto alcance, los
exponentes dependen _solo_ de las simetrías del modelo y de la dimensión. Esto
se llama **universalidad**. Por ejemplo, el modelo de Ising en una red cuadrada
y en una red triangular tiene distinta $T_c$, pero los mismos exponentes. Los
sistemas que comparten exponentes forman una **clase de universalidad**.

El campo medio define su propia clase. Sus exponentes aparecen también en
sistemas que no son magnéticos, siempre que se traten con la misma aproximación
y la transición sea del mismo tipo.

| Exponente | Campo medio | Ising 2D | Ising 3D |
| --------- | ----------: | -------: | -------: |
| $\alpha$  |           0 |        0 |    0.110 |
| $\beta$   |         1/2 |      1/8 |   0.3265 |
| $\gamma$  |           1 |      7/4 |   1.2372 |
| $\delta$  |           3 |       15 |    4.789 |
| $\nu$     |         1/2 |        1 |     0.63 |

Los valores vienen de _Elements of Phase Transitions and Critical Phenomena_, de
Nishimori y Ortiz. Los de dos dimensiones son exactos y los de tres son
numéricos. Puedes leer $\beta$, $\gamma$ y $\delta$ del campo medio en las
ecuaciones (3.47), (3.55) y (3.52). El valor $\alpha = 0$ significa cosas
distintas en cada caso: un salto en el campo medio y una divergencia logarítmica
en dos dimensiones. Para obtener $\nu$ hay que ir más allá de lo que hicimos
aquí, porque la ecuación (3.49) no contiene ninguna longitud.

## La energía libre de Landau

De la función de partición (3.40), con $2Jd = T_c$, sale la energía libre

$$
F = \frac{NT_c}{2}m^2 - NT\ln 2 - NT\ln\cosh\left( \frac{h + T_c m}{T} \right). \tag{3.64}
$$

Por espín, $f = F/N$, es

$$
f = \frac{T_c}{2}m^2 - T\ln 2 - T\ln\cosh\left( \frac{h + T_c m}{T} \right). \tag{3.65}
$$

Ahora la energía libre depende de $m$. En equilibrio, $m$ toma el valor que la
hace mínima, así que debe cumplir

$$
\frac{\partial f}{\partial m} = 0. \tag{3.66}
$$

Al derivar obtienes

$$
T_c m - T_c\tanh\left( \frac{h + T_c m}{T} \right) = 0, \tag{3.67}
$$

que es la ecuación de Curie-Weiss (3.41). Sus soluciones son los extremos de la
energía libre.

Cerca del punto crítico, $m$ y $h$ son pequeños. Usa el desarrollo

$$
\ln\cosh(x) \simeq \frac{x^2}{2} - \frac{x^4}{12}, \tag{3.68}
$$

conserva los términos hasta $m^4$ y solo el primer orden en $h$, y aproxima
$T_c/T \simeq 1$ en los coeficientes. Quita también $-T\ln 2$, que no depende de
$m$. El resultado es la **energía libre de Landau**:

$$
\boxed{f \simeq -mh + \frac{T - T_c}{2}\,m^2 + \frac{T_c}{12}\,m^4} \tag{3.69}
$$

{{< svg src="landau.svg" alt="Por encima de la temperatura crítica la energía libre tiene un solo mínimo en cero. Por debajo tiene un máximo en cero y dos mínimos simétricos." caption="Energía libre de Landau sin campo, por encima y por debajo de la temperatura crítica." >}}

La clave es el signo del término cuadrático:

- Si $T > T_c$, es positivo. El único mínimo está en $m = 0$.
- Si $T < T_c$, es negativo. Aparecen dos mínimos, en $m = \pm m^\ast$, que son
  las dos fases ferromagnéticas. El punto $m = 0$ es ahora un _máximo_, y por
  eso esa solución es inestable.

### Solo con simetrías

Landau llegó a esta expresión sin partir de ningún modelo. Usó dos ideas:

1. Cerca del punto crítico, la energía libre se puede desarrollar en potencias
   del parámetro de orden.
2. La energía libre debe tener las mismas simetrías que el hamiltoniano.

Sin campo, nada cambia si inviertes todos los espines. El desarrollo solo puede
tener potencias pares:

$$
f = a_0 + a_2 m^2 + a_4 m^4 + a_6 m^6 + \ldots \tag{3.70}
$$

Para que haya una transición en $T_c$, el coeficiente $a_2$ debe cambiar de
signo allí, y lo más simple es que sea proporcional a $T - T_c$. El coeficiente
$a_4$ debe ser positivo para que la energía libre tenga un mínimo. El mismo
razonamiento se aplica a muchas otras transiciones: identificas el parámetro de
orden y escribes los términos que la simetría permite. Esta es la **teoría de
Landau de las transiciones de fase**.

### Ruptura espontánea de la simetría

Sin campo, los estados $+m^\ast$ y $-m^\ast$ son igual de probables. Sin
embargo, un imán real está magnetizado en un sentido o en el otro. ¿Cómo elige?

{{< svg src="landau-campo.svg" alt="Tres curvas de energía libre con dos mínimos. Con campo negativo es más profundo el de la izquierda, con campo positivo el de la derecha y sin campo son iguales." caption="Energía libre a T = 0.9 Tc con campo negativo, cero (gris) y positivo. El campo hace más profundo uno de los mínimos." >}}

Aplica un campo positivo. El mínimo de la derecha es más profundo y el sistema
se va hacia él. Ahora reduce el campo hasta cero. La energía libre vuelve a ser
simétrica, pero el sistema sigue a la derecha.

Para pasar al otro lado tendría que superar una barrera de altura $\Delta F =
F(0) - F(m^\ast)$. Con las ecuaciones (3.69) y (3.47), cerca de $T_c$,

$$
\Delta F = \frac{3N(T - T_c)^2}{4T_c}. \tag{3.71}
$$

La barrera es proporcional al número de partículas. En un material macroscópico
es imposible de superar en la práctica, y el tiempo necesario para saltar tiende
a infinito con $N$. El sistema se queda en uno de los dos estados aunque las
leyes que lo gobiernan no prefieran ninguno. Esto es la **ruptura espontánea de
la simetría**.

### Histéresis

Supón que el sistema está en $+m^\ast$ y aplicas un campo negativo pequeño. El
mínimo de la izquierda ya es más profundo, pero todavía hay una barrera. Stoner
y Wohlfarth propusieron en 1948 que el salto ocurre solo cuando la barrera
desaparece, es decir, cuando el mínimo y el máximo se juntan en un punto de
inflexión.

{{< svg src="salto.svg" alt="Tres curvas con un campo cada vez más negativo. En las dos primeras el punto sigue en el pozo derecho. En la tercera ese pozo ya no existe y el punto está en el mínimo izquierdo." caption="Energía libre a T = 0.9 Tc. El sistema sigue en el pozo derecho hasta que ese pozo desaparece." >}}

El estado ya no depende solo del campo, sino también de la historia de la
muestra: el sistema tiene _memoria_. Si repites el proceso en los dos sentidos
obtienes un lazo de histéresis.

{{< svg src="histeresis.svg" alt="Lazo de magnetización contra campo con dos saltos verticales, en más y menos el campo coercitivo." caption="Lazo de histéresis calculado con la ecuación (3.69) a T = 0.9 Tc. La línea continua corresponde a bajar el campo y la línea a trazos a subirlo." >}}

El campo del salto es el **campo coercitivo** $h_c$. A esta temperatura vale
$0.021\,T_c$.

### Relajación al equilibrio

Si sacas el sistema del equilibrio, $m$ regresa poco a poco a él. En equilibrio
$\partial f/\partial m = 0$, así que una descripción sencilla es

$$
\tau\,\frac{dm}{dt} = -\frac{\partial f}{\partial m}, \tag{3.72}
$$

donde $\tau$ fija la escala de tiempo y se suele medir en el laboratorio. La
magnetización baja por la pendiente de la energía libre, como una bolita en un
líquido viscoso. Es una ecuación fenomenológica, pero da buenos resultados.

Sin campo, la energía libre (3.69) da

$$
\tau\,\frac{dm}{dt} = -(T - T_c)\,m - \frac{T_c}{3}\,m^3.
$$

Multiplica por $m$ y obtienes una ecuación para $m^2$. Su solución es

$$
m(t)^2 = \frac{T - T_c}{\alpha\,e^{2(T - T_c)t/\tau} - T_c/3}, \tag{3.73}
$$

donde la constante $\alpha$ depende del valor inicial. Hay tres casos:

- Si $T > T_c$, la exponencial crece y $m$ tiende a cero como $e^{-(T -
  T_c)t/\tau}$.
- Si $T < T_c$, la exponencial desaparece y $m^2$ tiende a $3(T_c - T)/T_c$, que
  es el valor de equilibrio (3.47) cerca de $T_c$.
- Si $T = T_c$, el término lineal se anula y hay que resolver la ecuación
  aparte:

$$
m(t) = \frac{1}{\sqrt{\dfrac{2T_c}{3}\dfrac{t}{\tau} + \lambda}},
$$

donde $\lambda$ es otra constante. En el punto crítico $m$ también tiende a
cero, pero como $1/\sqrt{t}$, mucho más despacio que una exponencial. Cuanto más
cerca estás de $T_c$, más tarda el sistema en volver al equilibrio.
