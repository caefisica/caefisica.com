---
title: "Potenciales termodinámicos"
description:
  "La energía interna, la energía libre de Helmholtz, la entalpía y la energía
  libre de Gibbs para sistemas cerrados y abiertos, y las relaciones de Maxwell."
lead:
  "La energía interna, la energía libre de Helmholtz, la entalpía y la energía
  libre de Gibbs para sistemas cerrados y abiertos, y las relaciones de Maxwell."
date: 2022-02-01T02:00:00
draft: false
weight: 60
aliases: ["/apuntes/termodinámica/6-potenciales_termodinámicos"]
contributors: ["david-duran"]
types: ["física"]
---

## Potenciales para un sistema cerrado

### Energía interna

De la ecuación fundamental de la termodinámica $TdS=dU+pdV$, despejamos $U$:

$$
\begin{align}
  dU=TdS-pdV
  \tag{1}
\end{align}
$$

Si $U=U(S,V)$, hallamos su diferencial total:

$$
\begin{align}
  dU=\left(\frac{\partial U}{\partial S}\right)_V dS+\left(\frac{\partial U}{\partial V}\right)_S dV
  \tag{2}
\end{align}
$$

Igualamos la ecuación $\eqref{1}$ y la ecuación $\eqref{2}$:

$$
\begin{align}
  TdS-pdV=\left(\frac{\partial U}{\partial S}\right)_V dS+\left(\frac{\partial U}{\partial V}\right)_S dV
\end{align}
$$

Si comparamos términos notamos que:

$$
\begin{align}
  \begin{cases} T=\left(\dfrac{\partial U}{\partial S}\right)_V \\ p=-\left(\dfrac{\partial U}{\partial V}\right)_S \end{cases}
\end{align}
$$

### Energía libre de Helmholtz

Si tenemos una función $F$ denominada energía libre de Helmholtz la cual depende
de la temperatura y el volumen:

$$
\begin{align}
  F=F(T,V)
\end{align}
$$

Hallamos la diferencial total:

$$
\begin{align}
  dF=\left(\frac{\partial F}{\partial T}\right)_V dT+\left(\frac{\partial F}{\partial V}\right)_T dV
  \tag{3}
\end{align}
$$

Recordamos la EFT:

$$
\begin{align}
  TdS=dU+pdV
  \tag{4}
\end{align}
$$

Como $TdS=d[TS]-SdT$, reemplazando en $\eqref{4}$:

$$
\begin{align}
  d[TS]-SdT &=dU+pdV \\
  d[U-TS] &=-SdT-pdV
\end{align}
$$

donde $U-TS=F$, de modo que:

$$
\begin{align}
  dF=-SdT-pdV
  \tag{5}
\end{align}
$$

Igualamos las ecuaciones $\eqref{3}$ y $\eqref{5}$:

$$
\begin{align}
  \left(\frac{\partial F}{\partial T}\right)_V dT+\left(\frac{\partial F}{\partial V}\right)_T dV=-SdT-pdV
\end{align}
$$

Comparando términos obtenemos que:

$$
\begin{align}
  \begin{cases} S=-\left(\dfrac{\partial F}{\partial T}\right)_V \\ p=-\left(\dfrac{\partial F}{\partial V}\right)_T \end{cases}
\end{align}
$$

### Entalpía

Definimos una función energética $H$ denominada entalpía que depende de las
variables $S$ y $p$:

$$
\begin{align}
  H=H(S,p)
\end{align}
$$

Hallamos la evolución energética del sistema:

$$
\begin{align}
  dH=\left(\frac{\partial H}{\partial S}\right)_p dS+\left(\frac{\partial H}{\partial p}\right)_S dp
  \tag{6}
\end{align}
$$

Recordamos la EFT:

$$
\begin{align}
  TdS=dU+pdV
  \tag{7}
\end{align}
$$

Se puede comprobar que:

$$
\begin{align}
  pdV=d[pV]-Vdp
  \tag{8}
\end{align}
$$

