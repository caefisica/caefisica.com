---
title: "Cálculo integral"
description:
  "Integrales indefinidas y definidas, métodos de integración, aplicaciones,
  integración numérica e integrales impropias. Curso CBO204, 4 créditos."
lead:
  "Integrales indefinidas y definidas, métodos de integración, aplicaciones,
  integración numérica e integrales impropias. Curso CBO204, 4 créditos."
date: 2022-02-01T02:00:00
draft: false
weight: 10
contributors: ["richard-avalos"]
types: ["matemática"]
---

{{< alert icon="👉" text="Requisitos: los conceptos de Cálculo I, sobre todo las derivadas." />}}

El curso de Cálculo II trata el cálculo integral y sus técnicas de integración.
Se divide en estos temas:

- Integrales indefinidas
- Integrales definidas
- Aplicaciones de las integrales definidas
- Integración numérica
- Integrales impropias

## Integrales indefinidas

Aquí se ven los primeros conceptos del cálculo integral: el concepto de
integral, las integrales inmediatas y los métodos de integración.

### Concepto de integral

Una integral es una _generalización de la suma de infinitos sumandos
extremadamente pequeños_. Desde el punto de vista geométrico, la integral es el
área bajo la curva de una función $f(x)$ acotada en el intervalo $[a,b]$:

$$
\int_a^b f(x)\,dx = \text{área bajo la curva}
$$

### Integrales inmediatas

Las integrales inmediatas, o directas, son las que no necesitan ningún método de
integración para obtener su resultado.

### Métodos de integración

Los métodos de integración son técnicas para obtener la antiderivada, o integral
indefinida, de una función. Además de la integración directa, están el _cambio
de variable_, la _integración por partes_, las _fracciones parciales_ y la
_sustitución trigonométrica_.

#### Cambio de variable

Calcular:

$$
\int \frac{e^x}{\sqrt{1-e^{2x}}}\,dx
$$

Con el cambio de variable $u = e^x$, $du = e^x\,dx$, queda una integral directa:

$$
\int \frac{e^x}{\sqrt{1-e^{2x}}}\,dx = \int \frac{du}{\sqrt{1-u^2}} = \arcsin u + C
$$

Volviendo a $u = e^x$:

$$
\int \frac{e^x}{\sqrt{1-e^{2x}}}\,dx = \arcsin e^x + C
$$

#### Integración por partes

Calcular:

$$
\int x^2 \ln^2 x\,dx
$$

El método de integración por partes dice que:

$$
\int u\,dv = uv - \int v\,du
$$

Con $u = \ln^2 x$, $du = \dfrac{2\ln x}{x}\,dx$, y $dv = x^2\,dx$, $v =
\dfrac{x^3}{3}$:

$$
\int x^2 \ln^2 x\,dx = \frac{x^3}{3}\ln^2 x - \int \frac{x^3}{3}\,\frac{2\ln x}{x}\,dx
= \frac{x^3}{3}\ln^2 x - \frac{2}{3}\int x^2 \ln x\,dx
$$

Se aplica otra vez integración por partes a la segunda integral, con $u = \ln
x$, $du = \dfrac{dx}{x}$, y $dv = x^2\,dx$, $v = \dfrac{x^3}{3}$:

$$
\int x^2 \ln x\,dx = \frac{x^3}{3}\ln x - \int \frac{x^3}{3}\,\frac{1}{x}\,dx
= \frac{x^3}{3}\ln x - \frac{x^3}{9} + K
$$

Reemplazando en la primera integral:

$$
\int x^2 \ln^2 x\,dx = \frac{x^3}{3}\ln^2 x - \frac{2}{3}\left[\frac{x^3\ln x}{3} - \frac{x^3}{9}\right] + C
$$

#### Fracciones parciales

Calcular:

$$
\int \frac{x+4}{x^4-9x^2}\,dx
$$

El denominador se factoriza como $x^4 - 9x^2 = x^2(x-3)(x+3)$. Por fracciones
parciales:

$$
\int \frac{x+4}{x^4-9x^2}\,dx
= \int \left(\frac{A}{x-3} + \frac{B}{x+3} + \frac{C_1}{x} + \frac{C_2}{x^2}\right)dx
$$

Por el método de Heaviside:

$$
\begin{aligned}
A &= \lim_{x\rightarrow 3} \frac{x+4}{x^2(x+3)} = \frac{7}{54} \\
B &= \lim_{x\rightarrow -3} \frac{x+4}{x^2(x-3)} = -\frac{1}{54} \\
C_1 &= \lim_{x\rightarrow 0} \frac{1}{(2-1)!}\,\frac{d}{dx}\left[\frac{x+4}{(x-3)(x+3)}\right] = -\frac{1}{9} \\
C_2 &= \lim_{x\rightarrow 0} \frac{1}{(2-2)!}\left[\frac{x+4}{(x-3)(x+3)}\right] = -\frac{4}{9}
\end{aligned}
$$

Reemplazando en la integral:

