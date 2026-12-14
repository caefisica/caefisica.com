---
title: "Efecto fotoeléctrico"
description:
  "La ecuación de Einstein del efecto fotoeléctrico, el trabajo de extracción y
  el potencial de frenado, con dos ejemplos."
lead:
  "La ecuación de Einstein del efecto fotoeléctrico, el trabajo de extracción y
  el potencial de frenado, con dos ejemplos."
date: 2023-05-06T00:00:00
draft: false
weight: 30
contributors: ["david-duran"]
types: ["física"]
---

Lo propuso A. Einstein en 1905. Un haz monocromático de pulsación $\omega$ que
incide sobre la superficie de un metal puede arrancar electrones. Si
$\hbar\omega$ es menor que un límite $W$, llamado _trabajo de extracción_, que
depende del metal, no hay emisión en un amplio intervalo de intensidades del
haz. Si $\hbar\omega > W$, los electrones salen con una energía cinética $T$ tal
que:

$$
\hbar\omega = W + T
$$

## Ecuación fotoeléctrica

El efecto fotoeléctrico confirma de forma directa la hipótesis de Planck, porque
depende solo del mecanismo de intercambio de energía entre la radiación y los
electrones, sin que intervengan otros efectos físicos. Con $W_0 = h\nu_0$:

$$
\begin{aligned}
E &= T_{\text{máx}} + W_0 \\
h\nu &= T_{\text{máx}} + h\nu_0 \\
T_{\text{máx}} &= h\nu - h\nu_0
\end{aligned}
$$

Además, $T_{\text{máx}} = eV$, donde $e$ es la carga del electrón y $V$ es el
potencial de frenado. Entonces:

$$
V = \frac{h(\nu - \nu_0)}{e}
$$

## Ejemplos

### Ejemplo 1

Un potencial retardador de $5\ \text{V}$ detiene a los fotoelectrones emitidos
por el cesio. ¿Cuál es la longitud de onda de los fotones incidentes? Use $W =
1{,}9\ \text{eV}$ para el cesio y $hc = 12\,398\ \text{eV Å}$.

$$
\begin{aligned}
h\nu &= T_{\text{máx}} + W_0 \\
W_0 &= 1{,}9\ \text{eV} = 1{,}9 \times 1{,}6 \times 10^{-19}\ \text{J}
= 3{,}04 \times 10^{-19}\ \text{J}
\end{aligned}
$$

Como $\nu = c/\lambda$ y $T_{\text{máx}} = eV$:

$$
\lambda = \frac{hc}{eV + W_0} = \frac{12\,398\ \text{eV Å}}{(5 + 1{,}9)\ \text{eV}}
\approx 1800\ \text{Å}
$$

donde $e = 1{,}6 \times 10^{-19}\ \text{C}$.

### Ejemplo 2

El umbral fotoeléctrico del sodio es $5420\ \text{Å}$. Calcular la velocidad
máxima de los fotoelectrones si se ilumina con $\lambda = 4000\ \text{Å}$.

$$
\begin{aligned}
T_{\text{máx}} &= h\nu - W_0 \\
\frac{1}{2}mv_{\text{máx}}^2 &= \frac{hc}{\lambda} - W_0 \\
v^2 &= \frac{2}{m}\left(\frac{hc}{\lambda} - W_0\right)
\end{aligned}
$$

El trabajo es $W_0 = h\nu_0 = hc/\lambda_0$, así que:

$$
v^2 = \frac{2hc}{m}\left(\frac{1}{\lambda} - \frac{1}{\lambda_0}\right)
\quad\Longrightarrow\quad
v \approx 5{,}35 \times 10^5\ \text{m/s}
$$
