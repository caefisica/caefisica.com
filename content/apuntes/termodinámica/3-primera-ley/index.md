---
title: "Primera ley"
description:
  "La primera ley en forma diferencial, las capacidades caloríficas a volumen y
  a presión constantes, y la primera ley para un sistema abierto."
lead:
  "La primera ley en forma diferencial, las capacidades caloríficas a volumen y
  a presión constantes, y la primera ley para un sistema abierto."
date: 2022-02-01T02:00:00
draft: false
weight: 40
aliases: ["/apuntes/termodinámica/4-primera_ley"]
contributors: ["richard-avalos"]
types: ["física"]
---

Conservación de la energía, con $W$ el trabajo realizado por el sistema:

$$
\begin{align}
    Q=U_2-U_1+W\\
    \delta Q=dU+\delta W
\end{align}
$$

Si $\delta W = p dV$, entonces:

$$
\begin{align}
    \delta Q=dU+pdV
\end{align}
$$

la cual es la forma diferencial de la Primera ley de la termodinámica.

$$
\begin{align}
\delta Q=\left( \frac{\partial U}{\partial T}\right)_V dT + \left[ \left(\frac{\partial U}{\partial V}\right)_T+p\right]dV
\end{align}
$$

donde por la **Ley de Joule** se cumple para el gas ideal que:

$$
\begin{align}
    \left(\frac{\partial U}{\partial V}\right)_T=0
\end{align}
$$

## Funciones termodinámicas

**Función de proceso:** depende del camino recorrido entre los estados inicial y
final (trabajo, calor, etc.).

$$
\begin{align}
    W_{1\rightarrow 2}=\int_{1\rightarrow 2} p\,dV
\end{align}
$$

**Función de estado:** depende solo de los estados inicial y final (energía
interna, entropía, entalpía, etc.).

$$
\begin{align}
    \int_{(1-2)}df =\int_1^2 df=f_2-f_1=f_{(2)}-f_{(1)}
\end{align}
$$

## Aplicación de la primera ley de la Termodinámica

Primera definición de las capacidades caloríficas:

$$
\begin{align}
    C=\dfrac{\delta Q}{dT}
\end{align}
$$

Si $V=\text{cte}$: $C_v=[C]_v$

Si $p=\text{cte}$: $C_p=[C]_p$

- Para $C=C_v$, donde el volumen es constante y $dV=0$:

  Si $U=U(T,V)$:

  $$
  \begin{align}
    \delta Q&=\left(\frac{\partial U}{\partial T}\right)_V dT+\left( \frac{\partial U}{\partial V}\right)_T dV+pdV \\
    \delta Q&=\left(\frac{\partial U}{\partial T}\right)_V dT+\left[\left( \frac{\partial U}{\partial V}\right)_T+p\right]dV
    \tag{1}
  \end{align}
  $$

  Si $C=C_v$, donde el volumen es constante. Sabemos que la capacidad calorífica
  está definida de forma general como:

  $$
  \begin{align}
    C=\dfrac{\delta Q}{dT}
    \tag{2}
  \end{align}
  $$

  Y para el volumen constante reemplazamos $\eqref{1}$ en $\eqref{2}$:

  $$
  \begin{align}
    C_v&= \left[\frac{\left(\frac{\partial U}{\partial T}\right)_V dT+\left[\left( \frac{\partial U}{\partial V}\right)_T+p\right]dV}{dT}\right]_V \\
    C_v&= \left(\frac{\partial U}{\partial T}\right)_V \frac{dT}{dT}+\left[ \left(\frac{\partial U}{\partial V}\right)_T+p\right] \underbrace{\frac{dV}{dT}}_{0} \\
    C_v&=\left(\frac{\partial U}{\partial T}\right)_V \dfrac{dT}{dT}=\left(\frac{\partial U}{\partial T}\right)_V
  \end{align}
  $$

