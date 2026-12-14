---
title: "Análisis vectorial"
description:
  "La notación indicial, el tensor delta de Kronecker, el producto vectorial con
  el tensor de Levi-Civita, la derivada direccional y el teorema de Helmholtz."
lead:
  "La notación indicial, el tensor delta de Kronecker, el producto vectorial con
  el tensor de Levi-Civita, la derivada direccional y el teorema de Helmholtz."
date: 2026-12-14T00:00:00-05:00
draft: false
weight: 10
contributors: ["richard-avalos"]
types: ["física"]
---

## Producto escalar de vectores

Sea el vector $\vec{A} = A_x \hat{i} + A_y \hat{j} + A_z \hat{k} = A_x
\hat{e}_x + A_y \hat{e}_y + A_z \hat{e}_z$ o también

$$
\vec{A} = A_1 \hat{e}_1 + A_2 \hat{e}_2 + A_3 \hat{e}_3 = \underbrace{\sum_{i=1}^3 A_i \hat{e}_i}_{\text{notación indicial}}
$$

En la notación de Einstein, la suma está implícita en el índice repetido:
$\vec{A} = A_i \hat{e}_i$. Por lo tanto el producto escalar lo podemos expresar
como

$$
\vec{A} \cdot \vec{B} = A_1 B_1 + A_2 B_2 + A_3 B_3 = \sum_{i=1}^3 A_i B_i
$$

## Tensor delta de Kronecker

El tensor delta de Kronecker es un tensor de rango 2 y simétrico, definido por

$$
\delta_{ij} = \begin{cases} 1 & \text{si } i = j \\ 0 & \text{si } i \neq j \end{cases}
$$

Entonces:

$$
\begin{cases} \hat{e}_1 \cdot \hat{e}_1 = \hat{e}_2 \cdot \hat{e}_2 = \hat{e}_3 \cdot \hat{e}_3 = 1 \\ \hat{e}_1 \cdot \hat{e}_2 = \hat{e}_2 \cdot \hat{e}_3 = \hat{e}_1 \cdot \hat{e}_3 = 0 \end{cases} \qquad \hat{e}_i \cdot \hat{e}_j = \delta_{ij}
$$

Por lo tanto:

$$
\sum_{i=1}^3 a_i \delta_{ij} = a_1 \delta_{1j} + a_2 \delta_{2j} + a_3 \delta_{3j} = a_j
$$

**Nota.**

$$
\begin{aligned}
\hat{i} \cdot \hat{i} = 1, \quad \hat{i} \cdot \hat{j} = 0 \quad &\rightarrow \quad \text{coordenadas cartesianas} \\
\hat{e}_\rho \cdot \hat{e}_\rho = 1, \quad \hat{e}_\rho \cdot \hat{e}_\phi = 0 \quad &\rightarrow \quad \text{coordenadas cilíndricas} \\
\hat{e}_r \cdot \hat{e}_r = 1, \quad \hat{e}_r \cdot \hat{e}_\phi = 0 \quad &\rightarrow \quad \text{coordenadas esféricas}
\end{aligned}
$$

La matriz identidad $I_{n \times n}$ tiene entradas iguales a la delta de
Kronecker: $I_{ij} = \delta_{ij}$. En dos dimensiones:

$$
\delta_{ij} = \begin{pmatrix} 1 & 0 \\ 0 & 1 \end{pmatrix}
$$

En tres dimensiones:

$$
\delta_{ij} = \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 1 \end{pmatrix}
$$

La delta de Kronecker no está definida para números complejos.

### Propiedades

$$
\sum_j \delta_{ij} a_j = a_i
$$

$$
\sum_k \delta_{ik} \delta_{kj} = \delta_{ij}
$$

$$
\sum_i a_i \delta_{ij} = a_j
$$

$$
\delta_{nm} = \frac{1}{N} \sum_{k=1}^N e^{\frac{2\pi i k}{N} (n-m)}
$$

Sean:

$$
\begin{cases} \vec{A} = \displaystyle \sum_{i=1}^3 A_i \hat{e}_i \\ \vec{B} = \displaystyle \sum_{j=1}^3 B_j \hat{e}_j \end{cases} \qquad \vec{A} \cdot \vec{B} = \sum_{i=1}^3 \sum_{j=1}^3 A_i B_j (\hat{e}_i \cdot \hat{e}_j) = \sum_{i,j} A_i B_j \delta_{ij}
$$

