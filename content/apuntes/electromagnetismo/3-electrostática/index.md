---
title: "Electrostática"
description:
  "El campo eléctrico de cargas puntuales y de distribuciones continuas, y la
  función delta de Dirac con sus propiedades."
lead:
  "El campo eléctrico de cargas puntuales y de distribuciones continuas, y la
  función delta de Dirac con sus propiedades."
date: 2026-12-14T00:00:00-05:00
draft: false
weight: 30
contributors: ["richard-avalos"]
types: ["física"]
---

## Campo eléctrico

$$
\boxed{d\vec{F} = \frac{1}{4\pi\varepsilon_0} \frac{dq \, dq'}{r^2} \hat{\mathbf{r}}}
$$

donde $\varepsilon_0 = 8{,}85 \times 10^{-12}\ \mathrm{C^2/(N \cdot m^2)}$ y
$\mathbf{r} = \vec{r} - \vec{r}\,'$ es el vector separación, desde el punto
fuente $\vec{r}\,'$ hasta el punto de observación $\vec{r}$.

Si

$$
\vec{F} = \frac{1}{4\pi\varepsilon_0} \frac{Q q}{r^2} \hat{\mathbf{r}} = \frac{1}{4\pi\varepsilon_0} \frac{Q q}{r^3} \mathbf{r} = \frac{1}{4\pi\varepsilon_0} \frac{Q q}{\|\vec{r} - \vec{r}\,'\|^3} (\vec{r} - \vec{r}\,')
$$

y existieran varias cargas $q_i$, entonces

$$
\begin{aligned}
\vec{F} &= \vec{F}_1 + \cdots = \frac{1}{4\pi\varepsilon_0} \left( \frac{q_1 Q}{r_1^2} \hat{\mathbf{r}}_1 + \frac{q_2 Q}{r_2^2} \hat{\mathbf{r}}_2 + \cdots \right) \\
&= \frac{Q}{4\pi\varepsilon_0} \left( \frac{q_1}{r_1^2} \hat{\mathbf{r}}_1 + \frac{q_2}{r_2^2} \hat{\mathbf{r}}_2 + \cdots \right)
\end{aligned}
$$

Definimos el campo eléctrico como

$$
\vec{E}(\vec{r}) = \frac{1}{4\pi\varepsilon_0} \left( \frac{q_1}{r_1^2} \hat{\mathbf{r}}_1 + \frac{q_2}{r_2^2} \hat{\mathbf{r}}_2 + \cdots \right) = \frac{1}{4\pi\varepsilon_0} \sum_{i=1}^n \frac{q_i}{r_i^2} \hat{\mathbf{r}}_i
$$

de modo que

$$
\boxed{\vec{F}(\vec{r}) = Q \, \vec{E}(\vec{r})}
$$

Para una distribución continua de carga:

$$
\vec{E}(\vec{r}) = \frac{1}{4\pi\varepsilon_0} \int \frac{dq}{r^2} \hat{\mathbf{r}}
$$

Según la geometría de la distribución:

- **Línea:** $\lambda = \dfrac{dq}{dl'} \rightarrow dq = \lambda \, dl'$

  $$
  \begin{aligned}
  \vec{E}(\vec{r}) &= \frac{1}{4\pi\varepsilon_0} \int_{C'} \frac{\lambda(\vec{r}\,')}{r^2} \hat{\mathbf{r}} \, dl' \\
  &= \frac{1}{4\pi\varepsilon_0} \int_{C'} \frac{\lambda(\vec{r}\,')(\vec{r} - \vec{r}\,')}{\|\vec{r} - \vec{r}\,'\|^3} \, dl'
  \end{aligned}
  $$

- **Superficie:** $\sigma = \dfrac{dq}{da'} \rightarrow dq = \sigma(\vec{r}\,')
  \, da'$

  $$
  \begin{aligned}
  \vec{E}(\vec{r}) &= \frac{1}{4\pi\varepsilon_0} \int_{S'} \frac{\sigma(\vec{r}\,')}{r^2} \hat{\mathbf{r}} \, da' \\
  &= \frac{1}{4\pi\varepsilon_0} \int_{S'} \frac{\sigma(\vec{r}\,')}{\|\vec{r} - \vec{r}\,'\|^3} (\vec{r} - \vec{r}\,') \, da'
  \end{aligned}
  $$

