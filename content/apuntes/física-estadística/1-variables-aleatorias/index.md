---
title: "Variables aleatorias discretas"
description:
  "Las distribuciones de Bernoulli, binomial y de Poisson, con su media y su
  varianza, la independencia, la caminata aleatoria y la probabilidad
  condicional."
lead:
  "Las distribuciones de Bernoulli, binomial y de Poisson, con su media y su
  varianza, la independencia, la caminata aleatoria y la probabilidad
  condicional."
date: 2026-12-09T12:00:00-05:00
draft: false
weight: 10
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 1 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-01" >}}).

Para acompañar la lectura, Landi recomienda los capítulos 2 a 4 de Ross, el
capítulo 1 de Reif, los capítulos 1 y 2 de Tomé y de Oliveira, y el capítulo 1
de Salinas.

## Por qué empezar con probabilidad

La misma teoría de la probabilidad sirve para analizar los datos del LHC, un
ensayo clínico o una encuesta electoral. También es la base de la física
estadística.

Lanza un dado. Los resultados posibles son

$$
x = 1, 2, 3, 4, 5, 6. \tag{1}
$$

Seguramente dirías que cada uno tiene probabilidad $1/6$. Ese valor es una
suposición tuya: crees que las seis caras son igual de probables. La teoría de
la probabilidad no asigna ese número. Te dice qué puedes calcular una vez que lo
tienes.

Las probabilidades iniciales suelen venir de un experimento o de una
aproximación razonable, como suponer que todos los resultados son igual de
probables o que los errores de una medición son gaussianos.

La física estadística permite algo más: para ciertos sistemas, deduce las
probabilidades a partir de las leyes de la física, sean las de Newton o la
ecuación de Schrödinger. El resultado central es la fórmula de Gibbs. Si un
sistema está en equilibrio con un entorno muy grande a temperatura $T$, la
probabilidad de encontrarlo en un estado de energía $E$ es

$$
P = \frac{e^{-E/k_B T}}{Z}, \tag{2}
$$

donde $k_B$ es la constante de Boltzmann y $Z$ se llama función de partición.
Maxwell y Boltzmann ya conocían casos particulares. Gibbs, en Yale, entendió
hacia 1902 el alcance de la fórmula y la llamó distribución canónica. Buena
parte del curso consiste en aprender a usarla, y para eso primero hace falta
manejar probabilidades.

## Variables aleatorias

Una **variable aleatoria** $X$ es una cantidad cuyo valor depende del azar. En
este capítulo $X$ es discreta: toma valores que se pueden enumerar, como los de
un dado. La probabilidad de que $X$ tome el valor $k$ se escribe

$$
P_k = P(X = k). \tag{3}
$$

El conjunto de todos los $P_k$ es la **distribución de probabilidad** de $X$.
Toda distribución cumple dos condiciones: cada probabilidad está entre 0 y 1, y
todas suman 1.

$$
P_k \in [0, 1], \qquad \sum_k P_k = 1. \tag{4}
$$

La segunda condición se llama **normalización**. Dice que alguno de los
resultados tiene que ocurrir.

## Distribución de Bernoulli

El caso más simple tiene dos resultados, 0 y 1:

$$
P_1 = p, \qquad P_0 = q = 1 - p, \qquad p \in [0, 1]. \tag{5}
$$

Se escribe

$$
X \sim \text{Bern}(p), \tag{6}
$$

donde el símbolo $\sim$ se lee «se distribuye como». Esta variable describe
cualquier pregunta de sí o no: si un sitio de una red está ocupado o vacío, o si
un intento tuvo éxito o fracasó. Por costumbre, $X = 1$ se llama éxito y $X =
0$, fracaso.

### El espín como variable de Bernoulli

Un espín que solo apunta hacia arriba o hacia abajo también tiene dos
resultados, pero conviene llamarlos $+1$ y $-1$:

$$
Y = \begin{cases} +1 & \text{arriba} \\ -1 & \text{abajo} \end{cases} \tag{8}
$$

