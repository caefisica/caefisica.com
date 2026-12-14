---
title: "Carga eléctrica"
description:
  "La carga eléctrica y sus características experimentales, y la ley de Coulomb
  entre cargas puntuales en reposo."
lead:
  "La carga eléctrica y sus características experimentales, y la ley de Coulomb
  entre cargas puntuales en reposo."
date: 2026-12-14T00:00:00-05:00
draft: false
weight: 20
contributors: ["richard-avalos"]
types: ["física"]
---

## Concepto de carga eléctrica

La carga eléctrica es una propiedad que tienen las partículas (electrones,
protones, …) que constituyen la materia.

La carga eléctrica tiene unas características obtenidas experimentalmente, las
cuales son:

- **Manifestación dual.** La naturaleza presenta dos variedades de carga que
  tradicionalmente se han llamado positiva y negativa. Elementos de una misma
  clase se repelen entre sí y se atraen miembros de otra clase.

- **Conservación.** La carga total en un sistema cerrado no varía. Se entiende
  por sistema cerrado aquel en el cual la materia no atraviesa sus límites. La
  conservación también es local: la carga no desaparece en un punto para
  aparecer en otro, y esto se expresa con la ecuación de continuidad
  $\partial\rho/\partial t + \nabla \cdot \vec{J} = 0$.

- **Cuantización.** La carga se presenta en cantidades que son múltiplos de una
  magnitud. Esta magnitud es la carga del electrón. Las cargas libres observadas
  son múltiplos enteros de $e$. La razón de esto no la sabemos. Como la
  dualidad, la cuantización es un hecho que presenta la naturaleza.

- **Invariancia relativista.** Es el fenómeno por el cual la carga eléctrica es
  independiente del sistema de referencia desde el que se mide. En otras
  palabras: la carga eléctrica de una partícula móvil es independiente de su
  velocidad.

## Ley de Coulomb

La interacción entre cargas puntuales en el vacío y en reposo, respecto de un
sistema de referencia, se explica mediante la ley conocida como **ley de
Coulomb**, que fue obtenida experimentalmente.

$$
\vec{F}_{21} = K \frac{q_1 q_2}{\|\vec{r}_2 - \vec{r}_1\|^2} \frac{(\vec{r}_2 - \vec{r}_1)}{\|\vec{r}_2 - \vec{r}_1\|}
$$

$$
\vec{F}_{21} = K \frac{q_1 q_2}{\|\vec{r}_2 - \vec{r}_1\|^3} (\vec{r}_2 - \vec{r}_1)
$$

Los puntos más importantes del significado de esta ley son:

- La fuerza es newtoniana y cumple con la tercera ley de Newton, la ley de
  acción y reacción: $\vec{F}_{12} = -\vec{F}_{21}$.

- Dirección y sentido. La dirección es la recta que une las dos cargas.

- La ley de Coulomb solamente se cumple para partículas o cargas puntuales.

- Es un hecho experimental que la ley de Coulomb no se cumple si una de las
  cargas se mueve respecto a la otra.

- La constante $K$ tiene valor distinto según el sistema de unidades adoptado.
  En el sistema gaussiano $K = 1$ (sin dimensiones). En el Sistema
  Internacional:

  $$
  K = \frac{1}{4\pi\varepsilon_0} = 8{,}99 \times 10^9 \, \frac{\mathrm{N \cdot m^2}}{\mathrm{C^2}}
  $$

  donde $\varepsilon_0 = 8{,}85 \times 10^{-12}\ \mathrm{C^2/(N \cdot m^2)}$ es
  la permitividad eléctrica del vacío.

- La carga eléctrica es una magnitud física medible. Es medible porque se puede
  definir el principio de igualdad y suma.

- La validez del exponente 2 de la distancia ha sido comprobada
  experimentalmente. Los experimentos más precisos establecen que el 2 es exacto
  con una incertidumbre menor que $1$ parte en $10^{15}$.

- El dominio de distancias en el cual se cumple la ley de Coulomb es muy amplio
  y ha sido comprobado experimentalmente en muchos experimentos. Es válida en el
  margen comprendido entre $10^{-15}\ \mathrm{m}$ (tamaño nuclear) hasta varios
  kilómetros.

- Principio de superposición. Si se tienen varias cargas en reposo, se comprueba
  experimentalmente que la fuerza sobre la carga $Q$ debida a dichas cargas
  $q_i$ viene dada por, con $r_i$ la distancia de $q_i$ a $Q$ y $\hat{r}_i$ el
  vector unitario que apunta de $q_i$ hacia $Q$:

  $$
  \boxed{\vec{F} = \frac{1}{4\pi\varepsilon_0} Q \sum_{i=1}^n \frac{q_i}{r_i^2} \hat{r}_i}
  $$
