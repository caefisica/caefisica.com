---
title: "Equilibrio de fases"
description:
  "Las condiciones de equilibrio térmico, mecánico y químico entre las fases
  líquida y de vapor de un sistema termodinámico monocomponente."
lead:
  "Las condiciones de equilibrio térmico, mecánico y químico entre las fases
  líquida y de vapor de un sistema termodinámico monocomponente."
date: 2022-02-01T02:00:00
draft: false
weight: 80
aliases: ["/apuntes/termodinámica/8-equilibrio_de_fases"]
contributors: ["david-duran"]
types: ["física"]
---

## Condiciones de equilibrio de dos fases de un sistema monocomponente

Planteamiento:

{{< svg src="fases.typ" alt="Cilindro cerrado que contiene una fase líquida en la parte inferior y una fase de vapor arriba, separadas por una interfase" caption="Líquido y vapor de una misma sustancia, separados por la interfase." >}}

Se tiene un sistema aislado formado por dos subsistemas, uno en fase líquida y
el otro en forma de vapor, que intercambian energía, volumen y partículas. ¿Qué
ocurre en la interfase?

Hallamos la entropía del sistema:

$$
\begin{align}
  S=S_{\ell}+S_v
\end{align}
$$

En el equilibrio, $S$ es máxima. Para variaciones compatibles con las
restricciones del sistema aislado, su diferencial se anula:

$$
\begin{align}
  dS=d(S_{\ell}+S_v)=dS_{\ell}+dS_v=0
\end{align}
$$

Se observa que los dos subsistemas tienen que cumplir la ecuación fundamental de
la termodinámica para un sistema abierto monocomponente:

$$
\begin{align}
  TdS &=dU+pdV-\mu dN \\
  dS &=\dfrac{dU+pdV-\mu dN}{T}
\end{align}
$$

- Para la fase líquida:

  $$
  \begin{align}
    dS_{\ell}=\dfrac{dU_{\ell}+p_{\ell}dV_{\ell}-\mu_{\ell}dN_{\ell}}{T_{\ell}}
  \end{align}
  $$

- Para la fase de vapor:

  $$
  \begin{align}
    dS_v=\dfrac{dU_v+p_vdV_v-\mu_vdN_v}{T_v}
  \end{align}
  $$

Reemplazamos en $dS_{\ell}+dS_v=0$:

$$
\begin{align}
  \dfrac{dU_{\ell}+p_{\ell}dV_{\ell}-\mu_{\ell}dN_{\ell}}{T_{\ell}}+\dfrac{dU_v+p_vdV_v-\mu_vdN_v}{T_v}=0
\end{align}
$$

## Condiciones del sistema

- **Energía interna del sistema.** Si notamos que la energía interna del sistema
  cumple la siguiente relación:

  $$
  \begin{align}
    U=U_{\ell}+U_v=\mathrm{cte}
  \end{align}
  $$

  Si diferenciamos esta relación, obtenemos:

  $$
  \begin{align}
    dU_{\ell}+dU_v &=0 \\
    dU_v &=-dU_{\ell}
  \end{align}
  $$

- **Volumen del sistema.** El volumen del sistema cumple la siguiente relación:

  $$
  \begin{align}
    V=V_{\ell}+V_v=\mathrm{cte}
  \end{align}
  $$

  Si diferenciamos esta relación, obtenemos:

  $$
  \begin{align}
    dV_{\ell}+dV_v &=0 \\
    dV_v &=-dV_{\ell}
  \end{align}
  $$

- **Número de partículas del sistema.** El número total de partículas del
  sistema cumple la siguiente relación:

  $$
  \begin{align}
    N=N_{\ell}+N_v=\mathrm{cte}
  \end{align}
  $$

  Si diferenciamos esta relación, obtenemos:

  $$
  \begin{align}
    dN_{\ell}+dN_v &=0 \\
    dN_v &=-dN_{\ell}
  \end{align}
  $$

Reemplazando obtenemos:

$$
\begin{align}
  \left( \dfrac{dU_{\ell}}{T_{\ell}}-\dfrac{dU_{\ell}}{T_v} \right)+\left( \dfrac{p_{\ell}dV_{\ell}}{T_{\ell}}-\dfrac{p_vdV_{\ell}}{T_v} \right)-\left( \dfrac{\mu_{\ell}dN_{\ell}}{T_{\ell}}-\dfrac{\mu_vdN_{\ell}}{T_v} \right) &=0 \\
  \left[ \dfrac{1}{T_{\ell}}-\dfrac{1}{T_v} \right]dU_{\ell}+\left[ \dfrac{p_{\ell}}{T_{\ell}}-\dfrac{p_v}{T_v} \right]dV_{\ell}-\left[ \dfrac{\mu_{\ell}}{T_{\ell}}-\dfrac{\mu_v}{T_v} \right]dN_{\ell} &=0
\end{align}
$$

Las variaciones $dU_{\ell}$, $dV_{\ell}$ y $dN_{\ell}$ son independientes entre
sí y la ecuación debe cumplirse para cualquiera de ellas. De modo que los
términos entre corchetes se igualan a cero.

## Condiciones de equilibrio

- **Condición de equilibrio térmico**

  $$
  \begin{align}
    \left[ \dfrac{1}{T_{\ell}}-\dfrac{1}{T_v} \right] &=0 \\
    T_{\ell} &=T_v
  \end{align}
  $$

- **Condición de equilibrio mecánico**, con $T_{\ell}=T_v$:

  $$
  \begin{align}
    \left[ \dfrac{p_{\ell}}{T_{\ell}}-\dfrac{p_v}{T_v} \right] &=0 \\
    p_{\ell} &=p_v
  \end{align}
  $$

- **Condición de equilibrio químico**, con $T_{\ell}=T_v$:

  $$
  \begin{align}
    \left[ \dfrac{\mu_{\ell}}{T_{\ell}}-\dfrac{\mu_v}{T_v} \right] &=0 \\
    \mu_{\ell} &=\mu_v
  \end{align}
  $$
