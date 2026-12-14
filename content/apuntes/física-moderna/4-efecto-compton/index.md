---
title: "Efecto Compton"
description:
  "La difusión de rayos X por electrones: conservación del momento y de la
  energía, y el desplazamiento de la longitud de onda de Compton."
lead:
  "La difusión de rayos X por electrones: conservación del momento y de la
  energía, y el desplazamiento de la longitud de onda de Compton."
date: 2023-05-06T00:00:00
draft: false
weight: 40
contributors: ["david-duran"]
types: ["física"]
---

La [radiación de cuerpo negro](../2-cuerpo-negro/) y el
[efecto fotoeléctrico](../3-efecto-fotoeléctrico/) solo muestran que la energía
se intercambia en cuantos de valor $\hbar\omega$. La naturaleza corpuscular de
la radiación se ve con más claridad en la difusión de los rayos X por los
electrones: el _efecto Compton_ (1923).

## Conservación del momento y de la energía

Un fotón de energía $E$ choca con un electrón en reposo y sale dispersado con
energía $E'$, a un ángulo $\theta$. Por conservación del momento:

$$
\mathbf{p} + \mathbf{p}_e = \mathbf{p}' + \mathbf{p}'_e
$$

y por conservación de la energía relativista:

$$
E + E_e = E' + E'_e
$$

con $E^2 = E_0^2 + (pc)^2$. Como el electrón parte del reposo, $\mathbf{p}_e =
0$, $\mathbf{p}'_e = \mathbf{p} - \mathbf{p}'$ y:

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

## Desplazamiento de Compton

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