## Producto vectorial

Si tenemos dos vectores $\vec{A}$ y $\vec{B}$ de la forma

$$
\begin{aligned}
\vec{A} &= A_1 \hat{e}_1 + A_2 \hat{e}_2 + A_3 \hat{e}_3 \\
\vec{B} &= B_1 \hat{e}_1 + B_2 \hat{e}_2 + B_3 \hat{e}_3
\end{aligned}
$$

el producto vectorial está definido como

$$
\vec{A} \times \vec{B} = \begin{vmatrix} \hat{e}_1 & \hat{e}_2 & \hat{e}_3 \\ A_1 & A_2 & A_3 \\ B_1 & B_2 & B_3 \end{vmatrix} = (A_2 B_3 - A_3 B_2)\hat{e}_1 + (A_3 B_1 - A_1 B_3)\hat{e}_2 + (A_1 B_2 - A_2 B_1)\hat{e}_3
$$

**Coordenadas cartesianas:**

$$
\begin{cases} \hat{i} \times \hat{j} = \hat{k} \rightarrow \hat{j} \times \hat{i} = -\hat{k} \\ \hat{j} \times \hat{k} = \hat{i} \rightarrow \hat{k} \times \hat{j} = -\hat{i} \\ \hat{i} \times \hat{i} = 0 \end{cases}
$$

**Coordenadas esféricas:**

$$
\begin{cases} \hat{e}_r \times \hat{e}_\theta = \hat{e}_\varphi \rightarrow \hat{e}_\theta \times \hat{e}_r = -\hat{e}_\varphi \\ \hat{e}_\theta \times \hat{e}_\varphi = \hat{e}_r \rightarrow \hat{e}_\varphi \times \hat{e}_\theta = -\hat{e}_r \\ \hat{e}_r \times \hat{e}_r = 0 \end{cases}
$$

**Coordenadas cilíndricas:**

$$
\begin{cases} \hat{e}_\rho \times \hat{e}_\phi = \hat{e}_z \rightarrow \hat{e}_\phi \times \hat{e}_\rho = -\hat{e}_z \\ \hat{e}_\phi \times \hat{e}_z = \hat{e}_\rho \rightarrow \hat{e}_z \times \hat{e}_\phi = -\hat{e}_\rho \\ \hat{e}_\rho \times \hat{e}_\rho = 0 \end{cases}
$$

## Tensor de Levi-Civita

El tensor de Levi-Civita es un tensor de rango 3 y antisimétrico, definido como

$$
\varepsilon_{ijk} = \begin{cases} 1 & \text{si hay permutación par de } i, j, k \text{ (permutación cíclica)} \\ 0 & \text{si dos índices se repiten} \\ -1 & \text{si hay permutación impar de } i, j, k \text{ (permutación anticíclica)} \end{cases}
$$

**Regla:**

$$
\varepsilon_{ijk} = \varepsilon_{jki} = \varepsilon_{kij} = 1, \qquad \varepsilon_{ikj} = \varepsilon_{kji} = \varepsilon_{jik} = -1
$$

o

$$
\varepsilon_{123} = \varepsilon_{231} = \varepsilon_{312} = 1, \qquad \varepsilon_{132} = \varepsilon_{321} = \varepsilon_{213} = -1
$$

**Nota.** El producto de dos tensores de Levi-Civita que comparten un índice se
expresa con deltas de Kronecker:

$$
\varepsilon_{ijk} \varepsilon_{nmk} = \delta_{in} \delta_{jm} - \delta_{im} \delta_{nj}
$$

Si el segundo tensor tiene los índices $k$ y $m$ intercambiados:

$$
\varepsilon_{ijk} \varepsilon_{nkm} = \varepsilon_{ijk}(-\varepsilon_{nmk}) = \delta_{im} \delta_{nj} - \delta_{in} \delta_{jm}
$$

Analizando el producto vectorial componente a componente:

$$
\vec{A} \times \vec{B} = (A_2 B_3 - A_3 B_2)\hat{e}_1 + (A_3 B_1 - A_1 B_3)\hat{e}_2 + (A_1 B_2 - A_2 B_1)\hat{e}_3
$$

- La primera componente:

  $$
  (\vec{A} \times \vec{B})_1 = (A_2 B_3 - A_3 B_2) = \varepsilon_{123} A_2 B_3 + \varepsilon_{132} A_3 B_2 = \sum_{jk} \varepsilon_{1jk} A_j B_k
  $$