Si reemplazamos $\eqref{8}$ en $\eqref{7}$:

$$
\begin{align}
  TdS &=dU+d[pV]-Vdp \\
  TdS+Vdp &=d[U+pV] \\
  d[U+pV] &=TdS+Vdp
\end{align}
$$

donde $H=U+pV$, de modo que:

$$
\begin{align}
  dH=TdS+Vdp
  \tag{9}
\end{align}
$$

Comparamos las ecuaciones $\eqref{9}$ y $\eqref{6}$:

$$
\begin{align}
  \left(\frac{\partial H}{\partial S}\right)_p dS+\left(\frac{\partial H}{\partial p}\right)_S dp=TdS+Vdp
\end{align}
$$

De modo que:

$$
\begin{align}
  \begin{cases} T=\left(\dfrac{\partial H}{\partial S}\right)_p \\ V=\left(\dfrac{\partial H}{\partial p}\right)_S \end{cases}
\end{align}
$$

### Energía libre de Gibbs

Definimos una función energética $G$ denominada energía libre de Gibbs la cual
depende de las variables $p$ y $T$:

$$
\begin{align}
  G=G(p,T)
\end{align}
$$

Hallamos la evolución energética del sistema:

$$
\begin{align}
  dG=\left(\frac{\partial G}{\partial p}\right)_T dp+\left(\frac{\partial G}{\partial T}\right)_p dT
  \tag{10}
\end{align}
$$

La EFT:

$$
\begin{align}
  TdS=dU+pdV
  \tag{11}
\end{align}
$$

Si $TdS=d[TS]-SdT$ y $pdV=d[pV]-Vdp$, reemplazando en $\eqref{11}$:

$$
\begin{align}
  d[TS]-SdT &=dU+d[pV]-Vdp \\
  Vdp-SdT &=d[U+pV-TS] \\
  d[U+pV-TS] &=Vdp-SdT
\end{align}
$$

donde $G=U+pV-TS$, de modo que:

$$
\begin{align}
  dG=Vdp-SdT
  \tag{12}
\end{align}
$$

Comparamos $\eqref{10}$ y $\eqref{12}$:

$$
\begin{align}
  \left(\frac{\partial G}{\partial p}\right)_T dp+\left(\frac{\partial G}{\partial T}\right)_p dT=Vdp-SdT
\end{align}
$$

De modo que:

$$
\begin{align}
  \begin{cases} V=\left(\dfrac{\partial G}{\partial p}\right)_T \\ S=-\left(\dfrac{\partial G}{\partial T}\right)_p \end{cases}
\end{align}
$$

## Potenciales para un sistema abierto monocomponente

Partimos de la ecuación fundamental de la termodinámica para un sistema abierto:

$$
\begin{align}
  TdS=dU+pdV-\mu dN
\end{align}
$$

### Energía interna

Despejamos $U$ de la EFT:

$$
\begin{align}
  dU=TdS-pdV+\mu dN
\end{align}
$$

donde $U=U(S,V,N)$; lo diferenciamos:

$$
\begin{align}
  dU=\left(\frac{\partial U}{\partial S}\right)_{V,N} dS+\left(\frac{\partial U}{\partial V}\right)_{S,N} dV+\left(\frac{\partial U}{\partial N}\right)_{S,V} dN
\end{align}
$$

Comparamos ambas ecuaciones y obtenemos:

$$
\begin{align}
  \begin{cases} T=\left(\dfrac{\partial U}{\partial S}\right)_{V,N} \\ p=-\left(\dfrac{\partial U}{\partial V}\right)_{S,N} \\ \mu=\left(\dfrac{\partial U}{\partial N}\right)_{S,V} \end{cases}
\end{align}
$$

### Energía libre de Helmholtz

Si tenemos el potencial de Helmholtz definido por $F=F(T,V,N)$, utilizando la
EFT con $TdS=d(TS)-SdT$ reemplazamos y obtenemos:

$$
\begin{align}
  dU &=d(TS)-SdT-pdV+\mu dN \\
  d(U-TS) &=-SdT-pdV+\mu dN