No hace falta una distribución nueva. Basta con transformar una variable de
Bernoulli:

$$
Y = 2X - 1, \qquad X \sim \text{Bern}(p). \tag{9}
$$

Si $X = 0$, entonces $Y = -1$; si $X = 1$, entonces $Y = +1$. Las probabilidades
de $Y$ se obtienen de las de $X$:

$$
\begin{aligned}
P(Y = 1) &= P(2X - 1 = 1) = P(X = 1) = p, \\
P(Y = -1) &= P(2X - 1 = -1) = P(X = 0) = 1 - p.
\end{aligned} \tag{11}
$$

## Distribución binomial

Repite $n$ veces un intento con probabilidad de éxito $p$, de modo que ningún
intento influya en los demás. ¿Cuál es la probabilidad de obtener exactamente
$k$ éxitos?

$$
P_k = \binom{n}{k} p^k q^{n-k}, \qquad k = 0, 1, \dots, n, \tag{12}
$$

con $q = 1 - p$ y

$$
\binom{n}{k} = \frac{n!}{k!\,(n-k)!}. \tag{13}
$$

Cada factor tiene un significado:

- $p^k$ es la probabilidad de los $k$ éxitos;
- $q^{n-k}$ es la probabilidad de los $n - k$ fracasos;
- $\binom{n}{k}$ cuenta en cuántos órdenes pueden aparecer, porque solo importa
  el número de éxitos.

Se escribe

$$
X \sim \text{Bin}(n, p). \tag{14}
$$

La normalización sale del binomio de Newton, que le da el nombre a la
distribución:

$$
\sum_{k=0}^{n} \binom{n}{k} p^k q^{n-k} = (q + p)^n = 1^n = 1. \tag{15}
$$

{{< svg src="binomial.svg" alt="Tres gráficos de barras de la distribución binomial con n = 40. Para p = 0.1 el pico está en k = 4, para p = 0.5 en k = 20 y para p = 0.7 en k = 28." caption="Distribución binomial con n = 40. Al aumentar p, el pico se desplaza hacia la derecha y se mantiene en np." >}}

### Ejemplo: un gas en una caja

Divide mentalmente en dos mitades iguales una caja con $n$ partículas de gas.
Cada partícula está en la mitad izquierda con probabilidad $1/2$, sin importar
dónde estén las otras. El número $X$ de partículas en la mitad izquierda cumple
$X \sim \text{Bin}(n, 1/2)$:

$$
P(X = k) = \binom{n}{k} \frac{1}{2^n}. \tag{16}
$$

Esta situación se conoce como modelo de Ehrenfest. Que todo el gas esté a la
izquierda tiene probabilidad $1/2^n$. Con 10 partículas es cerca de una en mil;
con $10^{23}$ no lo verás nunca.

## Media

La distribución contiene toda la información sobre $X$. Si tuvieras que
resumirla en un solo número, elegirías la **media** o valor esperado: la suma de
los valores posibles, cada uno multiplicado por su probabilidad.

$$
\langle X \rangle = \sum_k k\, P_k = \sum_k k\, P(X = k). \tag{17}
$$

En los libros también aparece con otras notaciones:

$$
\langle X \rangle = E(X) = \bar{X}. \tag{18}
$$

Para una variable de Bernoulli,

$$
\langle X \rangle = 0 \cdot (1 - p) + 1 \cdot p = p. \tag{19}
$$

La media es la propia probabilidad de éxito.

Si $c$ es una constante, de la definición se sigue que

$$
\langle cX \rangle = c \langle X \rangle, \qquad
\langle X + c \rangle = \langle X \rangle + c. \tag{20}
$$

### Media de la binomial

Son $n$ intentos y cada uno aporta en promedio $p$ éxitos, así que es de esperar
que

$$
\langle X \rangle = np. \tag{21}
$$

Comprobémoslo con la definición. El término $k = 0$ vale cero, por lo que la
suma puede empezar en $k = 1$:

$$
\langle X \rangle = \sum_{k=1}^{n} k \binom{n}{k} p^k q^{n-k}.
$$

