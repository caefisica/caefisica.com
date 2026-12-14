---
title: "Cálculo vectorial"
description:
  "Vectores en ℝⁿ, curvas en el espacio, longitud de arco y curvatura, y
  derivadas de funciones de dos variables: gradiente y plano tangente."
lead:
  "Vectores en ℝⁿ, curvas en el espacio, longitud de arco y curvatura, y
  derivadas de funciones de dos variables: gradiente y plano tangente."
date: 2022-02-01T02:00:00
draft: false
weight: 20
contributors: ["richard-avalos"]
types: ["matemática"]
---

El cálculo vectorial lleva las derivadas y las integrales de una variable a
funciones reales y vectoriales de una o más variables.

{{< alert icon="👉" text="Requisitos: una buena base de derivadas e integrales de una variable." />}}

## Vectores en ℝⁿ

Los vectores son objetos matemáticos que tienen módulo, dirección y sentido. Se
representan gráficamente mediante una flecha.

{{< svg src="vector.typ" alt="Flecha que muestra el módulo, la dirección, el sentido y el punto de aplicación de un vector" caption="Componentes de un vector." >}}

Un vector en $\mathbb{R}^3$ es una terna ordenada de números reales:

$$
\vec{u}=(x,y,z)
$$

El espacio vectorial $\mathbb{R}^n$ es el conjunto de las n-tuplas ordenadas de
números reales $(x_1,x_2,\ldots,x_n)$, con $x_i \in \mathbb{R}$ y $1\leq i \leq
n$. Sus elementos se llaman vectores de orden $n$:

$$
\vec{u}=(u_1,u_2,u_3,\ldots,u_n)
$$

### Norma de un vector

La norma o _longitud_ de un vector $\vec{u}=(u_1,u_2,\ldots,u_n)$ está definida
como:

$$
|\vec{u}|=\sqrt{u_1^2+u_2^2+\ldots+u_n^2}
$$

### Distancia entre dos puntos

La distancia entre los puntos $\vec{u}=(u_1,\ldots,u_n)$ y
$\vec{v}=(v_1,\ldots,v_n)$ es:

$$
d(\vec{v},\vec{u})=|\vec{v}-\vec{u}|=\sqrt{(v_1-u_1)^2+\ldots+(v_n-u_n)^2}
$$

### Producto escalar

Para los vectores $\vec{u}=(u_1,\ldots,u_n)$ y $\vec{v}=(v_1,\ldots,v_n)$ en
$\mathbb{R}^n$, el producto escalar es:

$$
\vec{u} \cdot \vec{v}=u_1v_1+u_2v_2+\ldots+u_nv_n=\sum_{i=1}^n u_iv_i
$$

### Producto vectorial

Para los vectores $\vec{u}=(u_1,u_2,u_3)$ y $\vec{v}=(v_1,v_2,v_3)$ en
$\mathbb{R}^3$, el producto vectorial es:

$$
\vec{u} \times \vec{v}=\begin{vmatrix}
\hat{i} & \hat{j} & \hat{k} \\
u_1 & u_2 & u_3 \\
v_1 & v_2 & v_3
\end{vmatrix}
$$

## Funciones vectoriales de una variable real

Una función vectorial de una variable real tiene su dominio en un subconjunto de
$\mathbb{R}$ y su contradominio en $\mathbb{R}^n$. Asocia a cada elemento $t$ de
un conjunto $D$ de números reales un único vector $f(t)$:

$$
\begin{aligned}
f:D \subseteq \mathbb{R} & \rightarrow \mathbb{R}^n \\
t & \mapsto f(t)=\left(x_1(t),x_2(t),\ldots,x_n(t)\right)
\end{aligned}
$$

Una función vectorial de una variable real describe una curva en el espacio. Una
superficie necesita dos parámetros.

### Dominio

El dominio de $f(t)$ son los valores permitidos de $t$. Si $f(t)$ está definida
por sus funciones componentes y el dominio no se especifica, se toma la
intersección de los dominios de las componentes. Ese es el dominio natural de
$f$:

