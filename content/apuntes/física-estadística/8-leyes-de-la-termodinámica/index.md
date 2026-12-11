---
title: "Las leyes de la termodinámica"
description:
  "Trabajo, calor y entropía a partir de la distribución de Gibbs, el
  enfriamiento magnético, el teorema de Crooks, la igualdad de Jarzynski y la
  segunda ley."
lead:
  "Trabajo, calor y entropía a partir de la distribución de Gibbs, el
  enfriamiento magnético, el teorema de Crooks, la igualdad de Jarzynski y la
  segunda ley."
date: 2026-12-10T10:50:00-05:00
draft: false
weight: 80
toc: true
types: ["física"]
---

Este capítulo es una adaptación al español del capítulo 8 de
[Undergraduate Statistical Mechanics](https://www.fmt.if.usp.br/~gtlandi/courses/stat-mech.html),
las notas manuscritas de Gabriel Landi (Universidade de São Paulo). Se publica
con su permiso bajo la licencia
[Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0). La adaptación la hizo
un bot a partir del manuscrito. Las ecuaciones conservan los números del
original para que puedas compararlas. También está disponible la [transcripción
en inglés]({{< relref "/apuntes/física-estadística/landi/landi-08" >}}).

Landi no conoce ningún libro de texto que haga los cálculos de este capítulo. Se
inspiró en un artículo de Gavin Crooks, publicado en el _Journal of Statistical
Physics_ **90**, 1481 (1998). También recomienda estas lecturas:

- W. L. Ribeiro, G. T. Landi y F. Semião,
  [arXiv:1601.01833](https://arxiv.org/abs/1601.01833).
- E. Fermi, _Thermodynamics_, para una buena discusión de las leyes de la
  termodinámica.

## Trabajo y calor: la primera ley

Imagina un sistema en equilibrio con un baño térmico a temperatura $T$. Su
hamiltoniano $H$ depende de un parámetro $\lambda$ que un agente externo puede
cambiar. Por ejemplo:

- el volumen de un cilindro,
- un campo eléctrico o magnético,
- la frecuencia $\omega$ de una trampa armónica.

Cuando el agente cambia $\lambda$, hace **trabajo** sobre el sistema. Por eso
$\lambda$ se llama **parámetro de trabajo**. Esta es la definición microscópica:

$$
\begin{aligned}
\text{trabajo} \;=\; &\text{un agente externo} \\
&\text{cambia el hamiltoniano} \\
&\text{del sistema}
\end{aligned} \tag{1}
$$

Para un valor dado de $\lambda$, el estado de equilibrio es el de Gibbs:

$$
P_n(\lambda) = \frac{e^{-\beta E_n(\lambda)}}{Z(\lambda)}, \tag{2}
$$

con

$$
Z(\lambda) = \sum_n e^{-\beta E_n(\lambda)}. \tag{3}
$$

Todo depende también de $T$, pero por ahora la temperatura está fija. Si el
sistema es clásico, el cálculo es el mismo con integrales en lugar de sumas.

La energía interna es

$$
U(\lambda, T) = \sum_n E_n(\lambda) P_n(\lambda, T). \tag{4}
$$

Ahora el agente cambia $\lambda$ un poco, hasta $\lambda + d\lambda$. Esto saca
al sistema del equilibrio, pero después de un tiempo el baño lo lleva a un nuevo
equilibrio. La energía interna cambia en

$$
dU = U(\lambda + d\lambda, T) - U(\lambda, T) = \sum_n d(E_n P_n).
$$

Por la regla del producto,

$$
dU = \sum_n \left[(dE_n) P_n + E_n\, dP_n\right]. \tag{5}
$$

El primer término es el cambio de las energías con las probabilidades fijas.
Como el cambio de $\lambda$ es infinitesimal, podemos suponer que ocurre de
golpe. El sistema no tiene tiempo de responder, así que este término es el
trabajo que hizo el agente.

El segundo término es el cambio de las probabilidades con las energías fijas.
Ocurre después, cuando el sistema se acomoda al nuevo equilibrio. En ese proceso
intercambia **calor** con el baño.

{{< svg src="trabajo-y-calor.svg" alt="Tres dibujos de un sistema de dos niveles, con una barra que mide la probabilidad de cada nivel. En el segundo, el nivel de arriba sube y las barras no cambian. En el tercero, los niveles quedan quietos, la barra de arriba se acorta y la de abajo se alarga." caption="El trabajo mueve los niveles de energía. El calor cambia la probabilidad de cada nivel, que aquí es el largo de la barra." >}}

Separamos entonces (5) en dos partes:

$$
dU = \delta Q + \delta W, \tag{6}
$$

donde

$$
\delta W = \sum_n (dE_n) P_n, \tag{7}
$$

$$
\delta Q = \sum_n E_n (dP_n). \tag{8}
$$

La ecuación (6) es la **primera ley de la termodinámica**. Escribimos $\delta W$
en lugar de $dW$ porque $W$ y $Q$ no son propiedades del sistema. Son el
resultado de los cambios que le hicimos.

### El trabajo y la energía libre

Veamos $\delta W$ con más detalle. Si reemplazamos $P_n$ en (7),

$$
\begin{aligned}
\delta W &= \frac{1}{Z} \sum_n (dE_n)\, e^{-\beta E_n} \\
&= \frac{1}{Z} \left(-\frac{1}{\beta}\right) d\left(\sum_n e^{-\beta E_n}\right) \\
&= -\frac{k_B T}{Z}\, dZ = -k_B T\, d(\ln Z).
\end{aligned}
$$

La energía libre es

$$
F = -k_B T \ln Z, \tag{6'}
$$

así que

$$
\delta W = dF. \tag{7'}
$$

El trabajo es el cambio de la energía libre, **no** el de la energía interna. De
ahí viene el nombre: $F$ es la parte de $U$ que está «libre» para hacer trabajo.
En la mecánica clásica, el trabajo es el cambio de la energía potencial. En un
sistema térmico ya no es así, porque una parte del cambio de $U$ es calor.

También podemos escribir (7') como

$$
\delta W = dF = \frac{\partial F}{\partial \lambda}\, d\lambda. \tag{8'}
$$

Aquí $d\lambda$ es el **estímulo**, es decir, cuánto empujó el agente al
sistema. La derivada $\partial F/\partial \lambda$ es la **respuesta** del
sistema. Veamos dos ejemplos.

**Si $\lambda$ es el volumen $V$**, la respuesta es la presión, que ya
calculamos en el [capítulo
6]({{< relref "/apuntes/física-estadística/6-formalismo-de-gibbs" >}}):

$$
p = -\frac{\partial F}{\partial V}. \tag{9}
$$

Entonces

$$
\delta W = -p\, dV, \tag{10}
$$

$$
dU = \delta Q - p\, dV. \tag{11}
$$

**Si $\lambda$ es el campo magnético $B$**, la respuesta es la magnetización,
que vimos en el [capítulo
7]({{< relref "/apuntes/física-estadística/7-sistemas-cuánticos" >}}):

$$
M = -\frac{\partial F}{\partial B}. \tag{12}
$$

Entonces

$$
\delta W = -M\, dB, \tag{13}
$$

$$
dU = \delta Q - M\, dB. \tag{14}
$$

Salvo el signo, el patrón siempre es el mismo:

$$
\delta W = (\text{respuesta}) \times d(\text{estímulo}). \tag{15}
$$

De (7) sale otro resultado útil. Como $dE_n = (\partial E_n/\partial \lambda)\,
d\lambda$,

$$
\delta W = d\lambda \sum_n \left(\frac{\partial E_n}{\partial \lambda}\right) P_n.
$$

Si comparamos con (8'),

$$
\frac{\partial F}{\partial \lambda} = \left\langle \frac{\partial E_n}{\partial \lambda} \right\rangle. \tag{16}
$$

Fíjate en que a la izquierda está $F$ y no $U$.

### Procesos cuasiestáticos

En un cambio infinitesimal, $\delta W = dF$. Un proceso finito se puede armar
con muchos pasos infinitesimales, siempre que sea muy lento y el sistema esté
todo el tiempo prácticamente en equilibrio. Un proceso así se llama
**cuasiestático**, y su trabajo total es

$$
W = \int_{\lambda_i}^{\lambda_f} dF = \Delta F = F(\lambda_f) - F(\lambda_i). \tag{17}
$$

## Calor y entropía

Ahora veamos el calor de la ecuación (8). Usamos un pequeño truco: despejamos
$E_n$ de la probabilidad de Gibbs.

$$
P_n = \frac{e^{-\beta E_n}}{Z} \quad\Rightarrow\quad E_n = -\frac{1}{\beta} \ln(P_n Z) \tag{18}
$$

Entonces

$$
\begin{aligned}
\delta Q &= -k_B T \sum_n \ln(P_n Z)\, dP_n \\
&= -k_B T \left\{\sum_n (\ln P_n)\, dP_n + \ln Z \sum_n dP_n\right\}.
\end{aligned}
$$

Las probabilidades siempre suman 1, de modo que

$$
\sum_n dP_n = d\left(\sum_n P_n\right) = d(1) = 0. \tag{19}
$$

Nos queda

$$
\delta Q = -k_B T \sum_n dP_n \ln P_n. \tag{20}
$$

Esta suma es una diferencial exacta. Para verlo, derivamos

$$
\begin{aligned}
d\left(\sum_n P_n \ln P_n\right) &= \sum_n dP_n \ln P_n + \sum_n P_n \frac{1}{P_n}\, dP_n \\
&= \sum_n dP_n \ln P_n + \underbrace{\sum_n dP_n}_{0}.
\end{aligned}
$$

Es decir,

$$
\sum_n dP_n \ln P_n = d\left(\sum_n P_n \ln P_n\right), \tag{21}
$$

y (20) se convierte en

$$
\delta Q = -k_B T\, d\left(\sum_n P_n \ln P_n\right). \tag{22}
$$

Esto nos lleva a definir una cantidad nueva, la **entropía**:

$$
S = -k_B \sum_n P_n \ln P_n. \tag{23}
$$

Con ella, el calor es

$$
\delta Q = T\, dS \tag{24}
$$

y la primera ley queda así:

$$
dU = T\, dS + \delta W. \tag{25}
$$

### Cómo calcular la entropía

De la probabilidad de Gibbs sale $\ln P_n = -\beta E_n - \ln Z$. Si lo
reemplazamos en (23),

$$
\begin{aligned}
S &= k_B \beta \underbrace{\sum_n E_n P_n}_{U} + k_B \ln Z \underbrace{\sum_n P_n}_{1} \\
&= \frac{U}{T} + k_B \ln Z.
\end{aligned}
$$

El último término es $-F/T$. Por lo tanto,

$$
S = \frac{U - F}{T} \qquad \text{o bien} \qquad F = U - TS. \tag{26}
$$

Esta relación es muy conocida en la termodinámica. También es la forma más
práctica de calcular la entropía, porque $F$ y $U$ son fáciles de encontrar.
Otra fórmula útil es

$$
S = -\frac{\partial F}{\partial T}. \tag{27}
$$

Puedes comprobarla al derivar $F = -k_B T \ln Z$:

$$
-\frac{\partial F}{\partial T} = \underbrace{k_B \ln Z}_{-F/T} + \underbrace{k_B T \frac{\partial}{\partial T} \ln Z}_{U/T}.
$$

## Dos sistemas para comparar

Ya conocemos dos sistemas cuánticos del capítulo 7. Ahora podemos agregar su
energía libre y su entropía.

**El sistema de dos niveles**, con $E_0 = 0$ y $E_1 = \epsilon$:

$$
\begin{aligned}
Z &= 1 + e^{-\beta\epsilon} \\
U &= \frac{\epsilon}{e^{\beta\epsilon} + 1} \\
F &= -k_B T \ln(1 + e^{-\beta\epsilon}) \\
S &= \frac{\epsilon/T}{e^{\beta\epsilon} + 1} + k_B \ln(1 + e^{-\beta\epsilon}) \\
C &= k_B \left(\frac{\epsilon}{k_B T}\right)^2 \frac{e^{\beta\epsilon}}{(e^{\beta\epsilon} + 1)^2}
\end{aligned}
$$

**El oscilador armónico cuántico**, con $E_n = \hbar\omega(n + 1/2)$:

$$
\begin{aligned}
Z &= \frac{e^{-\beta\hbar\omega/2}}{1 - e^{-\beta\hbar\omega}} \\
U &= \frac{\hbar\omega}{2} + \frac{\hbar\omega}{e^{\beta\hbar\omega} - 1} \\
F &= \frac{\hbar\omega}{2} + k_B T \ln(1 - e^{-\beta\hbar\omega}) \\
S &= \frac{\hbar\omega/T}{e^{\beta\hbar\omega} - 1} - k_B \ln(1 - e^{-\beta\hbar\omega}) \\
C &= k_B \left(\frac{\hbar\omega}{k_B T}\right)^2 \frac{e^{\beta\hbar\omega}}{(e^{\beta\hbar\omega} - 1)^2}
\end{aligned}
$$

En los dos casos, $U$ y $F$ empiezan juntas en la energía del estado
fundamental. Al subir la temperatura se separan, y la distancia entre ellas es
$TS$, como dice (26).

{{< svg src="energias.svg" alt="Dos gráficos de U y F en función de la temperatura. En el de dos niveles, las dos curvas empiezan en 0, U sube despacio y F baja. En el del oscilador, las dos empiezan en un medio, U sube casi en línea recta y F baja." caption="Energía interna U y energía libre F. Las energías están divididas entre la separación de los niveles (ε o ħω). El eje horizontal es la energía térmica dividida entre la misma separación." >}}

Las entropías se comportan distinto a temperaturas altas. La del sistema de dos
niveles se acerca a $k_B \ln 2 \approx 0.693\, k_B$. La del oscilador crece sin
límite, porque siempre hay más niveles que ocupar.

{{< svg src="entropias.svg" alt="Entropía en función de la temperatura. Las dos curvas empiezan en cero. La de dos niveles se aplana cerca del logaritmo natural de 2. La del oscilador sigue subiendo." caption="Entropía de los dos sistemas, dividida entre la constante de Boltzmann. El eje horizontal es la energía térmica dividida entre la separación de los niveles." >}}

Las capacidades caloríficas ya las graficamos en el capítulo 7. La del sistema
de dos niveles tiene un máximo, conocido como **anomalía de Schottky**. La del
oscilador tiende a $k_B$, que es la ley de Dulong y Petit.

## Para entender la entropía

La entropía es

$$
S = -k_B \sum_n P_n \ln P_n. \tag{28}
$$

Cada término tiene la forma $-x \ln x$, con $x$ entre 0 y 1.

{{< svg src="x-ln-x.svg" alt="Gráfico de menos x por logaritmo de x, para x entre 0 y 1. Vale cero en los dos extremos y tiene un máximo de 0.37 cuando x es 1 dividido entre e." caption="La función −x ln x. El máximo está en x = 1/e, cerca de 0.37." >}}

La función vale cero en $x = 0$ y en $x = 1$. Un estado con $P_n = 0$ o con
$P_n = 1$ no aporta nada a la entropía, porque ahí no hay ninguna duda: el
sistema nunca está en ese estado, o siempre lo está. Los estados con
probabilidades intermedias son los que más aportan. Por eso se dice que la
entropía está relacionada con el desorden.

### La tercera ley

¿Qué pasa cuando $T \to 0$? El sistema tiende al estado fundamental. Si ese
estado es único, $P_0 = 1$, las demás probabilidades son cero y $S = 0$.

Si el estado fundamental está degenerado, hay varios estados con la misma
energía mínima. Digamos que son $g$. Todos tienen la misma probabilidad y deben
sumar 1, así que

$$
P_{0,i} = \frac{1}{g} \quad (i = 1, \ldots, g), \qquad P_n = 0 \quad (n > 0). \tag{29}
$$

La entropía es entonces

$$
S = -k_B \sum_{i=1}^{g} \frac{1}{g} \ln\frac{1}{g} = k_B \ln g.
$$

Es decir,

$$
\lim_{T \to 0} S = k_B \ln g, \tag{30}
$$

donde $g$ es la degeneración del estado fundamental. Este resultado se conoce
como la **tercera ley de la termodinámica** o **postulado de Nernst**.

## La entropía y la capacidad calorífica

Veamos ahora otro experimento. Un sistema está en equilibrio a temperatura $T$ y
lo ponemos en contacto con otro baño, a temperatura $T + dT$. Es lo que pasa
cuando sacas una espada caliente del horno y la metes en un balde de agua, solo
que aquí la diferencia de temperaturas es muy pequeña.

En este problema nadie cambia $\lambda$, así que las energías no se mueven. La
energía interna cambia en

$$
dU = \sum_n E_n\, dP_n, \tag{31}
$$

donde ahora $dP_n = P_n(T + dT) - P_n(T)$. Esta es la misma fórmula que teníamos
para el calor:

$$
dU = \delta Q. \tag{32}
$$

Tiene sentido, porque no se hizo trabajo. Entonces

$$
dU = T\, dS. \tag{33}
$$

Pero también $dU = (\partial U/\partial T)\, dT = C\, dT$. Al comparar,

$$
C = \frac{\delta Q}{dT} = T \frac{\partial S}{\partial T}. \tag{34}
$$

Esta fórmula conecta la capacidad calorífica con el calor y con la entropía.
Además, explica cómo se obtiene la entropía en un laboratorio. No hay un aparato
que la mida directamente. Lo que se mide es $C$, y después se integra:

$$
\frac{\partial S}{\partial T} = \frac{C}{T} \quad\Rightarrow\quad S = \int \frac{C}{T}\, dT. \tag{35}
$$

La integral desde $0$ hasta $T$ da $S(T) - S(0)$, y la tercera ley nos dice
cuánto vale $S(0)$.

**Procesos adiabáticos.** Si el sistema no intercambia calor con el baño,
$\delta Q = 0$. En un proceso cuasiestático, $\delta Q = T\, dS$, así que la
entropía se mantiene constante. Un proceso sin intercambio de calor se llama
**adiabático**.

## Ejemplo: el enfriamiento magnético

Con helio líquido se puede enfriar una muestra hasta unos 3 K. Para bajar más
hacen falta otros trucos. Uno de ellos es el enfriamiento magnético, que puede
llegar a unos pocos milikelvin.

Se pega la muestra a un material paramagnético. Para simplificar, supongamos que
el material está hecho de espines 1/2, aunque el método no lo exige. En el
capítulo 7 vimos que la energía de cada espín es

$$
E_\sigma = -\mu_B B \sigma \tag{36}
$$

y que su función de partición es

$$
Z = 2 \cosh\left(\frac{\mu_B B}{k_B T}\right). \tag{37}
$$

La magnetización es

$$
\langle \sigma \rangle = \tanh\left(\frac{\mu_B B}{k_B T}\right), \tag{38}
$$

de modo que la energía interna es

$$
U = -\mu_B B \tanh\left(\frac{\mu_B B}{k_B T}\right). \tag{39}
$$

Con $S = (U - F)/T$ obtenemos la entropía:

$$
\begin{aligned}
S = {} &{-\frac{\mu_B B}{T}} \tanh\left(\frac{\mu_B B}{k_B T}\right) \\
&{} + k_B \ln\left[2 \cosh\left(\frac{\mu_B B}{k_B T}\right)\right].
\end{aligned} \tag{40}
$$

Lo importante es que $S$ solo depende del cociente $B/T$.

{{< svg src="enfriamiento-magnetico.svg" alt="Entropía en función de la temperatura para dos campos, B1 y B2. La curva de B2 está por debajo. La flecha 1 baja de la curva de B1 a la de B2 a temperatura fija. La flecha 2 va hacia la izquierda, a entropía fija, hasta la curva de B1, y termina en una temperatura menor." caption="Los dos pasos del enfriamiento magnético. El campo B2 es mayor que B1. El eje vertical es la entropía dividida entre la constante de Boltzmann." >}}

El método tiene dos pasos:

1. **Se sube el campo muy despacio, de $B_1$ a $B_2$.** Como el cambio es lento,
   el baño mantiene fija la temperatura. Los espines se ordenan, su entropía
   baja y el calor se va al baño.
2. **Se baja el campo rápido, de $B_2$ a $B_1$.** No hay tiempo para
   intercambiar calor, así que $S$ se mantiene constante. Como $S$ solo depende
   de $B/T$, ese cociente tampoco cambia. Si $B$ baja, $T$ tiene que bajar en la
   misma proporción.

Al final, el campo es el mismo del comienzo, pero la temperatura es menor:

$$
T_{\text{final}} = \frac{B_1}{B_2}\, T_{\text{inicial}}.
$$

## Ejemplo: tres direcciones

Este problema salió en 2014 en el EUF, un examen de ingreso a posgrados de
física en Brasil. Tenemos $N$ átomos magnéticos que no interactúan. El momento
magnético $\vec{\mu}$ de cada uno solo puede apuntar en tres direcciones, con
energías

$$
E_0 = -\mu H, \qquad E_1 = E_2 = 0. \tag{41}
$$

{{< svg src="tres-direcciones.svg" alt="El campo H apunta hacia arriba. El momento 0 apunta hacia arriba y tiene energía menos mu H. El momento 1 apunta a la derecha y el momento 2 a la izquierda, los dos con energía cero." caption="Las tres direcciones posibles del momento magnético." >}}

El estado fundamental depende del signo de $H$:

- Si $H > 0$, es el estado 0.
- Si $H < 0$, son los estados 1 y 2. La degeneración es 2.

La función de partición de un átomo es $Z_1$ y la del sistema es $Z$:

$$
Z_1 = \sum_n e^{-\beta E_n} = 2 + e^{\beta\mu H}, \qquad Z = Z_1^N. \tag{42}
$$

Entonces

$$
F = -k_B T \ln Z = -N k_B T \ln(2 + e^{\beta\mu H}) \tag{43}
$$

y

$$
U = -\frac{\partial}{\partial \beta} \ln Z = -N \frac{\mu H\, e^{\beta\mu H}}{2 + e^{\beta\mu H}}. \tag{44}
$$

La entropía es $S = (U - F)/T$. Como tiene unidades de $k_B$, conviene
escribirla así:

$$
\frac{S}{N k_B} = -\beta\mu H \frac{e^{\beta\mu H}}{2 + e^{\beta\mu H}} + \ln(2 + e^{\beta\mu H}). \tag{45}
$$

{{< svg src="tres-direcciones-entropia.svg" alt="Entropía por átomo en función de la temperatura. Con H positivo empieza en cero. Con H negativo empieza en el logaritmo natural de 2. Las dos curvas se acercan al logaritmo natural de 3." caption="Entropía por átomo, dividida entre la constante de Boltzmann. El eje horizontal es la energía térmica dividida entre μ|H|." >}}

### Temperaturas bajas

**Si $H > 0$**, entonces $\beta\mu H \gg 1$ y podemos aproximar $2 + e^{\beta\mu
H} \approx e^{\beta\mu H}$:

$$
\frac{F}{N} \approx -k_B T \ln e^{\beta\mu H} = -\mu H, \tag{46a}
$$

$$
\frac{U}{N} \approx -\mu H \frac{e^{\beta\mu H}}{e^{\beta\mu H}} = -\mu H, \tag{46b}
$$

$$
\frac{S}{N k_B} \approx -\beta\mu H + \ln e^{\beta\mu H} = 0. \tag{46c}
$$

El estado fundamental es único y tiene energía $E_0 = -\mu H$. Por eso $S \to
0$, y tanto $U/N$ como $F/N$ tienden a $E_0$.

**Si $H < 0$**, entonces $\beta\mu H \ll -1$ y podemos aproximar $e^{\beta\mu H}
\approx 0$:

$$
\frac{F}{N} \approx -k_B T \ln 2 \to 0 \quad (\text{porque } T \to 0), \tag{47a}
$$

$$
\frac{U}{N} = -\mu H \frac{e^{\beta\mu H}}{2 + e^{\beta\mu H}} \approx 0, \tag{47b}
$$

$$
\frac{S}{N k_B} \approx \ln 2. \tag{47c}
$$

Ahora $U/N$ y $F/N$ tienden a cero, que es la energía de los estados 1 y 2. La
entropía por átomo tiende a $k_B \ln 2$, porque la degeneración es 2. Es justo
lo que dice la tercera ley.

### Temperaturas altas

Cuando $T \to \infty$, $e^{\beta\mu H} \approx 1$ para cualquier signo de $H$.
Las probabilidades son

$$
P_0 = \frac{e^{\beta\mu H}}{2 + e^{\beta\mu H}} \approx \frac{1}{3}, \tag{48a}
$$

$$
P_{1,2} = \frac{1}{2 + e^{\beta\mu H}} \approx \frac{1}{3}. \tag{48b}
$$

Los tres estados se vuelven igual de probables. Las cantidades termodinámicas
son

$$
F \approx -N k_B T \ln 3 \to -\infty, \tag{49a}
$$

$$
U \approx -\frac{N \mu H}{3}, \tag{49b}
$$

$$
S \approx N k_B \ln 3. \tag{49c}
$$

La energía por átomo tiende al promedio simple de las tres energías, $(-\mu H +
0 + 0)/3$. En la entropía aparece el logaritmo del número total de estados,
porque todos son igual de accesibles. Y como $F = U - TS$, con $U$ y $S$
finitas, $F$ tiende a $-\infty$.

## La segunda ley de la termodinámica

La segunda ley es una de las más profundas de la física. Lord Kelvin la enunció
así:

> «Es imposible una transformación cuyo único resultado final sea convertir en
> trabajo el calor tomado de una fuente que está toda a la misma temperatura».

La parte clave es «único resultado final». Por ejemplo, puedes calentar un gas
para que se expanda y empuje un pistón. Así obtienes trabajo de un baño a
temperatura fija. Pero ese no fue el único resultado, porque al final el gas
ocupa más volumen. Lo imposible es obtener trabajo sin cambiar nada más.

Ahora llevamos un sistema de $\lambda_i$ a $\lambda_f$. Si lo hacemos de forma
cuasiestática, la ecuación (17) dice que el trabajo es $W = \Delta F$. Si
regresamos, también de forma cuasiestática, el trabajo es $-\Delta F$. El total
es cero: volvimos al mismo estado y no obtuvimos trabajo. La segunda ley se
cumple.

Veamos ahora un proceso con tres pasos:

1. Cambiamos $\lambda$ de $\lambda_i$ a $\lambda_f$ de cualquier forma, rápida o
   lenta. El sistema puede quedar fuera del equilibrio.
2. Dejamos $\lambda$ fijo en $\lambda_f$ y esperamos a que el sistema vuelva al
   equilibrio con el baño.
3. Regresamos de $\lambda_f$ a $\lambda_i$ de forma cuasiestática.

{{< svg src="ciclo.svg" alt="Un ciclo de tres pasos. El primero va del equilibrio con lambda inicial a un estado fuera de equilibrio con lambda final. El segundo relaja hasta el equilibrio con lambda final. El tercero regresa lentamente al comienzo." caption="Un ciclo con un primer paso arbitrario y un regreso cuasiestático." >}}

Sea $W_1$ el trabajo del primer paso, que depende de cómo lo hagamos. En el
segundo no hay trabajo, y en el tercero el trabajo es $-\Delta F$. El total es

$$
W_{\text{tot}} = W_1 + W_2 + W_3 = W_1 - \Delta F.
$$

Al final volvimos al punto de partida. Si $W_{\text{tot}}$ fuera negativo,
habríamos sacado trabajo del baño sin ningún otro cambio, y eso es justo lo que
prohíbe la segunda ley. Entonces $W_{\text{tot}} \geq 0$, es decir, $W_1 \geq
\Delta F$. Si quitamos el subíndice, para **cualquier proceso**

$$
W \geq \Delta F. \tag{49'}
$$

Este es el enunciado matemático de la segunda ley. El trabajo mínimo para llevar
el sistema de $\lambda_i$ a $\lambda_f$ es $\Delta F$, y se alcanza en un
proceso cuasiestático.

## El trabajo como variable aleatoria

Hasta aquí tomamos la segunda ley como un postulado. Ahora vamos a deducirla.
Como trata de sistemas fuera del equilibrio, no está contenida en el formalismo
de Gibbs y hace falta una suposición más. Basta con una: el **balance
detallado**.

Seguiremos un camino moderno, que empezó con dos artículos:

- C. Jarzynski, _Physical Review Letters_ **78**, 2690 (1997).
- G. Crooks, _Journal of Statistical Physics_ **90**, 1481 (1998).

Su idea es tratar el trabajo como una variable aleatoria. Si el sistema está en
contacto con un baño, su microestado fluctúa todo el tiempo. Por eso, el trabajo
que haces sobre él también fluctúa. En un sistema macroscópico no se nota, pero
en uno pequeño sí. Puedes repetir el proceso muchas veces, siempre desde las
mismas condiciones iniciales, y estudiar la distribución del trabajo $P(W)$.

### El modelo

Haremos el cálculo como en el artículo de Crooks. Describimos el sistema con una
[cadena de
Markov]({{< relref "/apuntes/física-estadística/5-cadenas-de-markov" >}}), con
estados y tiempos discretos. $X_t$ es el estado en el tiempo $t$, y $E(n,
\lambda)$ es la energía del estado $n$ cuando el parámetro de trabajo vale
$\lambda$.

Al inicio, el sistema está en equilibrio a temperatura $T$ con el parámetro
$\lambda_0$. Su estado se sortea de la distribución de Gibbs:

$$
X_0 \sim P_n^{\text{eq}}(\lambda_0) = \frac{e^{-\beta E(n, \lambda_0)}}{Z(\lambda_0)}. \tag{50}
$$

Después, el agente externo cambia $\lambda$ en pasos instantáneos. En $t = 0$ lo
cambia de $\lambda_0$ a $\lambda_1$ y deja que el sistema evolucione hasta $t =
1$. Ahí lo cambia de $\lambda_1$ a $\lambda_2$, y así hasta un tiempo final
$\tau$:

$$
X_0 \xrightarrow{\lambda_1} X_1 \xrightarrow{\lambda_2} X_2 \longrightarrow \cdots \longrightarrow X_{\tau-1} \xrightarrow{\lambda_\tau} X_\tau. \tag{51}
$$

Las probabilidades evolucionan según

$$
p_n(t+1) = \sum_m Q_{nm}(\lambda_{t+1})\, p_m(t), \tag{52}
$$

donde $Q_{nm}$ es la probabilidad de pasar de $m$ a $n$. (No la confundas con el
calor $Q$, que no lleva subíndices.) La novedad es que ahora depende del tiempo,
a través de $\lambda$.

No sabemos cuánto valen los $Q_{nm}$. Solo les pedimos que cumplan el balance
detallado para cada valor de $\lambda$:

$$
Q_{nm}(\lambda)\, P_m^{\text{eq}}(\lambda) = Q_{mn}(\lambda)\, P_n^{\text{eq}}(\lambda), \tag{53}
$$

o bien

$$
\frac{Q_{nm}(\lambda)}{Q_{mn}(\lambda)} = \frac{e^{-\beta E(n, \lambda)}}{e^{-\beta E(m, \lambda)}}. \tag{54}
$$

Si $\lambda$ cambia muy despacio, el sistema siempre está cerca del equilibrio y
el proceso es cuasiestático. Si cambia rápido, las probabilidades $p_n(t)$ se
alejan mucho de las de equilibrio.

### El trabajo y el calor de cada paso

Cuando $\lambda$ salta de $\lambda_t$ a $\lambda_{t+1}$, el estado todavía no
cambia. El cambio de energía es trabajo:

$$
\delta W_t = E(X_t, \lambda_{t+1}) - E(X_t, \lambda_t). \tag{55}
$$

Después el sistema pasa a $X_{t+1}$ con $\lambda$ fijo. No hay trabajo, así que
el cambio de energía es calor:

$$
\delta Q_t = E(X_{t+1}, \lambda_{t+1}) - E(X_t, \lambda_{t+1}). \tag{56}
$$

{{< svg src="camino.svg" alt="Un camino en forma de escalera. Los tramos horizontales cambian lambda sin cambiar el estado y son trabajo. Los tramos verticales cambian el estado sin cambiar lambda y son calor." caption="Un camino de tres pasos. En cada tramo horizontal cambia λ y se hace trabajo. En cada tramo vertical cambia el estado y se intercambia calor." >}}

Sumamos todos los pasos. El trabajo total es

$$
W = \sum_{t=0}^{\tau-1} \left[E(X_t, \lambda_{t+1}) - E(X_t, \lambda_t)\right] \tag{57}
$$

y el calor total es

$$
Q = \sum_{t=0}^{\tau-1} \left[E(X_{t+1}, \lambda_{t+1}) - E(X_t, \lambda_{t+1})\right]. \tag{58}
$$

Al sumar los dos, casi todos los términos se cancelan. Solo quedan los extremos:

$$
\Delta U = Q + W = E(X_\tau, \lambda_\tau) - E(X_0, \lambda_0). \tag{59}
$$

Aquí se ve por qué la energía es una función de estado, mientras que $Q$ y $W$
no lo son. El cambio de energía solo depende del comienzo y del final. El
trabajo y el calor dependen de todo el camino.

### La probabilidad de un camino

$W$ es una variable aleatoria porque depende de todos los $X_t$. Para hallar su
distribución necesitamos la probabilidad del camino completo. Escribimos

$$
P(n_0, \ldots, n_\tau) = P(X_0 = n_0, \ldots, X_\tau = n_\tau).
$$

Por la propiedad de Markov, es un producto:

$$
P(n_0, \ldots, n_\tau) = Q_{n_\tau, n_{\tau-1}}(\lambda_\tau) \cdots Q_{n_1, n_0}(\lambda_1)\, P_{n_0}^{\text{eq}}(\lambda_0). \tag{60}
$$

La distribución del trabajo sale de la fórmula para transformar variables
aleatorias:

$$
P(W) = \sum_{n_0, \ldots, n_\tau} P(n_0, \ldots, n_\tau)\, \delta[W - W(n_0, \ldots, n_\tau)], \tag{61}
$$

donde $W(n_0, \ldots, n_\tau)$ es el trabajo (57) de ese camino. Calcular $P(W)$
es difícil y depende de cada problema. Por suerte, para deducir la segunda ley
no hace falta.

## El teorema de Crooks

Lo que sí necesitamos es el **proceso inverso**. El sistema empieza en
equilibrio con el parámetro $\lambda_\tau$, y el agente recorre los mismos
valores de $\lambda$ al revés:

$$
X_0 \xleftarrow{\lambda_1} X_1 \xleftarrow{\lambda_2} X_2 \longleftarrow \cdots \longleftarrow X_{\tau-1} \xleftarrow{\lambda_\tau} X_\tau.
$$

La probabilidad de recorrer el mismo camino al revés es

$$
P_R(n_\tau, \ldots, n_0) = Q_{n_0, n_1}(\lambda_1) \cdots Q_{n_{\tau-1}, n_\tau}(\lambda_\tau)\, P_{n_\tau}^{\text{eq}}(\lambda_\tau). \tag{62}
$$

El trabajo de ese camino es el de ida con el signo cambiado. Por eso, la
distribución del trabajo en el proceso inverso es

$$
P_R(W) = \sum_{n_0, \ldots, n_\tau} P_R(n_\tau, \ldots, n_0)\, \delta[W + W(n_0, \ldots, n_\tau)]. \tag{63}
$$

Las dos distribuciones están relacionadas. Para verlo, dividimos (60) entre
(62):

$$
\begin{aligned}
\frac{P(n_0, \ldots, n_\tau)}{P_R(n_\tau, \ldots, n_0)} = {} &\left[\frac{Q_{n_\tau, n_{\tau-1}}(\lambda_\tau)}{Q_{n_{\tau-1}, n_\tau}(\lambda_\tau)}\right] \cdots \left[\frac{Q_{n_1, n_0}(\lambda_1)}{Q_{n_0, n_1}(\lambda_1)}\right] \\
&\times \frac{P_{n_0}^{\text{eq}}(\lambda_0)}{P_{n_\tau}^{\text{eq}}(\lambda_\tau)}.
\end{aligned}
$$

Por el balance detallado (54), cada corchete es $e^{-\beta\, \delta Q_t}$, donde
$\delta Q_t$ es el calor (56) de ese paso. El producto de todos es $e^{-\beta
Q}$. El último factor es

$$
\frac{P_{n_0}^{\text{eq}}(\lambda_0)}{P_{n_\tau}^{\text{eq}}(\lambda_\tau)} = e^{\beta [E(n_\tau, \lambda_\tau) - E(n_0, \lambda_0)]}\, \frac{Z(\lambda_\tau)}{Z(\lambda_0)} = e^{\beta \Delta U}\, \frac{Z(\lambda_\tau)}{Z(\lambda_0)}.
$$

Como $\Delta U - Q = W$, nos queda

$$
\frac{P(n_0, \ldots, n_\tau)}{P_R(n_\tau, \ldots, n_0)} = e^{\beta W(n_0, \ldots, n_\tau)}\, \frac{Z(\lambda_\tau)}{Z(\lambda_0)}. \tag{64}
$$

Además, $F = -k_B T \ln Z$, es decir, $Z = e^{-\beta F}$. Entonces

$$
\frac{Z(\lambda_\tau)}{Z(\lambda_0)} = \frac{e^{-\beta F(\lambda_\tau)}}{e^{-\beta F(\lambda_0)}} = e^{-\beta \Delta F}, \tag{65}
$$

donde

$$
\Delta F = F(\lambda_\tau) - F(\lambda_0). \tag{66}
$$

Para cada camino se cumple, entonces,

$$
\frac{P(n_0, \ldots, n_\tau)}{P_R(n_\tau, \ldots, n_0)} = e^{\beta [W(n_0, \ldots, n_\tau) - \Delta F]}. \tag{67}
$$

Ahora despejamos $P(n_0, \ldots, n_\tau)$ y lo reemplazamos en (61). La delta
solo deja los caminos cuyo trabajo es $W$, así que la exponencial sale de la
suma:

$$
\begin{aligned}
P(W) = {} &e^{\beta (W - \Delta F)} \\
&\times \sum_{n_0, \ldots, n_\tau} P_R(n_\tau, \ldots, n_0)\, \delta[W - W(n_0, \ldots, n_\tau)].
\end{aligned}
$$

Según (63), la suma que queda es $P_R(-W)$. Llegamos al **teorema de fluctuación
de Crooks**:

$$
\frac{P(W)}{P_R(-W)} = e^{\beta (W - \Delta F)}. \tag{68}
$$

No lo confundas con el teorema de fluctuación-disipación, que es otra cosa.

### Qué dice el teorema

La ecuación (68) es exacta, y vale para procesos tan alejados del equilibrio
como quieras.

En un proceso cuasiestático, el trabajo es exactamente $\Delta F$. Entonces
$P(W) = P_R(-W)$: si regresas, el trabajo es el mismo con el signo cambiado. Por
eso decimos que los procesos cuasiestáticos son **reversibles**. Si el proceso
no es cuasiestático, la ida y la vuelta no son equivalentes y el proceso es
**irreversible**.

{{< svg src="crooks.svg" alt="Dos curvas en forma de campana que se cruzan cuando W es igual a delta F. La del proceso inverso está a la izquierda y la del proceso directo a la derecha. Está sombreada la parte de la curva directa que queda a la izquierda del cruce." caption="Un ejemplo que cumple el teorema de Crooks. Las dos curvas se cruzan en W = ΔF. El área sombreada es la probabilidad de que W sea menor que ΔF." >}}

El teorema también sirve para medir $\Delta F$. Cuando $W = \Delta F$, el lado
derecho de (68) vale 1, así que las curvas $P(W)$ y $P_R(-W)$ se cruzan justo
ahí, sin importar qué tan rápido sea el proceso.

Esto se comprobó en un experimento con moléculas individuales de ARN, publicado
en [_Nature_ en 2005](https://doi.org/10.1038/nature04061) por D. Collin y
colaboradores. Con unas pinzas ópticas estiraron cada molécula hasta desplegarla
y después la dejaron plegarse. Lo repitieron cientos de veces, a tres
velocidades distintas. Las curvas cambiaban con la velocidad, pero siempre se
cruzaban cerca de $110\, k_B T$.

## La igualdad de Jarzynski

Con $P(W)$ podemos calcular cualquier promedio. Por ejemplo,

$$
\langle W \rangle = \int W P(W)\, dW. \tag{69}
$$

Calculemos la [función
característica]({{< relref "/apuntes/física-estadística/3-función-característica" >}})
$\langle e^{isW} \rangle$, pero con $is = -\beta$. Usamos (68) para reemplazar
$P(W)$:

$$
\begin{aligned}
\langle e^{-\beta W} \rangle &= \int e^{-\beta W} P(W)\, dW \\
&= \int e^{-\beta W} P_R(-W)\, e^{\beta (W - \Delta F)}\, dW \\
&= e^{-\beta \Delta F} \underbrace{\int P_R(-W)\, dW}_{1}.
\end{aligned}
$$

Por lo tanto,

$$
\boxed{\langle e^{-\beta W} \rangle = e^{-\beta \Delta F}} \tag{70}
$$

Esta es la **igualdad de Jarzynski**. Jarzynski la encontró en 1997 para
sistemas hamiltonianos, y un año después Crooks la dedujo para cadenas de
Markov. En nuestra deducción solo usamos dos cosas: el sistema parte del
equilibrio y cumple el balance detallado.

## La segunda ley, deducida

Las ecuaciones (68) y (70) son igualdades exactas, incluso muy lejos del
equilibrio. Eso es muy raro. Sabemos poco de los sistemas fuera del equilibrio,
y casi siempre lo único que tenemos son desigualdades, que dicen mucho menos que
una igualdad.

La segunda ley está contenida en ellas. Para verlo usamos la **desigualdad de
Jensen**, que vale para funciones convexas como $e^{-x}$:

$$
\boxed{\langle e^{-\beta W} \rangle \geq e^{-\beta \langle W \rangle}} \tag{71}
$$

En este caso es fácil de demostrar. Para cualquier $x$ se cumple $e^x \geq 1 +
x$. Tomamos $x = -\beta (W - \langle W \rangle)$ y promediamos. El promedio de
$x$ es cero, así que $\langle e^{-\beta (W - \langle W \rangle)} \rangle \geq
1$, que es lo mismo que (71).

Con (70), la desigualdad se convierte en

$$
e^{-\beta \langle W \rangle} \leq \langle e^{-\beta W} \rangle = e^{-\beta \Delta F}.
$$

El logaritmo es una función creciente, así que podemos aplicarlo a los dos
lados: $-\beta \langle W \rangle \leq -\beta \Delta F$. Es decir,

$$
\boxed{\langle W \rangle \geq \Delta F} \tag{72}
$$

Recuperamos la segunda ley (49'), pero para el **trabajo promedio**. En un
sistema macroscópico, la ley de los grandes números hace que $W$ y $\langle W
\rangle$ sean prácticamente iguales. Por eso la termodinámica solo habla de $W$.

En un sistema microscópico, la segunda ley también se cumple, pero solo en
promedio. Como el trabajo fluctúa, en algunas repeticiones puede pasar que $W <
\Delta F$. Son **violaciones locales de la segunda ley**, y su probabilidad es

$$
P(W < \Delta F) = \int_{-\infty}^{\Delta F} P(W)\, dW. \tag{73}
$$

En un sistema macroscópico, esta probabilidad es absurdamente pequeña. En uno
microscópico, estas violaciones se pueden observar.

### Un experimento con un solo espín

En 2014, Tiago Batalhão y colaboradores comprobaron estas relaciones en un
sistema cuántico. Lo publicaron en
[_Physical Review Letters_ **113**, 140601](https://doi.org/10.1103/PhysRevLett.113.140601).
Usaron resonancia magnética nuclear en moléculas de cloroformo. El sistema era
el espín del núcleo de carbono 13, y el espín del hidrógeno servía para medir el
trabajo.

Un espín 1/2 tiene dos energías al inicio y dos al final, así que el trabajo
solo puede tomar cuatro valores. La distribución que midieron tiene justamente
cuatro picos. Con ella comprobaron el teorema de Crooks y la igualdad de
Jarzynski, dentro del error experimental.
