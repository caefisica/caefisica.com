---
title: "Cálculo integral"
description:
  "Integrales indefinidas y definidas, métodos de integración, aplicaciones,
  integración numérica e integrales impropias. Curso CBO204, 4 créditos."
date: 2022-02-01T02:00:00
draft: false
weight: 10
contributors: ["richard-avalos"]
types: ["matemática"]
---

{{< alert icon="👉" text="Requisitos: los conceptos de cálculo diferencial, sobre todo las derivadas." />}}

Este curso trata el cálculo integral y sus técnicas de integración. Se divide en
estos temas:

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
extremadamente pequeños_. Desde el punto de vista geométrico, la integral de una
función continua $f(x)$ en el intervalo $[a,b]$ es el área con signo entre su
gráfica y el eje $x$. El área cuenta como negativa donde $f(x)<0$, así que la
integral puede ser negativa:

$$
\int_a^b f(x)\,dx = \text{área con signo bajo la curva}
$$

### Integrales inmediatas

Las integrales inmediatas, o directas, son las que no necesitan ningún método de
integración para obtener su resultado. Se leen de la tabla de derivadas:

$$
\int x^n\,dx = \frac{x^{n+1}}{n+1} + C \ (n \neq -1), \qquad
\int \frac{dx}{x} = \ln|x| + C, \qquad
\int e^x\,dx = e^x + C
$$

$$
\int \sin x\,dx = -\cos x + C, \qquad
\int \cos x\,dx = \sin x + C
$$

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

Del cambio inicial, $\sec\theta = x/\sqrt{8}$, así que, para $x>\sqrt{8}$,
$\sin\theta = \dfrac{\sqrt{x^2-8}}{x}$. Entonces:

$$
\int \frac{\sqrt{x^2-8}}{x^4}\,dx = \frac{1}{24}\left(\frac{\sqrt{x^2-8}}{x}\right)^3 + C
$$

## Integrales definidas

Si una función $f(x)$ es continua en un intervalo $[a,b]$, el área con signo
bajo su curva es una integral definida. Se puede escribir como el límite de una
sumatoria, la **suma de Riemann**:

$$
\int_a^b f(x)\,dx = \lim_{n\rightarrow\infty}\sum_{i=1}^n f(x_i)\,\Delta x
$$

donde $\Delta x = \dfrac{b-a}{n}$ y $x_i = a + i\,\Delta x$.

Dos teoremas son fundamentales para resolver integrales definidas.

**Primer teorema fundamental del cálculo.** La derivación y la integración son
operaciones inversas: la derivada de la integral de una función continua es la
misma función. Si $f$ es continua en $[a,b]$ y

$$
F(x) = \int_a^x f(t)\,dt
$$

entonces $\dfrac{dF(x)}{dx} = f(x)$ para todo $x \in [a,b]$ (en los extremos,
como derivada lateral).

**Segundo teorema fundamental del cálculo.** Una integral definida se calcula
con una antiderivada de la función. Sea $f(x)$ continua en $[a,b]$ y sea $F$ una
función con $\dfrac{dF(x)}{dx} = f(x)$. Entonces:

$$
\int_a^b f(x)\,dx = F(b) - F(a)
$$

Los métodos de integración de la integral indefinida también se aplican a las
integrales definidas.

## Aplicaciones de las integrales definidas

Las integrales tienen muchas aplicaciones en ciencias e ingeniería, por ejemplo:

- El área entre dos curvas, con $f(x)\geq g(x)$ en $[a,b]$: $A=\int_a^b
  \left[f(x)-g(x)\right]dx$.
- El volumen de un sólido de revolución alrededor del eje $x$: $V=\pi\int_a^b
  f(x)^2\,dx$.
- La longitud de arco de una curva $y=f(x)$: $L=\int_a^b \sqrt{1+f'(x)^2}\,dx$.
- El centro de gravedad de una región plana.

## Integración numérica

La integración numérica reúne algoritmos que calculan el valor aproximado de una
integral definida. Se usan cuando no se puede hallar la antiderivada de la
función. Los métodos más conocidos son:

- El método del trapecio. Con $\Delta x=\dfrac{b-a}{n}$ y $f_i=f(a+i\,\Delta
  x)$: $\int_a^b f\,dx \approx \dfrac{\Delta
  x}{2}\left(f_0+2f_1+\ldots+2f_{n-1}+f_n\right)$.
- El método de Simpson, con $n$ par: $\int_a^b f\,dx \approx \dfrac{\Delta
  x}{3}\left(f_0+4f_1+2f_2+\ldots+4f_{n-1}+f_n\right)$.
- El método de Romberg.

## Integrales impropias

Las integrales impropias son integrales definidas cuyo intervalo de integración
no está acotado, o cuyo integrando no está acotado en el intervalo. Para el
intervalo no acotado hay tres casos, según los límites de la integral.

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

Si el integrando no está acotado cerca de un extremo, se toma el límite hacia
ese extremo. Por ejemplo:

$$
\int_0^1 \frac{dx}{\sqrt{x}} = \lim_{t\rightarrow 0^+}\int_t^1 \frac{dx}{\sqrt{x}}
= \lim_{t\rightarrow 0^+}\left(2-2\sqrt{t}\right) = 2
$$

En cada caso se estudia la convergencia: la integral impropia converge cuando
los límites existen, y diverge cuando un límite no existe o es infinito.

## Apuntes completos

{{< pdf file="apuntes-calculo-2.pdf" title="Apuntes de Cálculo II" >}}