- La segunda componente:

  $$
  (\vec{A} \times \vec{B})_2 = (A_3 B_1 - A_1 B_3) = \varepsilon_{231} A_3 B_1 + \varepsilon_{213} A_1 B_3 = \sum_{jk} \varepsilon_{2jk} A_j B_k
  $$

- La tercera componente:

  $$
  (\vec{A} \times \vec{B})_3 = (A_1 B_2 - A_2 B_1) = \varepsilon_{312} A_1 B_2 + \varepsilon_{321} A_2 B_1 = \sum_{jk} \varepsilon_{3jk} A_j B_k
  $$

Por lo tanto:

$$
\vec{A} \times \vec{B} = \sum_{jk} \varepsilon_{1jk} A_j B_k \, \hat{e}_1 + \sum_{jk} \varepsilon_{2jk} A_j B_k \, \hat{e}_2 + \sum_{jk} \varepsilon_{3jk} A_j B_k \, \hat{e}_3 = \sum_{ijk} \varepsilon_{ijk} A_j B_k \, \hat{e}_i
$$

O también:

$$
\vec{A} \times \vec{B} = \sum_{jk} \left[ \left( \varepsilon_{1jk} \hat{e}_1 + \varepsilon_{2jk} \hat{e}_2 + \varepsilon_{3jk} \hat{e}_3 \right) A_j B_k \right] = \sum_{ijk} \varepsilon_{ijk} \hat{e}_i A_j B_k
$$

**Nota.** A la delta de Kronecker se le llama también **operador de
sustitución**:

$$
\delta_{ij} V_i = V_j
$$

Otra forma de expresar el tensor de Levi-Civita es:

$$
\varepsilon_{ijk} = \frac{1}{2}(i-j)(j-k)(k-i)
$$

Notar que:

$$
\varepsilon_{ijk} \delta_{li} = \varepsilon_{ljk}
$$

El tensor de Levi-Civita también se puede escribir como un determinante de
deltas de Kronecker. Partiendo de $\varepsilon_{ijk} = \varepsilon_{lmn}
\delta_{li} \delta_{mj} \delta_{nk}$:

$$
\begin{aligned}
\varepsilon_{ijk} &= \delta_{1i} \delta_{2j} \delta_{3k} - \delta_{1i} \delta_{3j} \delta_{2k} - \delta_{2i} \delta_{1j} \delta_{3k} + \delta_{3i} \delta_{1j} \delta_{2k} + \delta_{2i} \delta_{3j} \delta_{1k} - \delta_{3i} \delta_{2j} \delta_{1k} \\
&= \delta_{1i}(\delta_{2j} \delta_{3k} - \delta_{3j} \delta_{2k}) - \delta_{1j}(\delta_{2i} \delta_{3k} - \delta_{3i} \delta_{2k}) + \delta_{1k}(\delta_{2i} \delta_{3j} - \delta_{3i} \delta_{2j})
\end{aligned}
$$

Por lo tanto:

$$
\varepsilon_{ijk} = \begin{vmatrix} \delta_{1i} & \delta_{1j} & \delta_{1k} \\ \delta_{2i} & \delta_{2j} & \delta_{2k} \\ \delta_{3i} & \delta_{3j} & \delta_{3k} \end{vmatrix} = \begin{vmatrix} \delta_{1i} & \delta_{2i} & \delta_{3i} \\ \delta_{1j} & \delta_{2j} & \delta_{3j} \\ \delta_{1k} & \delta_{2k} & \delta_{3k} \end{vmatrix}
$$

De este modo:

$$
\varepsilon_{ijk} \varepsilon_{pqr} = \begin{vmatrix} \delta_{1i} & \delta_{2i} & \delta_{3i} \\ \delta_{1j} & \delta_{2j} & \delta_{3j} \\ \delta_{1k} & \delta_{2k} & \delta_{3k} \end{vmatrix} \begin{vmatrix} \delta_{1p} & \delta_{1q} & \delta_{1r} \\ \delta_{2p} & \delta_{2q} & \delta_{2r} \\ \delta_{3p} & \delta_{3q} & \delta_{3r} \end{vmatrix}
$$

Como $\delta_{1i}\delta_{1p} + \delta_{2i}\delta_{2p} + \delta_{3i}\delta_{3p} =
\delta_{mi}\delta_{mp} = \delta_{ip}$, el producto de los determinantes queda