Ahora usamos la identidad

$$
k \binom{n}{k} = \frac{n!}{(k-1)!\,(n-k)!} = n \binom{n-1}{k-1}
$$

y cambiamos el índice a $k' = k - 1$:

$$
\langle X \rangle
= np \sum_{k'=0}^{n-1} \binom{n-1}{k'} p^{k'} q^{(n-1)-k'}
= np\,(q + p)^{n-1} = np.
$$

La última suma es otra vez el binomio de Newton, ahora con $n - 1$ intentos.

## Distribución de Poisson

Una variable $X$ sigue la distribución de Poisson de parámetro $\lambda > 0$, $X
\sim \text{Pois}(\lambda)$, si

$$
P_k = e^{-\lambda} \frac{\lambda^k}{k!}, \qquad k = 0, 1, 2, \dots \tag{24}
$$

A diferencia de la binomial, $k$ no tiene un valor máximo. Para Landi es la
distribución discreta más importante, porque aparece en las situaciones más
inesperadas.

La normalización sale de la serie de Taylor de la exponencial:

$$
\sum_{k=0}^{\infty} e^{-\lambda} \frac{\lambda^k}{k!}
= e^{-\lambda} e^{\lambda} = 1. \tag{25}
$$

El factor $e^{-\lambda}$ solo está ahí para que las probabilidades sumen 1. La
dependencia en $k$ está toda en $\lambda^k / k!$.

### Media de Poisson

El término $k = 0$ vuelve a ser cero, y $k/k! = 1/(k-1)!$:

$$
\langle X \rangle
= e^{-\lambda} \sum_{k=1}^{\infty} k \frac{\lambda^k}{k!}
= e^{-\lambda} \lambda \sum_{k=1}^{\infty} \frac{\lambda^{k-1}}{(k-1)!}
= e^{-\lambda} \lambda\, e^{\lambda} = \lambda. \tag{26}
$$

La distribución tiene un solo parámetro, y ese parámetro es la media.

{{< svg src="poisson.svg" alt="Tres gráficos de barras de la distribución de Poisson para λ = 1, 5 y 10. Al aumentar λ el pico se desplaza a la derecha, baja y se ensancha." caption="Distribución de Poisson. Al aumentar λ, la distribución se desplaza, se ensancha y se vuelve más simétrica." >}}

### El truco de la derivada

Hay otra forma de calcular la media, que usarás muchas veces en física
estadística. Queremos la suma que aparece en

$$
\langle X \rangle = e^{-\lambda} \sum_{k=0}^{\infty} k \frac{\lambda^k}{k!}.
\tag{27}
$$

Partimos de una suma conocida y la derivamos respecto de $\lambda$:

$$
e^{\lambda} = \sum_{k=0}^{\infty} \frac{\lambda^k}{k!}
\quad \Longrightarrow \quad
e^{\lambda} = \sum_{k=0}^{\infty} k \frac{\lambda^{k-1}}{k!}.
$$

Al multiplicar por $\lambda$ aparece la suma que buscábamos:

$$
\lambda e^{\lambda} = \sum_{k=0}^{\infty} k \frac{\lambda^k}{k!}. \tag{28}
$$

Por lo tanto, $\langle X \rangle = e^{-\lambda} \lambda e^{\lambda} = \lambda$.
Cada vez que derivas y multiplicas por $\lambda$, aparece un factor $k$ más
dentro de la suma.

### Cuándo aparece Poisson

La distribución de Poisson describe el número de éxitos cuando hay **muchísimos
intentos y cada uno tiene una probabilidad muy pequeña**. Un ejemplo es la
desintegración radiactiva. Una muestra tiene una cantidad enorme de núcleos y
cada uno tiene una probabilidad muy baja de desintegrarse en el próximo minuto.
El número de desintegraciones por minuto sigue una distribución de Poisson, y
$\lambda$ es su promedio.

Otros ejemplos son los correos que recibes en una hora, las chispas de chocolate
en una galleta, los sismos de una región, las gotas de lluvia que caen en
$1\ \text{cm}^2$ y los pacientes que llegan a emergencias en una hora.