- Calcular $U$ si se tiene $C_v$ donde $dV=0$:

  Si obtenemos la derivada total de la energía interna donde $U=U(T,V)$,
  obtenemos:

  $$
  \begin{align}
    dU=\left( \frac{\partial U}{\partial T} \right)_V dT+\left( \frac{\partial U}{\partial V} \right)_T dV
  \end{align}
  $$

  Como el volumen es constante, entonces $dV=0$, quedándonos así:

  $$
  \begin{align}
      dU=\left( \frac{\partial U}{\partial T} \right)_V dT
  \end{align}
  $$

  Pero sabemos que la capacidad calorífica a volumen constante está definida
  como:

  $$
  \begin{align}
      C_v=\left( \frac{\partial U}{\partial T} \right)_V
  \end{align}
  $$

  Reemplazamos e integramos:

  $$
  \begin{align*}
      dU&=C_v dT \\
      \int_{U_0}^{U} dU&=\int_{T_0}^T C_v dT \\
      U-U_0&=\int_{T_0}^T C_v dT \\
      U&=U_0+\int_{T_0}^T C_v dT
  \end{align*}
  $$

- Calcular $C=C_p$ donde la presión es constante y $dp=0$:

  Con $U=U(T,V)$, la ecuación $\eqref{1}$ da $\delta Q$ y $C_p$ está definido
  como $C_p=[\delta Q/dT]_p$. Reemplazamos $\eqref{1}$ en esta definición:

  $$
  \begin{align}
    C_p&=\left[ \dfrac{ \displaystyle \left(\frac{\partial U}{\partial T}\right)_V dT+\left[\left( \frac{\partial U}{\partial V}\right)_T+p\right]dV}{dT}\right]_p \\
    C_p&=\left[ \left(\frac{\partial U}{\partial T}\right)_V+\left[\left(\frac{\partial U}{\partial V}\right)_T+p\right]\dfrac{dV}{dT}\right]_p
  \end{align}
  $$

  Si $\displaystyle C_v=\left( \frac{\partial U}{\partial T}\right)_V$:

  $$
  \begin{align}
      C_p&=C_v+\left[ \left[\left(\frac{\partial U}{\partial V}\right)_T+p\right]\dfrac{dV}{dT}\right]_p
      \tag{3}
  \end{align}
  $$

  Si consideramos al volumen como una función que depende de $T$ y $p$:

  $$
  \begin{align}
      V=V(T,p)
  \end{align}
  $$

  hallamos su diferencial total:

  $$
  \begin{align}
    dV=\left(\frac{\partial V}{\partial T}\right)_p dT+\left(\frac{\partial V}{\partial p}\right)_T dp
  \end{align}
  $$

  en el caso cuando la presión es constante queda:

  $$
  \begin{align}
      dV=\left( \frac{\partial V}{\partial T}\right)_p dT
      \tag{4}
  \end{align}
  $$

  Reemplazamos $\eqref{4}$ en $\eqref{3}$:

  $$
  \begin{align}
      C_p=C_v+\left[\left(\frac{\partial U}{\partial V}\right)_T+p\right]\left(\frac{\partial V}{\partial T}\right)_p
  \end{align}
  $$

  Para el gas ideal, la ley de Joule da $(\partial U/\partial V)_T=0$ y
  $V=nRT/p$ da $(\partial V/\partial T)_p=nR/p$. Resulta la relación de Mayer:

  $$
  \begin{align}
      C_p-C_v=nR
  \end{align}
  $$

## Primera ley para un sistema abierto

Para un sistema abierto monocomponente la primera ley se expresa como:

$$
\begin{align}
  \delta Q=dU+pdV-d \varepsilon
\end{align}
$$

donde $d \varepsilon= \mu dN$ es la energía que aporta el intercambio de
partículas. A $\mu$ se le conoce como el potencial químico.

De forma general tenemos:

$$
\begin{align}
  \delta Q = dU+pdV-\sum_{i=1}^n \mu_i dN_i
\end{align}
$$
