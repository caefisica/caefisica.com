---
title: "Radiación de cuerpo negro"
description:
  "Las leyes de Wien y de Stefan-Boltzmann, la distribución de Planck, el efecto
  fotoeléctrico y el efecto Compton."
lead:
  "Las leyes de Wien y de Stefan-Boltzmann, la distribución de Planck, el efecto
  fotoeléctrico y el efecto Compton."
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
dE = \rho\, d\lambda, \qquad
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

| $\lambda$ (Å) | $B_\lambda(14\,000\ \text{K}) \times 10^{9}$ |
| ------------- | -------------------------------------------- |
| 1000          | 4,088                                        |
| 2000          | 21,96                                        |
| 3000          | 16,46                                        |
| 4000          | 9,668                                        |

Con la ley de desplazamiento de Wien, el máximo está en:

$$
\lambda_{\text{máx}} = \frac{2{,}8978 \times 10^{-3}\ \text{m K}}{14\,000\ \text{K}}
\approx 2{,}070 \times 10^{-7}\ \text{m} \approx 2070\ \text{Å}
$$

### Energía total radiada

Integramos la distribución de Planck sobre todas las longitudes de onda:

$$
E = \int_0^\infty \rho\, d\lambda
= 8\pi hc \int_0^\infty \frac{d\lambda}{\lambda^5\left(e^{hc/\lambda kT} - 1\right)}
$$

Con el cambio de variable $x = hc/\lambda kT$, se tiene $d\lambda =
-\dfrac{hc}{kT}\dfrac{dx}{x^2}$ y:

$$
E = \frac{8\pi (kT)^4}{(hc)^3} \int_0^\infty \frac{x^3\, dx}{e^x - 1}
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

## Efecto fotoeléctrico

Lo propuso A. Einstein en 1905. Un haz monocromático de pulsación $\omega$ que
incide sobre la superficie de un metal puede arrancar electrones. Si
$\hbar\omega$ es menor que un límite $W$, llamado _trabajo de extracción_, que
depende del metal, no hay emisión en un amplio intervalo de intensidades del
haz. Si $\hbar\omega > W$, los electrones salen con una energía cinética $T$ tal
que:

$$
\hbar\omega = W + T
$$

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

### Ejemplo 1

Un potencial retardador de $5\ \text{V}$ detiene a los fotoelectrones emitidos
por el cesio. ¿Cuál es la longitud de onda de los fotones incidentes? Use $W =
1{,}9\ \text{eV}$ para el cesio.

$$
\begin{aligned}
h\nu &= T_{\text{máx}} + W_0 \\
W_0 &= 1{,}9\ \text{eV} = 1{,}9 \times 1{,}6 \times 10^{-19}\ \text{J}
= 3{,}04 \times 10^{-19}\ \text{J}
\end{aligned}
$$

Como $\nu = c/\lambda$ y $T_{\text{máx}} = eV$:

$$
\lambda = \frac{hc}{eV + W_0} \approx 1800\ \text{Å}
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

## Efecto Compton

El efecto fotoeléctrico y la radiación del cuerpo negro solo muestran que la
energía se intercambia en cuantos de valor $\hbar\omega$. La naturaleza
corpuscular de la radiación se ve con más claridad en la difusión de los rayos X
por los electrones: el _efecto Compton_ (1923).

Un fotón de energía $E$ choca con un electrón en reposo y sale dispersado con
energía $E'$, a un ángulo $\theta$. Por conservación del momento:

$$
\mathbf{p} + \mathbf{p}_e = \mathbf{p}' + \mathbf{p}'_e
$$

y por conservación de la energía relativista:

$$
E + E_e = E' + E'_e
$$

con $E^2 = E_0^2 + (pc)^2$. Como el electrón parte del reposo, $\mathbf{p}'_e =
\mathbf{p} - \mathbf{p}'$ y:

$$
{p'_e}^2 = p^2 + {p'}^2 - 2pp'\cos\theta
$$

Con $E = pc$ para el fotón:

$$
\boxed{{p'_e}^2 = \frac{E^2}{c^2} + \frac{{E'}^2}{c^2} - \frac{2EE'}{c^2}\cos\theta}
$$

Por conservación de la energía:

$$
\underbrace{E'}_{\text{fotón dispersado}} + \underbrace{E'_e}_{\text{electrón}} = \underbrace{E}_{\text{fotón incidente}} + \underbrace{m_0c^2}_{\text{electrón en reposo}}
$$

Reemplazando $E'_e = \sqrt{m_0^2c^4 + {p'_e}^2c^2}$:

$$
E' + \sqrt{m_0^2c^4 + {p'_e}^2c^2} = E + m_0c^2
$$

Despejando, el cuadrado del momento del electrón dispersado es:

$$
\boxed{{p'_e}^2 = \frac{E^2}{c^2} + \frac{{E'}^2}{c^2} + 2m_0(E - E') - \frac{2EE'}{c^2}}
$$

Comparando ambos resultados:

$$
E - E' = \frac{EE'}{m_0c^2}(1 - \cos\theta)
\quad\Longrightarrow\quad
\frac{1}{E'} - \frac{1}{E} = \frac{1}{m_0c^2}(1 - \cos\theta)
$$

Con $E = h\nu_0 = hc/\lambda_0$ y $E' = h\nu' = hc/\lambda$, se obtiene la
relación del efecto Compton:

$$
\lambda - \lambda_0 = \frac{h}{m_0c}(1 - \cos\theta)
$$

Para $\theta = \pi/2$:

$$
\Delta\lambda = \lambda - \lambda_0 = \frac{h}{m_0c} = \lambda_{\text{Compton}}
$$
