---
title: "Energía interna"
description:
  "La energía interna como función de estado, en sistemas cerrados y abiertos, y
  el trabajo elemental en coordenadas generalizadas."
lead:
  "La energía interna como función de estado, en sistemas cerrados y abiertos, y
  el trabajo elemental en coordenadas generalizadas."
date: 2022-02-01T02:00:00
draft: false
weight: 30
aliases: ["/apuntes/termodinámica/3-energía_interna"]
contributors: ["richard-avalos"]
types: ["física"]
---

Vamos a definir la función de estado llamada energía interna la cual va a
depender de la temperatura y el volumen (para un sistema cerrado):

$$
\begin{align}
  U=U(T,V)
\end{align}
$$

Para un sistema abierto la energía interna dependerá también de $N$ la cual es
el número de partículas del sistema:

$$
\begin{align}
  U=U(T,V,N)
\end{align}
$$

Calculamos la evolución energética del sistema hallando la diferencial de $U$ (a
$N$ constante):

$$
\begin{align}
  dU &=\left( \frac{\partial U}{\partial T} \right)_V dT + \left( \frac{\partial U}{\partial V} \right)_T dV \\
  dU &=\alpha(T)dT+\beta(V)dV
\end{align}
$$

**Observación:** si $\alpha$ depende solo de $T$ y $\beta$ solo de $V$ (el gas
ideal cumple esto con $\beta=0$), la integral se separa:

$$
\begin{align}
  \boxed{\int dU=\int_{T_0}^T \alpha(T)dT+\int_{V_0}^V \beta(V)dV}
\end{align}
$$

## Trabajo elemental

Tenemos que el trabajo elemental $\delta W$, realizado por el sistema, puede ser
expresado como:

$$
\begin{align}
  \delta W&=\sum_{i=1}^{\ell} A_i d a_i \\
  \delta W&=A_1 da_1+\cdots + A_{\ell} da_{\ell}
\end{align}
$$

donde:

- $a_i$ es la i-ésima coordenada generalizada.
- $A_i$ es la i-ésima fuerza generalizada.
- $\ell$ son los grados de libertad.

En una expansión o compresión cuasiestática, el trabajo que realiza el sistema
es:

$$
\begin{align}
    \delta W=\mathbf{F} \cdot d \mathbf{r}=pdV
\end{align}
$$

Expresado en su forma integral:

$$
\begin{align}
    W=\int \delta W=\int_{V_0}^{V}p dV
\end{align}
$$

Como muestra la figura, $W$ es el área bajo la curva $p(V)$.

{{< svg src="trabajo.typ" alt="Curva p de V en el plano p V entre los volúmenes V_0 y V, con el área bajo la curva sombreada" caption="El trabajo es el área bajo la curva p(V) entre V₀ y V." >}}