### Ejemplo: goles en un Mundial

En un partido hay muchas jugadas y muy pocas terminan en gol. Si el promedio es
de 2.5 goles por partido, la probabilidad de ver $k$ goles es

$$
P(X = k) = e^{-2.5}\, \frac{2.5^k}{k!}. \tag{29}
$$

| Goles | Probabilidad |
| ----: | -----------: |
|     0 |        0.082 |
|     1 |        0.205 |
|     2 |        0.257 |
|     3 |        0.214 |
|     4 |        0.134 |
|     5 |        0.067 |
|     6 |        0.028 |
|     7 |        0.010 |
|     8 |        0.003 |

La última fila corresponde al 7 a 1 de Alemania contra Brasil en 2014. Según
este modelo, solo 3 de cada 1000 partidos tienen exactamente ocho goles.

### De la binomial a Poisson

Para ver de dónde sale la regla de los muchos intentos, toma la binomial con $n
\to \infty$ y $p \to 0$, de modo que $\lambda = np$ se mantenga fijo. Al
reemplazar $p = \lambda/n$ en (12) queda

$$
P_k = \frac{\lambda^k}{k!}\;
\frac{n!}{(n-k)!\, n^k}\;
\left(1 - \frac{\lambda}{n}\right)^{n}
\left(1 - \frac{\lambda}{n}\right)^{-k}.
$$

Con $k$ fijo, cada factor tiene un límite sencillo cuando $n \to \infty$:

- El cociente de factoriales tiende a 1, porque es un producto de $k$ factores
  que tienden a 1:

  $$
  \frac{n!}{(n-k)!\, n^k} = \frac{n}{n} \cdot \frac{n-1}{n} \cdots
  \frac{n-k+1}{n} \to 1.
  $$

- $\left(1 - \lambda/n\right)^{n} \to e^{-\lambda}$, que es una definición de la
  exponencial.
- $\left(1 - \lambda/n\right)^{-k} \to 1$, porque la base tiende a 1 y el
  exponente no cambia. En el manuscrito dice que este factor tiende a 0; es un
  error de escritura.

El resultado es la distribución de Poisson:

$$
P_k \to e^{-\lambda} \frac{\lambda^k}{k!}.
$$

## Varianza

La media también se llama primer momento. El **segundo momento** es

$$
\langle X^2 \rangle = \sum_k k^2 P_k, \tag{30}
$$

y, en general, la media de cualquier función de $X$ es

$$
\langle f(X) \rangle = \sum_k f(k)\, P_k. \tag{31}
$$

La media indica dónde está la distribución. La **varianza** indica qué tan ancha
es:

$$
\text{Var}(X) = \left\langle (X - \langle X \rangle)^2 \right\rangle
= \langle X^2 \rangle - \langle X \rangle^2. \tag{32}
$$

Para llegar a la segunda forma se desarrolla el cuadrado. Como $\langle X
\rangle$ es un número, sale de los promedios:

$$
\langle X^2 - 2X\langle X \rangle + \langle X \rangle^2 \rangle
= \langle X^2 \rangle - 2\langle X \rangle^2 + \langle X \rangle^2
= \langle X^2 \rangle - \langle X \rangle^2.
$$

La varianza es el promedio de un cuadrado, así que nunca es negativa. Solo vale
cero cuando $X$ siempre es igual a su media, es decir, cuando no hay azar.

Para una variable de Bernoulli, $0^2 = 0$ y $1^2 = 1$, por lo que

$$
\langle X^2 \rangle = 0^2 \cdot (1 - p) + 1^2 \cdot p = p. \tag{33}
$$

Lo mismo ocurre con cualquier potencia: $\langle X^m \rangle = p$ para $m = 1,
2, 3, \dots$ La varianza es

$$
\text{Var}(X) = p - p^2 = p(1 - p). \tag{35}
$$

Es máxima en $p = 1/2$, cuando el resultado es más incierto, y se anula en $p =
0$ y $p = 1$.

### Propiedades de la varianza