\end{align}
$$

De modo que $F=U-TS$; si diferenciamos $F$:

$$
\begin{align}
  dF=\left(\frac{\partial F}{\partial T}\right)_{V,N} dT+\left(\frac{\partial F}{\partial V}\right)_{T,N} dV+\left(\frac{\partial F}{\partial N}\right)_{T,V} dN
\end{align}
$$

Comparando ambas ecuaciones:

$$
\begin{align}
  \begin{cases} S=-\left(\dfrac{\partial F}{\partial T}\right)_{V,N} \\ p=-\left(\dfrac{\partial F}{\partial V}\right)_{T,N} \\ \mu=\left(\dfrac{\partial F}{\partial N}\right)_{T,V} \end{cases}
\end{align}
$$

### Entalpía

Si tenemos la entalpía definida por $H=H(S,p,N)$, utilizando la EFT con
$pdV=d(pV)-Vdp$ reemplazamos y obtenemos:

$$
\begin{align}
  dU &=TdS-d(pV)+Vdp+\mu dN \\
  d(U+pV) &=TdS+Vdp+\mu dN
\end{align}
$$

De modo que $H=U+pV$; si diferenciamos $H$:

$$
\begin{align}
  dH=\left(\frac{\partial H}{\partial S}\right)_{p,N} dS+\left(\frac{\partial H}{\partial p}\right)_{S,N} dp+\left(\frac{\partial H}{\partial N}\right)_{S,p} dN
\end{align}
$$

Comparamos ambas ecuaciones:

$$
\begin{align}
  \begin{cases} T=\left(\dfrac{\partial H}{\partial S}\right)_{p,N} \\ V=\left(\dfrac{\partial H}{\partial p}\right)_{S,N} \\ \mu=\left(\dfrac{\partial H}{\partial N}\right)_{S,p} \end{cases}
\end{align}
$$

### Energía libre de Gibbs

Si tenemos la energía libre de Gibbs definida por $G=G(T,p,N)$, utilizando la
EFT con $TdS=d(TS)-SdT$ y $pdV=d(pV)-Vdp$ reemplazamos y obtenemos:

$$
\begin{align}
  dU &=d(TS)-SdT-d(pV)+Vdp+\mu dN \\
  d(U-TS+pV) &=-SdT+Vdp+\mu dN
\end{align}
$$

de modo que $G=U-TS+pV$; si diferenciamos $G$:

$$
\begin{align}
  dG=\left(\frac{\partial G}{\partial T}\right)_{p,N} dT+\left(\frac{\partial G}{\partial p}\right)_{T,N} dp+\left(\frac{\partial G}{\partial N}\right)_{T,p} dN
\end{align}
$$

Comparamos ambas ecuaciones:

$$
\begin{align}
  \begin{cases} S=-\left(\dfrac{\partial G}{\partial T}\right)_{p,N} \\ V=\left(\dfrac{\partial G}{\partial p}\right)_{T,N} \\ \mu=\left(\dfrac{\partial G}{\partial N}\right)_{T,p} \end{cases}
\end{align}
$$

## Relaciones termodinámicas de Maxwell

### Energía interna

En relación a la energía interna $U=U(S,V)$, sus propiedades energéticas:

$$
\begin{align}
  T &=\left(\frac{\partial U}{\partial S}\right)_V \\
  p &=-\left(\frac{\partial U}{\partial V}\right)_S
\end{align}
$$

Si derivamos $T$ con respecto al volumen a entropía constante:

$$
\begin{align}
  \left[\frac{\partial T}{\partial V}\right]_S &=\left\{\frac{\partial}{\partial V}\left[\left(\frac{\partial U}{\partial S}\right)_V\right]\right\}_S \\
  \left(\frac{\partial T}{\partial V}\right)_S &=\frac{\partial^2 U}{\partial S\partial V}
  \tag{13}
\end{align}
$$

Derivamos $-p$ con respecto a la entropía a volumen constante:

