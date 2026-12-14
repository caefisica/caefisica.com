---
title: "Radiación de cuerpo negro"
description:
  "Las leyes de Wien y de Stefan-Boltzmann, la distribución de Planck y el
  límite de Rayleigh-Jeans."
lead:
  "Las leyes de Wien y de Stefan-Boltzmann, la distribución de Planck y el
  límite de Rayleigh-Jeans."
date: 2023-05-06T00:00:00
draft: false
weight: 20
contributors: ["david-duran"]
types: ["física"]
---

Un _cuerpo negro_ es un cuerpo ideal que absorbe toda la radiación que recibe.
En equilibrio térmico, la radiación que emite depende solo de su temperatura.

## Ley de desplazamiento de Wien

Wilhelm Wien (1864-1928) demostró que la longitud de onda
$\lambda_{\text{máx}}$, en la que la densidad de flujo por intervalo unitario de
longitud de onda que emerge del cuerpo negro es máxima, varía como:

$$
T\lambda_{\text{máx}} = 2{,}8978 \times 10^{-3}\ \text{m K}
$$

## Ley de Stefan-Boltzmann

La densidad de flujo radiante total, o exitancia, es:

$$
M = \sigma T^4
$$

donde $\sigma$ es la constante de Stefan-Boltzmann:

$$
\sigma = 5{,}67 \times 10^{-8}\ \frac{\text{W}}{\text{m}^2\,\text{K}^4}
$$

Esta ley da la energía total que radia un cuerpo negro en equilibrio térmico.

## Distribución de Planck

La densidad de energía en el rango de $\lambda$ a $\lambda + d\lambda$ está dada
por la distribución de Planck:

$$
du = \rho\, d\lambda, \qquad
\rho(\lambda, T) = \frac{8\pi hc}{\lambda^5}\left(\frac{1}{e^{hc/\lambda kT} - 1}\right)
$$

Esta expresión ajusta muy bien la curva experimental en todas las longitudes de
onda, y el valor de $h$ se obtiene variándolo hasta el mejor ajuste.

Para longitudes de onda cortas, $hc/\lambda kT$ es grande y $e^{hc/\lambda kT}
\rightarrow \infty$; por lo tanto:

$$
\rho \rightarrow 0 \quad \text{cuando} \quad
\begin{cases} \lambda \rightarrow 0 \\ \nu \rightarrow \infty \end{cases}
$$

Para longitudes de onda largas, $hc/\lambda kT$ es pequeño y:

$$
e^{hc/\lambda kT} - 1 = \left[1 + \frac{hc}{\lambda kT} + \cdots\right] - 1
\approx \frac{hc}{\lambda kT}
$$

Entonces:

$$
\rho \rightarrow \frac{8\pi kT}{\lambda^4}
$$

Esta es la ley de Rayleigh-Jeans, el resultado de la física clásica. Describe
bien las longitudes de onda largas, pero crece sin límite cuando $\lambda
\rightarrow 0$ y daría una energía total infinita: la _catástrofe ultravioleta_.
La distribución de Planck la evita con $\rho \rightarrow 0$.

### Ejemplo: curva de Planck de una estrella

Representar la curva de Planck para una estrella de tipo espectral B, con una
temperatura de $14\,000\ \text{K}$. En función de la longitud de onda:

$$
B_\lambda(T) = \frac{c_1}{\lambda^5}\,\frac{1}{e^{c_2/\lambda T} - 1}
$$

donde:

$$
\begin{aligned}
c_1 &= 2hc^2 = 1{,}191 \times 10^{11}\ \text{erg Å}^2/\text{s} \\
c_2 &= \frac{hc}{k_B} = 1{,}4388 \times 10^{8}\ \text{Å K}
\end{aligned}
$$

Aquí $B_\lambda$ es la intensidad específica, en $\text{erg}\ \text{s}^{-1}\
\text{Å}^{-3}\ \text{sr}^{-1}$, y se relaciona con la distribución de Planck por
$B_\lambda = c\rho/4\pi$.

| $\lambda$ (Å) | $B_\lambda(14\,000\ \text{K}) \times 10^{9}$ |
| ------------- | -------------------------------------------- |
| 1000          | 4,088                                        |
| 2000          | 21,96                                        |
| 2070 (máximo) | 22,02                                        |
| 3000          | 16,46                                        |
| 4000          | 9,668                                        |

Con la ley de desplazamiento de Wien, el máximo está en:

$$
\lambda_{\text{máx}} = \frac{2{,}8978 \times 10^{-3}\ \text{m K}}{14\,000\ \text{K}}
\approx 2{,}070 \times 10^{-7}\ \text{m} \approx 2070\ \text{Å}
$$

### Energía total radiada

Integramos la distribución de Planck sobre todas las longitudes de onda para
obtener la densidad de energía $u$:

$$
u = \int_0^\infty \rho\, d\lambda
= 8\pi hc \int_0^\infty \frac{d\lambda}{\lambda^5\left(e^{hc/\lambda kT} - 1\right)}
$$

Con el cambio de variable $x = hc/\lambda kT$, se tiene $d\lambda =
-\dfrac{hc}{kT}\dfrac{dx}{x^2}$ y:

$$
u = \frac{8\pi (kT)^4}{(hc)^3} \int_0^\infty \frac{x^3\, dx}{e^x - 1}
= \frac{8\pi^5 k^4}{15\, h^3 c^3}\, T^4 \equiv aT^4
$$

donde se usó $\int_0^\infty x^3/(e^x - 1)\, dx = \pi^4/15$. La constante es $a =
4\sigma/c$, con:

$$
\sigma = \frac{2\pi^5 k^4}{15\, c^2 h^3}
$$

### Ley de Wien a partir de Planck

El máximo de $\rho$ cumple $d\rho/d\lambda = 0$. Con $x = hc/\lambda kT$:

$$
\frac{d\rho}{d\lambda} = 0
\quad\Longrightarrow\quad
5\left(1 - e^{-x}\right) = x
$$

Finalmente:

$$
\boxed{e^{-x} + \frac{x}{5} - 1 = 0}
$$

Esta ecuación se resuelve numéricamente por aproximaciones sucesivas. Su raíz es
$x \approx 4{,}965$, de donde $\lambda_{\text{máx}} T = hc/(4{,}965\, k) \approx
2{,}898 \times 10^{-3}\ \text{m K}$, la ley de Wien.

La ley de Planck también se obtiene desde la física estadística, tratando la
radiación como un gas de fotones. Esa deducción está en [Fotones y
fonones]({{< relref "/apuntes/física-estadística/11-fotones-y-fonones" >}}).