Si $c$ es una constante,

$$
\text{Var}(cX) = c^2\, \text{Var}(X), \qquad
\text{Var}(X + c) = \text{Var}(X). \tag{36}
$$

Puedes comprobarlas con (20) y (32). La segunda dice que desplazar una
distribución no cambia su ancho.

Si $X$ se mide en metros, la varianza se mide en metros cuadrados. Para tener
una medida del ancho en las mismas unidades que $X$ se usa la **desviación
estándar**:

$$
\text{SD}(X) = \sqrt{\text{Var}(X)}. \tag{37}
$$

### Varianza de Poisson

Necesitamos

$$
\langle X^2 \rangle = e^{-\lambda} \sum_{k=0}^{\infty} k^2
\frac{\lambda^k}{k!}. \tag{38}
$$

Usamos otra vez el truco de la derivada. Derivamos (28) respecto de $\lambda$ y
multiplicamos por $\lambda$:

$$
(1 + \lambda) e^{\lambda} = \sum_{k=0}^{\infty} k^2 \frac{\lambda^{k-1}}{k!}
\quad \Longrightarrow \quad
\lambda (1 + \lambda) e^{\lambda} = \sum_{k=0}^{\infty} k^2
\frac{\lambda^k}{k!}.
$$

Entonces

$$
\langle X^2 \rangle = \lambda + \lambda^2, \tag{39}
$$

$$
\text{Var}(X) = \lambda + \lambda^2 - \lambda^2 = \lambda. \tag{40}
$$

En la distribución de Poisson, la media y la varianza son iguales.

## Independencia

Con dos variables aleatorias $X$ y $Y$ se puede preguntar por ambas a la vez. La
**probabilidad conjunta**

$$
P(X = k, Y = l) \tag{41}
$$

es la probabilidad de que $X$ valga $k$ y, además, $Y$ valga $l$. Las variables
son **independientes** cuando, para todo $k$ y $l$,

$$
P(X = k, Y = l) = P(X = k)\, P(Y = l). \tag{42}
$$

Si dos cantidades son independientes, la probabilidad conjunta es un producto.
En ese caso, la media del producto también se separa:

$$
\begin{aligned}
\langle XY \rangle &= \sum_{k,l} k\,l\, P(X = k, Y = l) \\
&= \sum_k k\, P(X = k) \sum_l l\, P(Y = l)
= \langle X \rangle \langle Y \rangle.
\end{aligned} \tag{44}
$$

### Suma de variables

La media de una suma es la suma de las medias:

$$
\langle X + Y \rangle = \langle X \rangle + \langle Y \rangle. \tag{45}
$$

Para la varianza hace falta el segundo momento. Si $X$ y $Y$ son independientes,

$$
\langle (X + Y)^2 \rangle
= \langle X^2 \rangle + 2 \langle X \rangle \langle Y \rangle +
\langle Y^2 \rangle.
$$

Al restar $(\langle X \rangle + \langle Y \rangle)^2$ se cancela el término
cruzado y queda

$$
\text{Var}(X + Y) = \text{Var}(X) + \text{Var}(Y). \tag{46}
$$

Ten cuidado con la diferencia: (45) vale siempre, pero (46) puede fallar si las
variables dependen una de la otra. Por ejemplo, si $Y = X$, la propiedad (36) da
$\text{Var}(X + X) = \text{Var}(2X) = 4\,\text{Var}(X)$, y no
$2\,\text{Var}(X)$.

Las combinaciones de momentos que se suman de esta forma se llaman
**cumulantes**. La media y la varianza son los dos primeros. Son importantes en
física estadística porque son extensivos, es decir, crecen en proporción al
tamaño del sistema. La capacidad calorífica es un ejemplo.

### Varianza de la binomial

Sean $X_1, \dots, X_n$ variables independientes con la misma distribución:

$$
X_i \sim \text{Bern}(p), \qquad i = 1, \dots, n. \tag{47}
$$

Se dice que son independientes e idénticamente distribuidas, o **iid**. Su suma
cuenta los éxitos en $n$ intentos, de modo que

