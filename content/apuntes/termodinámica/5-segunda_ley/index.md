---
title: "Segunda ley"
description:
  "La entropía como función de estado, la integral de Clausius, la ecuación
  fundamental de la termodinámica y la segunda ley para un sistema abierto."
lead:
  "La entropía como función de estado, la integral de Clausius, la ecuación
  fundamental de la termodinámica y la segunda ley para un sistema abierto."
date: 2022-02-01T02:00:00
draft: false
weight: 50
contributors: ["david-duran"]
types: ["matemática"]
---

## Entropía

Conocemos una nueva función de estado llamada entropía denotada por $S$ la cual
es la encargada de caracterizar el nivel de organización de las componentes del
sistema (orden o desorden).

$$
\begin{align}
  \underbrace{dS}_{\text{efecto}}\sim \underbrace{\delta Q}_{\text{causa}}
\end{align}
$$

$$
\begin{align}
  \delta Q=\lambda dS
\end{align}
$$

donde $\lambda=\lambda(a_1,a_2,\ldots,a_n,T)$ y $\lambda$ es conocido también
como _multiplicador de Lagrange_.

$$
\begin{align}
  \lambda=\lambda(a_1,a_2,\ldots,a_n,T)=\lambda(T)
\end{align}
$$

de modo que tenemos de forma diferencial:

$$
\begin{align}
  \delta Q=TdS
\end{align}
$$

O también:

$$
\begin{align}
  dS=\dfrac{\delta Q}{T}
\end{align}
$$

Si integramos:

$$
\begin{align}
  \int_{(1)}^{(1)} dS&=\oint \dfrac{\delta Q}{T} \\
  0&=\oint \dfrac{\delta Q}{T}
\end{align}
$$

Esta integral se conoce como _integral de Clausius_.

{{< svg src="ciclo-irrev.typ" alt="Diagrama p V con un ciclo cerrado: un camino irreversible, en trazo discontinuo, va del estado A al estado B, y un camino reversible regresa de B a A" caption="Ciclo con un tramo irreversible de A a B y un regreso reversible de B a A." >}}

## Ecuación fundamental de la termodinámica

Teniendo la primera ley de la termodinámica:

$$
\begin{align}
  \delta Q=dU+pdV
\end{align}
$$

y la segunda ley de la termodinámica:

$$
\begin{align}
  \delta Q=TdS
\end{align}
$$

Podemos unificar ambas en una sola ecuación:

$$
\begin{align}
  TdS=dU+pdV
\end{align}
$$

la cual llamaremos **ecuación fundamental de la termodinámica** (EFT).

## Expresión analítica para la entropía con gas ideal

Recordando la ecuación de Clapeyron-Mendeleiev:

$$
\begin{align}
  pV=nRT
\end{align}
$$

Si:

$$
\begin{align}
  dS=\dfrac{\delta Q}{T}=\dfrac{dU+pdV}{T}
  \tag{1}
\end{align}
$$

Si despejamos $p$ de la ecuación de Clapeyron-Mendeleiev:

$$
\begin{align}
  p=\dfrac{nRT}{V}
  \tag{2}
\end{align}
$$

Hallamos el diferencial de la energía interna definida como $U=U(T,V)$:

$$
\begin{align}
  dU &=\left(\frac{\partial U}{\partial T}\right)_V dT+\underbrace{\left(\frac{\partial U}{\partial V}\right)_T}_{\text{ley de Joule}} dV \\
  dU &=C_v dT
  \tag{3}
\end{align}
$$

Reemplazando $\eqref{3}$ en $\eqref{1}$:

$$
\begin{align}
  dS &=\dfrac{dU+pdV}{T} \\
  dS &=\dfrac{C_v dT+pdV}{T} \\
  dS &=C_v \dfrac{dT}{T}+\dfrac{p}{T}dV
\end{align}
$$

Reemplazando la ecuación $\eqref{2}$ e integrando nos queda:

$$
\begin{align}
  dS &=C_v \dfrac{dT}{T}+nR\dfrac{dV}{V} \\
  \int_{S_0}^S dS &=\int_{T_0}^T C_v \dfrac{dT}{T}+\int_{V_0}^V nR\dfrac{dV}{V} \\
  S-S_0 &=C_v \ln\left( \dfrac{T}{T_0} \right)+nR \ln\left( \dfrac{V}{V_0} \right)
\end{align}
$$

$$
\begin{align}
  \boxed{S=S_0+C_v \ln\left( \dfrac{T}{T_0} \right)+nR \ln\left( \dfrac{V}{V_0} \right)}
\end{align}
$$

## Segunda ley para un sistema abierto monocomponente

Recordando la primera ley:

$$
\begin{align}
  \delta Q=dU+pdV-\mu dN
\end{align}
$$

y la segunda ley:

$$
\begin{align}
  \delta Q=TdS
\end{align}
$$

Si igualamos ambas leyes, obtenemos la ecuación fundamental de la termodinámica
para un sistema abierto monocomponente:

$$
\begin{align}
  \boxed{TdS=dU+pdV-\mu dN}
\end{align}
$$
