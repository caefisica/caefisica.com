---
title: "Introducción"
description:
  "La física clásica, sus formulaciones y el primer fallo de sus conceptos: el
  intercambio discreto de energía entre radiación y materia."
lead:
  "La física clásica, sus formulaciones y el primer fallo de sus conceptos: el
  intercambio discreto de energía entre radiación y materia."
date: 2023-05-06T00:00:00
draft: false
weight: 10
contributors: ["david-duran"]
types: ["física"]
---

La física estudia los componentes de la materia y sus interacciones. Estas
explican las propiedades globales de la materia y los fenómenos que observamos
en la naturaleza. La física busca dar forma matemática e interpretación a las
leyes que rigen estos fenómenos, y aplicarlas a la solución de problemas y a
proyectos de investigación.

El curso de Física Moderna II trata estos temas:

1. Estructura atómica
2. Física estadística
3. Estructura molecular
4. Estado sólido
5. Estructura nuclear
6. Aplicaciones nucleares
7. Partículas elementales
8. Cosmología

## Física clásica

### Mecánica newtoniana

La materia se considera un conjunto de partículas puntuales que se desplazan
bajo la acción de sus fuerzas de interacción mutua, según las leyes de Newton:

$$
F = \dot{p} = \frac{d}{dt}(mv) = \frac{dm}{dt}v + m\frac{dv}{dt}
$$

Cada partícula tiene una masa definida, y el movimiento de cada partícula libre
está caracterizado por su energía $E$ y su impulso $\mathbf{p}$.

### Mecánica analítica

La materia se considera igual que en la mecánica newtoniana, pero la teoría es
más elaborada. Evita los problemas de las ligaduras, el uso de magnitudes
vectoriales y la dificultad de pasar a la mecánica cuántica, que tiene la
mecánica newtoniana.

Sus tres formulaciones más importantes son:

1. La _lagrangiana_, cuyas ecuaciones básicas son las ecuaciones de Lagrange.
2. La _variacional_, cuya ecuación básica es el principio de Hamilton.
3. La _hamiltoniana_, cuyas ecuaciones básicas son las ecuaciones de Hamilton.

### Teoría electromagnética

Trata los fenómenos eléctricos y magnéticos, que se describen mejor con los
campos eléctrico y magnético, $\mathbf{E}(x)$ y $\mathbf{B}(x)$. Estos campos se
relacionan con sus fuentes, la densidad de carga y la densidad de corriente,
mediante las ecuaciones de Maxwell.

En el espacio libre, los dos campos satisfacen la ecuación de ondas, que en
forma operacional es:

$$
\left[\frac{1}{c^2}\frac{\partial^2}{\partial t^2} - \nabla^2\right]
\begin{Bmatrix} \mathbf{E}(x) \\ \mathbf{B}(x) \end{Bmatrix} = 0
$$

Estos campos se propagan en el espacio como ondas con una velocidad constante
$c$. Conocemos muchas formas de estas ondas electromagnéticas: desde las ondas
de muy baja frecuencia del radar y la radioastronomía, pasando por la luz, hasta
las radiaciones de muy alta frecuencia de los rayos $X$ y los rayos $\gamma$.

La óptica geométrica explica varias propiedades de la radiación sin el concepto
de onda. En cambio, la interferencia y la difracción necesitan la descripción
ondulatoria. La onda plana se expresa como:

$$
\psi = \exp\left[-i(\omega t - \mathbf{k}\cdot\mathbf{x})\right]
$$

donde $\omega$ es la pulsación y $\mathbf{k}$ es el vector de onda. Las dos
características básicas de la onda son $\omega = 2\pi\nu$ y $k = 2\pi/\lambda$.
La primera expresa la periodicidad temporal, y la segunda, la espacial. Como la
velocidad de grupo es $c$, ambas se relacionan por:

$$
\omega = kc
$$

La mecánica y el electromagnetismo se acoplan mediante la _ley de Lorentz_, que
expresa la dinámica de una carga $e$ con velocidad $\mathbf{v}$ en presencia de
los campos $\mathbf{E}$ y $\mathbf{B}$:

$$
\mathbf{F}(x) = e\left[\mathbf{E}(x) + \mathbf{v}\times\mathbf{B}\right]
$$

Este cuadro del universo, con la materia formada por partículas puntuales
(protones y electrones) y la _radiación_ formada por ondas, podría haber dado el
marco de una descripción fundamental de todos los fenómenos físicos. Sin
embargo, los conceptos clásicos resultaron insuficientes para describir el
movimiento de los electrones y su interacción.

## Insuficiencia de los conceptos clásicos

### Aspecto corpuscular de la radiación

La primera indicación del fallo de los conceptos clásicos aparece en un fenómeno
relativamente complicado: la radiación del _cuerpo negro_, un problema
termodinámico de intercambio de energía entre la radiación y la materia.

{{< svg src="cuerpo-negro.typ" alt="Cavidad esférica con un pequeño orificio; un rayo entra por el orificio y se refleja muchas veces en la pared interior" caption="Un cuerpo negro: la radiación que entra por el orificio se refleja en la pared interior y casi nunca vuelve a salir." >}}

En la física clásica se creía que este intercambio de energía era continuo: un
foco luminoso podía ceder a la materia cualquier cantidad de energía, según su
intensidad. En 1900, Planck mostró que la ecuación termodinámica que explicaba
los experimentos incluía la hipótesis de que el intercambio era discreto. Planck
postuló que la radiación de pulsación $\omega$ solo intercambia energía con la
materia en cuantos de valor:

$$
\hbar\omega = h\nu
$$

donde $\hbar = h/2\pi$.

Esta hipótesis significa que la radiación, en su interacción con la materia, se
comporta como un haz de partículas (fotones) que la materia emite o absorbe. La
energía de cada fotón es:

$$
E = h\nu
$$

donde $h = 6{,}62608 \times 10^{-34}\ \text{J}\cdot\text{s}$ es la _constante de
Planck_.

Los fotones se desplazan a la velocidad de la luz, así que según la relatividad
especial su masa en reposo debe ser nula. Con $E = mc^2$ y $E = h\nu$, la masa
en movimiento es:

$$
m = \frac{h\nu}{c^2}
$$

y su momento lineal:

$$
p = mc = \frac{h\nu}{c}
$$

También:

$$
E^2 = E_0^2 + (pc)^2 = (m_0c^2)^2 + (pc)^2 = (pc)^2
$$

Concluimos que $E = pc$, donde $p = h\nu/c = \hbar\omega/c = \hbar k$. Podemos
condensar estas conclusiones así:

$$
\begin{aligned}
E &= \hbar\omega \\
\mathbf{p} &= \hbar\mathbf{k}
\end{aligned}
$$

Estas ecuaciones relacionan los parámetros corpusculares del fotón ($E$,
$\mathbf{p}$) con los parámetros de la onda correspondiente ($\omega$,
$\mathbf{k}$). La [radiación de cuerpo negro](../2-cuerpo-negro/) y el efecto
fotoeléctrico son los primeros ejemplos de este comportamiento.