$$
\operatorname{Dom}(f)=\bigcap_{i=1}^n \operatorname{Dom}(x_i)
$$

### Límite y continuidad

El límite de una función vectorial se toma componente a componente. Si
$f(t)=(x_1(t),x_2(t),\ldots,x_n(t))$, entonces

$$
\lim_{t \rightarrow a} f(t)=\left( \lim_{t \rightarrow a} x_1(t), \lim_{t \rightarrow a} x_2(t),\ldots, \lim_{t \rightarrow a} x_n(t) \right)
$$

siempre que los límites de las componentes existan. La función $f$ es continua
en $a$ si:

$$
\lim_{t \rightarrow a} f(t)=f(a)
$$

### Curvas en el espacio

Sean $x_1$, $x_2$ y $x_3$ funciones continuas con valores reales en un intervalo
$I$. El conjunto $C$ de todos los puntos $(x,y,z)$ del espacio tales que

$$
x=x_1(t), \qquad y=x_2(t), \qquad z=x_3(t)
$$

es una curva. Estas son las **ecuaciones paramétricas** de $C$, y $t$ es el
**parámetro**. Con la función vectorial

$$
\mathbf{r}(t)=\langle x_1(t),x_2(t),x_3(t)\rangle
$$

$\mathbf{r}(t)$ es el vector de posición del punto $P(x_1(t),x_2(t),x_3(t))$ de
$C$. Toda función vectorial continua $\mathbf{r}$ define así una curva, trazada
por la punta del vector $\mathbf{r}(t)$ cuando $t$ varía.

### Derivadas

La derivada de una función vectorial se define como la de una función real:

$$
\frac{d\mathbf{r}}{dt}=\mathbf{r}'(t)=\lim_{h\rightarrow 0} \frac{\mathbf{r}(t+h)-\mathbf{r}(t)}{h}
$$

Cuando $h \rightarrow 0$, el cociente se acerca a un vector sobre la recta
tangente. Por eso $\mathbf{r}'(t)$ se llama vector tangente a la curva en $P$,
siempre que exista y sea distinto de cero. La recta tangente a $C$ en $P$ pasa
por $P$ y es paralela a $\mathbf{r}'(t)$. El vector tangente unitario es:

$$
\mathbf{T}(t)=\frac{\mathbf{r}'(t)}{|\mathbf{r}'(t)|}
$$

**Teorema.** Si $\mathbf{r}(t)=\langle
x_1(t),x_2(t),x_3(t)\rangle=x_1(t)\hat{i}+x_2(t)\hat{j}+x_3(t)\hat{k}$, con
$x_1$, $x_2$ y $x_3$ derivables, entonces:

$$
\mathbf{r}'(t)=\langle x_1'(t),x_2'(t),x_3'(t) \rangle=x_1'(t)\hat{i}+x_2'(t)\hat{j}+x_3'(t)\hat{k}
$$

### Integrales

La integral definida de una función vectorial continua se define como la de una
función real, salvo que el resultado es un vector. Se calcula con las integrales
de sus componentes:

$$
\begin{aligned}
\int_a^b \mathbf{r}(t)\,dt & = \lim_{n \rightarrow \infty} \sum_{i=1}^n \mathbf{r}(t_i^{*})\Delta t \\
& = \lim_{n\rightarrow \infty} \left[ \left( \sum_{i=1}^n x_1(t_i^{*})\Delta t \right)\hat{i}+\left( \sum_{i=1}^n x_2(t_i^{*})\Delta t \right)\hat{j}+\left( \sum_{i=1}^n x_3(t_i^{*})\Delta t \right)\hat{k} \right]
\end{aligned}
$$

Es decir:

$$
\int_a^b \mathbf{r}(t)\,dt=\left( \int_a^b x_1(t)\,dt \right)\hat{i}+\left( \int_a^b x_2(t)\,dt \right)\hat{j}+\left( \int_a^b x_3(t)\,dt \right)\hat{k}
$$

