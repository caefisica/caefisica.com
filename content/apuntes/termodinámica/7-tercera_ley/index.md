---
title: "Tercera ley"
description:
  "La medición de la entropía mediante la capacidad calorífica, los enunciados
  de Nernst, Planck y Simon, y las consecuencias de la tercera ley."
lead:
  "La medición de la entropía mediante la capacidad calorífica, los enunciados
  de Nernst, Planck y Simon, y las consecuencias de la tercera ley."
date: 2022-02-01T02:00:00
draft: false
weight: 70
contributors: ["david-duran"]
types: ["matemática"]
---

En esta parte nos hacemos la siguiente pregunta:

**¿Qué valor toma la entropía de un sistema y cómo se puede medir?**

Una forma de medir la entropía de un sistema es midiendo su capacidad
calorífica.

## Capacidad calorífica a presión constante

Si la medición de $C_p$:

$$
\begin{align}
  C_p=\left(\frac{\partial Q}{\partial T}\right)_p=T\left(\frac{\partial S}{\partial T}\right)_p
\end{align}
$$

De modo que:

$$
\begin{align}
  \left(\frac{\partial S}{\partial T}\right)_p &=\dfrac{C_p}{T} \\
  \partial S &=\dfrac{C_p}{T}\partial T
\end{align}
$$

Integrando obtenemos:

$$
\begin{align}
  \int_{T_0}^T dS &=\int_{T_0}^T \dfrac{C_p}{T}dT \\
  S(T) &=S(T_0)+\int_{T_0}^T \dfrac{C_p}{T}dT
  \tag{1}
\end{align}
$$

De modo que obtenemos una forma de medir la entropía en función de la
temperatura. La ecuación $\eqref{1}$ en mecánica estadística puede expresarse de
la siguiente forma:

$$
\begin{align}
  S-S_0=k_B \ln \Omega
\end{align}
$$

## Postulación de Nernst

Si consideramos la entalpía y la energía de Gibbs:

El cambio de la entalpía $\Delta H$ y el cambio en la función de Gibbs $\Delta
G$ se relacionan como:

$$
\begin{align}
  G=H-TS \quad \rightarrow \quad \Delta G=\Delta H-T\Delta S
\end{align}
$$

Si $T\to 0$, entonces $\Delta G\to \Delta H$.

Nernst postuló que $\Delta S\to 0$ cuando $T\to 0$, esto se puede escribir como:

- **Nernst, enunciado de la tercera ley:** cerca del cero absoluto, todas las
  reacciones en un sistema con equilibrio interno hacen que la entropía no
  varíe.

En 1911 Planck agregó:

- **Planck, enunciado de la tercera ley:** la entropía de todos los sistemas en
  equilibrio interno es la misma en el cero absoluto y puede tomar el valor
  de 0.

  $$
  \begin{align}
    \lim_{T\to 0}S(T)=0
  \end{align}
  $$

En 1937 Simon agregó:

- **Simon, enunciado de la tercera ley:** la contribución a la entropía de un
  sistema por cada aspecto del sistema que está en equilibrio termodinámico
  interno tiende a cero cuando $T\to 0$.

## Consecuencias de la tercera ley

- **La capacidad calorífica tiende a cero cuando $T\to 0$:**

  $$
  \begin{align}
    C=T\left(\frac{\partial S}{\partial T}\right)=\left(\frac{\partial S}{\partial \ln T}\right)\to 0
  \end{align}
  $$

  como $T\to 0$ entonces $\ln T\to -\infty$ y $S\to 0$.

- **La expansión térmica se detiene.** Como $S\to 0$ y $T\to 0$, tenemos por
  ejemplo que:

  $$
  \begin{align}
    \left(\frac{\partial S}{\partial p}\right)_T\to 0
  \end{align}
  $$

  Utilizando la relación de Maxwell:

  $$
  \begin{align}
    \dfrac{1}{V}\left(\frac{\partial V}{\partial T}\right)_p\to 0
  \end{align}
  $$

- **Imposibilidad de alcanzar el cero absoluto:**

  Es imposible enfriar a $T=0$ en un número finito de pasos. Si la tercera ley
  no se cumpliera sería posible enfriar todo y llegar al cero absoluto. Sin
  embargo, debido a la tercera ley se deduce que es imposible llegar al cero
  absoluto debido a que se requiere un número infinito de pasos.

- **La ley de Curie se desmorona.** La ley establece que la susceptibilidad
  $\chi$ es proporcional a $1/T$:

  $$
  \begin{align}
    \chi\propto \dfrac{1}{T}
  \end{align}
  $$

  por lo tanto $\chi\to\infty$ cuando $T\to 0$. Sin embargo la tercera ley
  implica que:

  $$
  \begin{align}
    \left(\frac{\partial S}{\partial B}\right)_T\to 0
  \end{align}
  $$

  Por lo tanto:

  $$
  \begin{align}
    \left(\frac{\partial S}{\partial B}\right)_T=\left(\frac{\partial m}{\partial T}\right)_B=\dfrac{VB}{\mu_0}\left(\frac{\partial \chi}{\partial T}\right)_B
  \end{align}
  $$

  debe tender a cero: $\left(\dfrac{\partial \chi}{\partial T}\right)_B\to 0$.
  Lo cual está en desacuerdo con la ley de Curie.