$$
Y = X_1 + \dots + X_n \sim \text{Bin}(n, p). \tag{48}
$$

Por (46), la varianza de $Y$ es $n$ veces la de un intento:

$$
\text{Var}(Y) = np(1 - p). \tag{49}
$$

El cálculo directo con la fórmula (12) es mucho más largo.

## Caminata aleatoria

Una persona ebria sale de una fiesta y camina en línea recta con pasos de
longitud 1. Cada paso es hacia la derecha, $X_i = +1$, con probabilidad $p$, o
hacia la izquierda, $X_i = -1$, con probabilidad $1 - p$. Los pasos son
independientes. Después de $t$ pasos, su posición es

$$
Y_t = X_1 + X_2 + \dots + X_t. \tag{50}
$$

La media de un paso y la de la posición son

$$
\langle X_i \rangle = p - (1 - p) = 2p - 1, \tag{51}
$$

$$
\langle Y_t \rangle = t\,(2p - 1). \tag{52}
$$

Para la varianza, observa que $X_i^2 = 1$ siempre. Entonces $\text{Var}(X_i) =
1 - (2p - 1)^2 = 4p(1 - p)$ y

$$
\text{Var}(Y_t) = 4t\,p(1 - p). \tag{53}
$$

Si ambos sentidos son igual de probables, $p = 1/2$:

$$
\langle Y_t \rangle = 0, \qquad \text{Var}(Y_t) = t. \tag{54}
$$

En promedio, la persona no avanza. Sin embargo, la desviación estándar es
$\sqrt{t}$: cuantos más pasos da, más lejos del inicio se la puede encontrar.
Después de 100 pasos, la distancia típica es de unos 10.

## Probabilidad condicional

La **probabilidad condicional**

$$
P(X = k \mid Y = l) \tag{55}
$$

es la probabilidad de que $X = k$ si ya sabes que $Y = l$. Se relaciona con la
probabilidad conjunta de dos maneras, según la variable que conozcas primero:

$$
\begin{aligned}
P(X = k, Y = l) &= P(X = k \mid Y = l)\, P(Y = l) \\
&= P(Y = l \mid X = k)\, P(X = k).
\end{aligned} \tag{56}
$$

Si $X$ y $Y$ son independientes, conocer $Y$ no te dice nada sobre $X$:

$$
P(X = k \mid Y = l) = P(X = k). \tag{57}
$$

### Ejemplo: suma de dos variables de Poisson

Sean $X_1$ y $X_2$ independientes, ambas con distribución
$\text{Pois}(\lambda)$. Vamos a demostrar que $Y = X_1 + X_2 \sim
\text{Pois}(2\lambda)$.

Separamos el cálculo según el valor de $X_1$. Esto se llama ley de la
probabilidad total:

$$
P(Y = k) = \sum_{l=0}^{\infty} P(Y = k \mid X_1 = l)\, P(X_1 = l). \tag{58}
$$

Si $X_1 = l$, para que la suma sea $k$ hace falta que $X_2 = k - l$. Eso solo es
posible si $l \le k$, así que

$$
\begin{aligned}
P(Y = k) &= \sum_{l=0}^{k} P(X_2 = k - l)\, P(X_1 = l) \\
&= \sum_{l=0}^{k} e^{-\lambda} \frac{\lambda^{k-l}}{(k-l)!}\,
e^{-\lambda} \frac{\lambda^l}{l!} \\
&= e^{-2\lambda} \frac{\lambda^k}{k!} \sum_{l=0}^{k} \binom{k}{l}.
\end{aligned}
$$

Por el binomio de Newton, la última suma es $(1 + 1)^k = 2^k$. Entonces

$$
P(Y = k) = e^{-2\lambda} \frac{(2\lambda)^k}{k!},
$$

que es la distribución de Poisson de parámetro $2\lambda$. Si dos muestras
radiactivas iguales producen en promedio $\lambda$ desintegraciones por minuto
cada una, juntas se comportan como una sola muestra con promedio $2\lambda$.