El teorema fundamental del cálculo se extiende a las funciones vectoriales
continuas:

$$
\int_a^b \mathbf{r}(t)\,dt=\Big[\mathbf{R}(t)\Big]_a^b =\mathbf{R}(b)-\mathbf{R}(a)
$$

donde $\mathbf{R}$ es una antiderivada de $\mathbf{r}$, es decir
$\mathbf{R}'(t)=\mathbf{r}(t)$.

### Longitud de arco

Sea una curva con ecuación vectorial $\mathbf{r}(t)=\langle x_1(t),x_2(t),x_3(t)
\rangle$, $a\leq t \leq b$, donde $x_1'$, $x_2'$ y $x_3'$ son continuas. Si la
curva se recorre exactamente una vez cuando $t$ va de $a$ a $b$, su longitud es:

$$
L=\int_a^b \sqrt{\left(\frac{dx}{dt} \right)^2+\left(\frac{dy}{dt} \right)^2+\left(\frac{dz}{dt} \right)^2}\,dt=\int_a^b |\mathbf{r}'(t)|\,dt
$$

### Curvatura

La curvatura de $C$ en un punto mide lo rápido que la curva cambia de dirección
en ese punto. Es la magnitud de la razón de cambio del vector tangente unitario
respecto de la longitud de arco $s$:

$$
\kappa=\left| \frac{d\mathbf{T}}{ds} \right|=\frac{|\mathbf{T}'(t)|}{|\mathbf{r}'(t)|}
$$

**Teorema.** La curvatura de la curva dada por $\mathbf{r}$ es:

$$
\kappa=\frac{|\mathbf{r}'(t)\times \mathbf{r}''(t)|}{|\mathbf{r}'(t)|^3}
$$

## Funciones reales de variable vectorial

### Funciones de varias variables

**Definición.** Una función $f$ de dos variables es una regla que asigna a cada
par ordenado de números reales $(x,y)$ de un conjunto $D$ un único número real
$f(x,y)$. El conjunto $D$ es el dominio de $f$, y su rango es el conjunto de
valores que $f$ toma.

Se escribe $z=f(x,y)$ para el valor de $f$ en un punto $(x,y)$. Las variables
$x$ e $y$ son independientes y $z$ es la variable dependiente.

**Ejemplo.** Para $f(x,y)=\dfrac{\sqrt{x+y+1}}{x-1}$, evaluar $f(3,5)$ y
determinar el dominio.

$$
f(3,5)=\frac{\sqrt{3+5+1}}{3-1}=\frac{\sqrt{9}}{2}=\frac{3}{2}
$$

La expresión tiene sentido si el denominador no es cero y la cantidad bajo la
raíz no es negativa:

$$
D=\{(x,y) \mid x+y+1\geq 0,\ x \neq 1 \}
$$

La desigualdad $x+y+1\geq 0$ describe los puntos sobre la recta $y=-x-1$ o por
encima de ella. La condición $x\neq 1$ excluye los puntos de la recta $x=1$.

Las **curvas de nivel** de una función $f$ de dos variables son las curvas
$f(x,y)=k$, con $k$ constante. Cada una reúne los puntos del dominio donde la
gráfica de $f$ tiene altura $k$.

### Límite y continuidad

**Definición.** Sea $f$ una función de dos variables cuyo dominio $D$ incluye
puntos arbitrariamente cercanos a $(a,b)$. El límite de $f(x,y)$ cuando $(x,y)$
tiende a $(a,b)$ es $L$,

$$
\lim_{(x,y)\rightarrow (a,b)} f(x,y)=L
$$

si para cada $\varepsilon > 0$ existe un $\delta > 0$ tal que, si $(x,y) \in D$
y $0 < \sqrt{(x-a)^2+(y-b)^2} < \delta$, entonces $|f(x,y)-L|< \varepsilon$.

**Definición.** Una función $f$ de dos variables es continua en $(a,b)$ si:

$$
\lim_{(x,y) \rightarrow (a,b)} f(x,y)=f(a,b)
$$