$$
\begin{align}
  \left(-\frac{\partial p}{\partial S}\right)_V &=\frac{\partial^2 U}{\partial V\partial S}
  \tag{14}
\end{align}
$$

Comparamos las ecuaciones $\eqref{13}$ y $\eqref{14}$:

$$
\begin{align}
  \boxed{\left(\frac{\partial T}{\partial V}\right)_S=-\left(\frac{\partial p}{\partial S}\right)_V}
\end{align}
$$

La cual se conoce como **primera relación de Maxwell**.

### Energía libre de Helmholtz

En relación a la energía libre de Helmholtz $F=F(T,V)$, sus propiedades
energéticas:

$$
\begin{align}
  -S &=\left(\frac{\partial F}{\partial T}\right)_V \\
  -p &=\left(\frac{\partial F}{\partial V}\right)_T
\end{align}
$$

Derivamos $-S$ con respecto al volumen a temperatura constante:

$$
\begin{align}
  \left(-\frac{\partial S}{\partial V}\right)_T &=\frac{\partial^2 F}{\partial T\partial V}
  \tag{15}
\end{align}
$$

Derivamos $-p$ con respecto a la temperatura a volumen constante:

$$
\begin{align}
  \left(-\frac{\partial p}{\partial T}\right)_V &=\frac{\partial^2 F}{\partial V\partial T}
  \tag{16}
\end{align}
$$

Comparamos las ecuaciones $\eqref{15}$ y $\eqref{16}$:

$$
\begin{align}
  \boxed{\left(\frac{\partial S}{\partial V}\right)_T=\left(\frac{\partial p}{\partial T}\right)_V}
\end{align}
$$

La cual se conoce como **segunda relación de Maxwell**.

### Entalpía

En relación a la entalpía $H=H(S,p)$, sus propiedades energéticas:

$$
\begin{align}
  T &=\left(\frac{\partial H}{\partial S}\right)_p \\
  V &=\left(\frac{\partial H}{\partial p}\right)_S
\end{align}
$$

Derivamos $T$ con respecto a la presión cuando la entropía es constante:

$$
\begin{align}
  \left(\frac{\partial T}{\partial p}\right)_S &=\frac{\partial^2 H}{\partial S\partial p}
  \tag{17}
\end{align}
$$

Derivamos $V$ con respecto a la entropía a presión constante:

$$
\begin{align}
  \left(\frac{\partial V}{\partial S}\right)_p &=\frac{\partial^2 H}{\partial p\partial S}
  \tag{18}
\end{align}
$$

Comparamos las ecuaciones $\eqref{17}$ y $\eqref{18}$:

$$
\begin{align}
  \boxed{\left(\frac{\partial T}{\partial p}\right)_S=\left(\frac{\partial V}{\partial S}\right)_p}
\end{align}
$$

La cual se conoce como **tercera relación de Maxwell**.

### Energía libre de Gibbs

En relación a la energía libre de Gibbs $G=G(p,T)$, sus propiedades energéticas:

$$
\begin{align}
  -S &=\left(\frac{\partial G}{\partial T}\right)_p \\
  V &=\left(\frac{\partial G}{\partial p}\right)_T
\end{align}
$$

Derivamos $-S$ con respecto a la presión a temperatura constante:

$$
\begin{align}
  \left(-\frac{\partial S}{\partial p}\right)_T &=\frac{\partial^2 G}{\partial T\partial p}
  \tag{19}
\end{align}
$$

Derivamos $V$ con respecto a la temperatura a presión constante:

$$
\begin{align}
  \left(\frac{\partial V}{\partial T}\right)_p &=\frac{\partial^2 G}{\partial p\partial T}
  \tag{20}
\end{align}
$$

Si comparamos las ecuaciones $\eqref{19}$ y $\eqref{20}$:

$$
\begin{align}
  \boxed{-\left(\frac{\partial S}{\partial p}\right)_T=\left(\frac{\partial V}{\partial T}\right)_p}
\end{align}
$$

La cual se conoce como **cuarta relación de Maxwell**.
