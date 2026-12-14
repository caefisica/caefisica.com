---
title: "Fundamentos de relatividad"
description:
  "Los axiomas de Newton, las transformaciones de Galileo y los dos postulados
  de la relatividad especial."
lead:
  "Los axiomas de Newton, las transformaciones de Galileo y los dos postulados
  de la relatividad especial."
date: 2023-05-06T00:00:00
draft: false
weight: 10
contributors: ["richard-avalos"]
types: ["física"]
---

## Relatividad de Galileo

A finales del siglo XIX, la mecánica clásica era una teoría cuyas ecuaciones de
movimiento eran invariantes bajo las llamadas transformaciones de Galileo. Estas
incluyen rotaciones en el espacio tridimensional e impulsos (_boosts_). Primero
repasemos los axiomas de Newton:

1. Existe un sistema inercial de referencia en el que el movimiento de una
   partícula sobre la que no actúan fuerzas externas se describe mediante una
   velocidad constante, $\mathbf{v} = \text{cte}$.
2. En sistemas inerciales, el movimiento de una partícula bajo la influencia de
   una fuerza se describe mediante la ecuación de movimiento $m\mathbf{a} =
   \sum_i \mathbf{F}_i = \dot{\mathbf{p}}$, donde $\mathbf{p} = m\mathbf{v}$.
3. Para cada fuerza con la que una partícula (1) actúa sobre otra partícula (2)
   existe una fuerza de reacción igual y opuesta con la que la partícula (2)
   actúa sobre la partícula (1): $\mathbf{F}_{(1)\rightarrow(2)} =
   -\mathbf{F}_{(2)\rightarrow(1)}$.

Consideremos dos observadores $S$ y $S'$ en movimiento relativo, como en la
figura. Supongamos que ambos sistemas son inerciales, es decir, que satisfacen
el primer axioma de Newton.

{{< svg src="marcos.typ" alt="Dos sistemas de referencia: S en reposo y S′ que se mueve con velocidad V a lo largo del eje x; un disco en reposo en S está a la distancia x del origen de S y a la distancia x′ del origen de S′" caption="Dos sistemas de referencia, S y S′, en movimiento relativo y un objeto (el disco) en reposo con respecto a S." >}}

Nos colocamos de modo que $S$ esté en reposo y $S'$ se mueva hacia la derecha
con una rapidez constante $V$. A una distancia $x$ a la derecha del origen de
$S$ hay un objeto (el disco verde) en reposo con respecto a $S$. La posición del
objeto con respecto a $S'$ es $x'$, y la relación entre ambas es:

$$
x' = x - Vt
$$

donde $t$ es el tiempo.

La mecánica newtoniana supone que el tiempo transcurre igual para todos los
observadores. Entonces la transformación de coordenadas se generaliza a:

$$
\begin{aligned}
\mathbf{r}'(t') &= \mathbf{r}(t) - \mathbf{V}t \\
t' &= t
\end{aligned}
$$

Estas leyes de transformación son las transformaciones de Galileo, y la mecánica
clásica es invariante bajo ellas.

Como el tiempo es el mismo en ambos sistemas, podemos derivar la posición con
respecto al tiempo:

$$
\mathbf{v}' = \mathbf{v} - \mathbf{V}
$$

donde $\mathbf{v}$ y $\mathbf{v}'$ son las velocidades del objeto medidas en $S$
y $S'$. Derivando otra vez, con $\mathbf{V}$ constante:

$$
\mathbf{a}' = \mathbf{a}
$$

Como la fuerza es proporcional a la aceleración, las fuerzas son invariantes
bajo las transformaciones de Galileo.

## Postulados de la relatividad

Albert Einstein propuso la teoría de la relatividad especial a partir de dos
postulados:

1. Las leyes de la física son las mismas en todos los sistemas de referencia
   inerciales.
2. La luz se propaga a la misma velocidad $c$ en todos los sistemas de
   referencia inerciales, sin importar el estado de movimiento del emisor.

Las transformaciones de Lorentz, la dinámica relativista y los diagramas de
espacio-tiempo se presentan en el [capítulo de principio de equivalencia y
relatividad
especial]({{< relref "/apuntes/relatividad-general/2-relatividad-especial" >}})
del curso de relatividad general.

## Bibliografía

- Timo Fleig, _Special Relativity and Nuclear Physics_.
- Anthony Philip French, _Relatividad especial_. Curso de Física del MIT,
  Reverté.
- Farook Rahaman, _The Special Theory of Relativity: A Mathematical Approach_.