- **Volumen:** $\rho(\vec{r}\,') = \dfrac{dq}{dV'} \rightarrow dq =
  \rho(\vec{r}\,') \, dV'$

  $$
  \begin{aligned}
  \vec{E}(\vec{r}) &= \frac{1}{4\pi\varepsilon_0} \int_{V'} \frac{\rho(\vec{r}\,')}{r^2} \hat{\mathbf{r}} \, dV' \\
  &= \frac{1}{4\pi\varepsilon_0} \int_{V'} \frac{\rho(\vec{r}\,')}{\|\vec{r} - \vec{r}\,'\|^3} (\vec{r} - \vec{r}\,') \, dV'
  \end{aligned}
  $$

## La función delta de Dirac

La función $\delta$ de Dirac no es propiamente una función, sino más bien una
distribución. Fue introducida por Dirac, quien la denominó función impropia. La
función delta de Dirac se introduce para representar cierto tipo de infinitos.
Para manejar estos infinitos se introduce la cantidad $\delta$, que depende de
un parámetro $x$:

$$
\delta(x) = \begin{cases} 0 & \text{si } x \neq 0 \\ \infty & \text{si } x = 0 \end{cases}
$$

$$
\int_{-\infty}^{\infty} \delta(x) \, dx = 1
$$

### Propiedades

- $\displaystyle \int_{-\infty}^{\infty} f(x) \delta(x) \, dx = f(0)$, donde
  $f(x)$ es cualquier función continua de $x$.

- Haciendo un cambio en el origen:

  $$
  \int_{-\infty}^{\infty} f(x) \delta(x - a) \, dx = f(a)
  $$

  donde $a$ es un número real cualquiera.

- También se puede definir la función $\delta$ como la derivada de la función de
  Heaviside. Sea la función de Heaviside

  $$
  H(x) = \begin{cases} 0 & \text{si } x < 0 \\ 1 & \text{si } x > 0 \end{cases}
  $$

  o también

  $$
  H(x - x_0) = \begin{cases} 0 & \text{si } x < x_0 \\ 1 & \text{si } x > x_0 \end{cases}
  $$

  Se tiene que

  $$
  \delta(x - x_0) = \frac{d}{dx} H(x - x_0) = \begin{cases} 0 & \text{si } x \neq x_0 \\ \infty & \text{si } x = x_0 \end{cases}
  $$

  Comprobando:

  $$
  \int_{-a}^{b} f(x) \delta(x) \, dx = \int_{-a}^{b} f(x) H'(x) \, dx
  $$

  Integrando por partes:

  $$
  \begin{aligned}
  \int_{-a}^{b} f(x) H'(x) \, dx &= f(x) H(x) \Big|_{-a}^{b} - \int_{-a}^{b} f'(x) H(x) \, dx \\
  &= f(b) - \int_0^b f'(x) \, dx = f(b) - [f(b) - f(0)] \\
  &= f(0)
  \end{aligned}
  $$

- $\delta(-x) = \delta(x)$ si la función es par:

  $$
  \begin{aligned}
  \int_{-\infty}^{\infty} f(x) \delta(-x) \, dx &= -\int_{\infty}^{-\infty} f(-x) \delta(x) \, dx = f(0) \\
  f(0) &= \int_{-\infty}^{\infty} f(x) \delta(x) \, dx \quad \rightarrow \quad \delta(-x) = \delta(x)
  \end{aligned}
  $$
