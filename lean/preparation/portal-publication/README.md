# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bochner–Riesz conjecture on boundedness above the critical order

## Original statement

    For every positive integer dimension $n$, every real exponent $1<p<\infty$, and every real order $\delta$ strictly above the critical order defined below, does there exist a finite constant $C=C(n,p,\delta)>0$ such that the following holds for every $f\in\mathcal{S}(\mathbb{R}^n;\mathbb{C})$?
    $$
    \|B_\delta f\|_{L^p(\mathbb{R}^n)}
    \le C\|f\|_{L^p(\mathbb{R}^n)}
    $$

## Source or original work

    Shukun Wu, On the Bochner–Riesz operator in three dimensions, 2020 preprint, Conjecture 1.1.

## Definitions and assumptions

    Use the Euclidean norm and Lebesgue measure on $\mathbb{R}^n$. The predicted critical order and the strict hypothesis are
    $$
    \delta_c(n,p)=\max\left\{0,\,n\left|\frac12-\frac1p\right|-\frac12\right\},
    \qquad \delta>\delta_c(n,p).
    $$
    Write $t_+=\max\{t,0\}$. For a complex-valued Schwartz function $f$, use the Fourier transform and unit-radius Bochner–Riesz mean
    $$
    \widehat f(\xi)=\int_{\mathbb{R}^n} f(y)e^{-2\pi i\,y\cdot \xi}\,dy,\qquad
    B_\delta f(x)=\int_{\mathbb{R}^n}(1-|\xi|^2)_+^\delta\,\widehat f(\xi)e^{2\pi i\,x\cdot \xi}\,d\xi.
    $$