$f$ es continua en $D$ si es continua en cada punto de $D$.

### Derivadas parciales

Si $f$ es una función de las variables $x$ e $y$, sus derivadas parciales son:

$$
f_x=\frac{\partial f}{\partial x}=\lim_{h \rightarrow 0} \frac{f(x+h,y)-f(x,y)}{h}
$$

$$
f_y=\frac{\partial f}{\partial y}=\lim_{h \rightarrow 0} \frac{f(x,y+h)-f(x,y)}{h}
$$

#### Derivadas de orden superior

Las derivadas parciales $f_x$ y $f_y$ también son funciones de dos variables.
Sus derivadas parciales son las segundas derivadas parciales de $f$:

$$
\begin{aligned}
(f_x)_x=f_{xx}&=\frac{\partial}{\partial x} \left( \frac{\partial f}{\partial x} \right)=\frac{\partial^2 f}{\partial x^2} \\
(f_x)_y=f_{xy}&=\frac{\partial}{\partial y} \left( \frac{\partial f}{\partial x} \right)=\frac{\partial^2 f}{\partial y \partial x} \\
(f_y)_x=f_{yx}&=\frac{\partial}{\partial x} \left( \frac{\partial f}{\partial y} \right)=\frac{\partial^2 f}{\partial x \partial y} \\
(f_y)_y=f_{yy}&=\frac{\partial}{\partial y} \left( \frac{\partial f}{\partial y} \right)=\frac{\partial^2 f}{\partial y^2}
\end{aligned}
$$

### Derivada direccional y gradiente

**Definición.** La **derivada direccional** de $f$ en $(x_0,y_0)$ en la
dirección del vector unitario $\mathbf{u}=\langle a, b \rangle$ es:

$$
D_{\mathbf{u}} f(x_0,y_0)=\lim_{h \rightarrow 0} \frac{f(x_0+ha,y_0+hb)-f(x_0,y_0)}{h}
$$

**Teorema.** Si $f$ es derivable, tiene derivada direccional en la dirección de
cualquier vector unitario $\mathbf{u}=\langle a,b \rangle$, y

$$
D_{\mathbf{u}} f(x,y)=f_x (x,y)\,a+f_y (x,y)\,b
$$

**Definición.** El gradiente de una función $f$ de dos variables es la función
vectorial

$$
\nabla f(x,y)=\langle f_x (x,y), f_y(x,y) \rangle = \frac{\partial f}{\partial x} \hat{i}+\frac{\partial f}{\partial y} \hat{j}
$$

**Ejemplo.** Si $f(x,y)=\sin x+e^{xy}$, entonces:

$$
\nabla f(x,y)= \langle \cos x +ye^{xy},\ xe^{xy} \rangle
$$

Con el gradiente, la derivada direccional es la proyección escalar de $\nabla f$
sobre $\mathbf{u}$:

$$
D_{\mathbf{u}} f(x,y)= \nabla f(x,y) \cdot \mathbf{u}
$$

### Plano tangente y recta normal

**Teorema.** Si una superficie $S$ tiene ecuación $f(x,y,z)=0$, con $f_x$, $f_y$
y $f_z$ continuas, y $P_0(x_0,y_0,z_0)$ es un punto de $S$, entonces
$\vec{N}=\nabla f(x_0,y_0,z_0)$ es un vector normal a $S$ en $P_0$.

El plano tangente a $S$ en $P_0$ es el plano con vector normal $\vec{N}$:

$$
f_x(x_0,y_0,z_0)(x-x_0)+f_y(x_0,y_0,z_0)(y-y_0)+f_z(x_0,y_0,z_0)(z-z_0)=0
$$

La recta normal a $S$ en $P_0$ pasa por $P_0$ en la dirección de $\vec{N}$. Su
ecuación simétrica es:

$$
\frac{x-x_0}{f_x(x_0,y_0,z_0)}=\frac{y-y_0}{f_y(x_0,y_0,z_0)}=\frac{z-z_0}{f_z(x_0,y_0,z_0)}
$$