$$
\begin{aligned}
\int \frac{x+4}{x^4-9x^2}\,dx
&= \int \left(\frac{7}{54(x-3)} - \frac{1}{54(x+3)} - \frac{1}{9x} - \frac{4}{9x^2}\right)dx \\
&= \frac{7}{54}\ln|x-3| - \frac{1}{54}\ln|x+3| - \frac{1}{9}\ln|x| + \frac{4}{9x} + C
\end{aligned}
$$

#### Sustitución trigonométrica

Calcular:

$$
\int \frac{\sqrt{x^2-8}}{x^4}\,dx
$$

Con el cambio $x = \sqrt{8}\sec\theta$, $dx =
\sqrt{8}\tan\theta\sec\theta\,d\theta$:

$$
\begin{aligned}
\int \frac{\sqrt{x^2-8}}{x^4}\,dx
&= \int \frac{\sqrt{8\sec^2\theta - 8}}{64\sec^4\theta}\,\sqrt{8}\tan\theta\sec\theta\,d\theta \\
&= \frac{1}{8}\int \frac{\tan^2\theta}{\sec^3\theta}\,d\theta \\
&= \frac{1}{8}\int \cos\theta\sin^2\theta\,d\theta
\end{aligned}
$$

Con el cambio $u = \sin\theta$, $du = \cos\theta\,d\theta$:

$$
\frac{1}{8}\int \cos\theta\sin^2\theta\,d\theta = \frac{1}{8}\int u^2\,du
= \frac{u^3}{24} + C = \frac{\sin^3\theta}{24} + C
$$

Del cambio inicial, $\sec\theta = x/\sqrt{8}$, así que $\sin\theta =
\dfrac{\sqrt{x^2-8}}{x}$. Entonces:

$$
\int \frac{\sqrt{x^2-8}}{x^4}\,dx = \frac{1}{24}\left(\frac{\sqrt{x^2-8}}{x}\right)^3 + C
$$

## Integrales definidas

Si una función $f(x)$ está acotada en un intervalo $[a,b]$, el área bajo su
curva es una integral definida. Se puede escribir como el límite de una
sumatoria, la **suma de Riemann**:

$$
\int_a^b f(x)\,dx = \lim_{n\rightarrow\infty}\sum_{i=1}^n f(x_i)\,\Delta x
$$

donde $\Delta x = \dfrac{b-a}{n}$ y $x_i = a + i\,\Delta x$.

Dos teoremas son fundamentales para resolver integrales definidas.

**Primer teorema fundamental del cálculo.** La derivación y la integración son
operaciones inversas: la derivada de la integral de una función integrable es la
misma función. Si

$$
F(x) = \int_a^x f(t)\,dt
$$

entonces $\dfrac{dF(x)}{dx} = f(x)$ para todo $x \in [a,b]$.

**Segundo teorema fundamental del cálculo.** Una integral definida se calcula
con una antiderivada de la función. Sea $f(x)$ integrable en $[a,b]$ y sea
$\dfrac{dF(x)}{dx} = f(x)$. Entonces:

$$
\int_a^b f(x)\,dx = F(b) - F(a)
$$

Los métodos de integración de la integral indefinida también se aplican a las
integrales definidas.

## Aplicaciones de las integrales definidas

Las integrales tienen muchas aplicaciones en ciencias e ingeniería, por ejemplo:

- El cálculo de áreas y volúmenes.
- El cálculo de la longitud de arco de una curva.
- El cálculo del centro de gravedad de una región plana.

## Integración numérica

La integración numérica reúne algoritmos que calculan el valor aproximado de una
integral definida. Se usan cuando no se puede hallar la antiderivada de la
función. Los métodos más conocidos son:

- El método del trapecio.
- El método de Simpson.
- El método de Romberg.

## Integrales impropias

Las integrales impropias son integrales definidas cuyo intervalo de integración
no está acotado. Hay tres casos, según los límites de la integral.

La integral impropia de $f$ de $a$ hasta $+\infty$:

$$
\int_a^{+\infty} f(x)\,dx = \lim_{t\rightarrow +\infty}\int_a^t f(x)\,dx
$$

La integral impropia de $f$ de $-\infty$ hasta $b$:

$$
\int_{-\infty}^b f(x)\,dx = \lim_{t\rightarrow -\infty}\int_t^b f(x)\,dx
$$

La integral impropia de $f$ de $-\infty$ hasta $+\infty$, para cualquier $b$:

$$
\begin{aligned}
\int_{-\infty}^{+\infty} f(x)\,dx
&= \int_{-\infty}^b f(x)\,dx + \int_b^{+\infty} f(x)\,dx \\
&= \lim_{t\rightarrow -\infty}\int_t^b f(x)\,dx + \lim_{t\rightarrow +\infty}\int_b^t f(x)\,dx
\end{aligned}
$$

En cada caso se estudia la convergencia: la integral impropia converge cuando
los límites existen, y diverge cuando un límite no existe o es infinito.

## Apuntes completos

{{< pdf file="Ap-C2.v1.pdf" title="Apuntes de Cálculo II" >}}