$$
\varepsilon_{ijk} \varepsilon_{pqr} = \begin{vmatrix} \delta_{ip} & \delta_{iq} & \delta_{ir} \\ \delta_{jp} & \delta_{jq} & \delta_{jr} \\ \delta_{kp} & \delta_{kq} & \delta_{kr} \end{vmatrix}
$$

Contrayendo el tercer índice ($r = k$):

$$
\varepsilon_{ijk} \varepsilon_{pqk} = \delta_{ip} \delta_{jq} - \delta_{iq} \delta_{jp}
$$

**Problema.** Demostrar que $\vec{A} \cdot (\vec{B} \times \vec{C}) = (\vec{A}
\times \vec{B}) \cdot \vec{C} = \vec{B} \cdot (\vec{C} \times \vec{A})$.

**Solución.**

$$
\begin{aligned}
\vec{A} \cdot (\vec{B} \times \vec{C}) &= A_m \hat{e}_m \cdot \sum_{ijk} \varepsilon_{ijk} B_j C_k \hat{e}_i \\
&= A_m \sum_{ijk} \varepsilon_{ijk} B_j C_k (\hat{e}_m \cdot \hat{e}_i) \\
&= \sum_{ijk} \varepsilon_{ijk} A_i B_j C_k
\end{aligned}
$$

Entonces $\vec{A} \cdot (\vec{B} \times \vec{C}) = \sum_{ijk} \varepsilon_{ijk}
A_i B_j C_k$. Como $\varepsilon_{ijk} = \varepsilon_{jki} = \varepsilon_{kij}$:

$$
\sum_{ijk} \varepsilon_{ijk} A_i B_j C_k = \sum_{jki} \varepsilon_{jki} B_j C_k A_i = \sum_{kij} \varepsilon_{kij} C_k A_i B_j
$$

$$
\vec{A} \cdot (\vec{B} \times \vec{C}) = \vec{B} \cdot (\vec{C} \times \vec{A}) = \vec{C} \cdot (\vec{A} \times \vec{B})
$$

**Problema.** Demostrar que $\vec{A} \times (\vec{B} \times \vec{C}) =
\vec{B}(\vec{A} \cdot \vec{C}) - \vec{C}(\vec{A} \cdot \vec{B})$.

**Solución.**

$$
\begin{aligned}
\vec{A} \times (\vec{B} \times \vec{C}) &= A_n \hat{e}_n \times \sum_{ijk} \varepsilon_{ijk} B_j C_k \hat{e}_i \\
&= \sum_{ijk} \varepsilon_{ijk} B_j C_k A_n (\hat{e}_n \times \hat{e}_i) \\
&= \sum_{ijk} \varepsilon_{ijk} B_j C_k A_n \sum_{sni} \varepsilon_{sni} \hat{e}_s \\
&= \sum_{sni} \sum_{jki} \varepsilon_{sni} \varepsilon_{jki} B_j C_k A_n \hat{e}_s \\
&= (\delta_{sj} \delta_{nk} - \delta_{sk} \delta_{nj}) B_j C_k A_n \hat{e}_s \\
&= \delta_{sj} \delta_{nk} B_j C_k A_n \hat{e}_s - \delta_{sk} \delta_{nj} B_j C_k A_n \hat{e}_s \\
&= B_j \hat{e}_j (A_k C_k) - C_k \hat{e}_k (A_j B_j) \\
&= \vec{B}(\vec{A} \cdot \vec{C}) - \vec{C}(\vec{A} \cdot \vec{B})
\end{aligned}
$$

donde se usó $\varepsilon_{ijk} = \varepsilon_{jki}$ y la contracción
$\varepsilon_{sni}\varepsilon_{jki} = \delta_{sj}\delta_{nk} -
\delta_{sk}\delta_{nj}$.

## Derivada direccional

Partiendo de la diferencial total:

$$
df = \frac{\partial f}{\partial x} dx + \frac{\partial f}{\partial y} dy + \frac{\partial f}{\partial z} dz
$$

Por definición de gradiente de un campo escalar $f$:

$$
\nabla f = \frac{\partial f}{\partial x} \hat{i} + \frac{\partial f}{\partial y} \hat{j} + \frac{\partial f}{\partial z} \hat{k} = \left( \frac{\partial f}{\partial x}, \frac{\partial f}{\partial y}, \frac{\partial f}{\partial z} \right)
$$

Podemos notar que

$$
df = \left( \frac{\partial f}{\partial x}, \frac{\partial f}{\partial y}, \frac{\partial f}{\partial z} \right) \cdot (dx, dy, dz) = \nabla f \cdot d\vec{l}
$$

donde $d\vec{l} = d\vec{r} = (dx, dy, dz)$.

La derivada direccional es la razón de cambio de la función $f$ por unidad de
longitud al desplazarnos en una dirección dada:

$$
\frac{df}{dl} = \lim_{\Delta l \rightarrow 0} \frac{\Delta f}{\Delta l} = \frac{\nabla f \cdot d\vec{l}}{dl} = \nabla f \cdot \hat{l}
$$

**Ejemplo.** La temperatura de cierta región está dada por la función

$$
f(x,y,z) = K\left( x^2 + \frac{y^2}{2} + z^2 \right) \; {}^\circ\mathrm{C}, \qquad K = \mathrm{cte}
$$

Encontrar la razón de cambio de la temperatura en el punto $(1,1,1)$ a lo largo
de la dirección $(3/5, 0, 4/5)$.

**Solución.** Calculamos $\nabla f = K(2x, y, 2z)$:

$$
\nabla f_{(1,1,1)} = K(2,1,2)
$$

Por lo tanto:

$$
\frac{df}{dl} = \nabla f \cdot \frac{d\vec{l}}{dl} = K(2,1,2) \cdot \left( \frac{3}{5}, 0, \frac{4}{5} \right) = K\left( \frac{6}{5} + \frac{8}{5} \right) = \frac{14}{5} K \, \frac{^\circ\mathrm{C}}{\mathrm{m}}
$$

Partiendo de

$$
\frac{df}{dl} = \nabla f \cdot \frac{d\vec{l}}{dl} = |\nabla f| \cos\theta
$$

para $\theta = 0$, $df/dl$ toma su máximo valor:

$$
\left( \frac{df}{dl} \right)_{\max} = |\nabla f|
$$

Por lo tanto el gradiente de un campo escalar $f$, en cada punto del espacio, es
un vector cuya magnitud es el valor de la máxima derivada direccional y cuya
dirección es aquella en que se obtiene la máxima derivada direccional.

## Campo irrotacional

Para que un campo $\vec{F}$ sea irrotacional en una región simplemente conexa
debe cumplir:

- $\nabla \times \vec{F} = \vec{0}$.
- Si $\nabla \times \vec{F} = \vec{0}$, entonces $\vec{F}$ proviene del
  gradiente de un campo escalar:

  $$
  \vec{F} = \nabla \varphi
  $$

- $\displaystyle \oint_C \vec{F} \cdot d\vec{l} = 0$.

## Campo solenoidal

El campo solenoidal $\vec{F}$ debe cumplir:

- $\nabla \cdot \vec{F} = 0$.
- Si $\nabla \cdot \vec{F} = 0$, entonces $\vec{F}$ proviene del rotacional de
  un campo vectorial:

  $$
  \vec{F} = \nabla \times \vec{A}
  $$

- $\displaystyle \oiint_C \vec{F} \cdot d\vec{s} = 0$.

## Teorema de Helmholtz

Si la divergencia $\nabla \cdot \vec{F}$ y el rotacional $\nabla \times \vec{F}$
de una función vectorial $\vec{F}(\vec{r})$ están especificados, si ambos
tienden a cero más rápido que $1/r^2$ a medida que $r \rightarrow \infty$, y si
$\vec{F}(\vec{r})$ tiende a cero a medida que $r \rightarrow \infty$, entonces
$\vec{F}$ está dado por

$$
\vec{F} = -\nabla \varphi + \nabla \times \vec{A}
$$

donde

$$
\varphi(\vec{r}) = \frac{1}{4\pi} \int \frac{\nabla' \cdot \vec{F}(\vec{r}\,')}{r} \, dV'
$$

$$
\vec{A}(\vec{r}) = \frac{1}{4\pi} \int \frac{\nabla' \times \vec{F}(\vec{r}\,')}{r} \, dV'
$$

con $r = \|\vec{r} - \vec{r}\,'\|$ la distancia entre el punto de observación y
el punto fuente.

Este teorema también se puede expresar así: cualquier campo vectorial que tiende
más deprisa a cero que $1/r$ cuando $r \rightarrow \infty$ está determinado si
su divergencia y su rotacional están especificados en todos los puntos.
