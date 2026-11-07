
The definite integral answers a geometric question: how should a number be assigned to the area under a curve? Let $f$ be continuous on $[a,b]$ and divide the interval by points $a=x_0<x_1<\cdots<x_n=b$, writing $\Delta x_\nu=x_{\nu+1}-x_\nu$. On each subinterval let $m_\nu$ and $M_\nu$ be the greatest lower and least upper bounds of $f$. The lower and upper sums are

$$s=\sum_{\nu=0}^{n-1} m_\nu\,\Delta x_\nu,\qquad S=\sum_{\nu=0}^{n-1} M_\nu\,\Delta x_\nu .$$

Refining a partition can only raise $s$ and lower $S$, because a subinterval with bound $m_\nu$ is replaced by pieces whose lower bounds are at least $m_\nu$. It follows that every lower sum is at most every upper sum. Hence the set of lower sums has a supremum $j$ and the set of upper sums an infimum $J$, with $j\le J$. When $j=J$, the common value is the Riemann integral $\int_a^b f(x)\,dx$.

**Theorem.** If $f$ is continuous on $[a,b]$, then $f$ is Riemann integrable there.

*Proof.* Continuity on a closed bounded interval is uniform: given $\varepsilon>0$, choose $\delta>0$ so that $|f(x)-f(y)|<\varepsilon/(b-a)$ whenever $|x-y|<\delta$. For any partition whose largest subinterval is shorter than $\delta$, every pair of points in one subinterval differs by less than $\delta$, so $M_\nu-m_\nu<\varepsilon/(b-a)$. Therefore

$$S-s=\sum_{\nu=0}^{n-1}(M_\nu-m_\nu)\Delta x_\nu
<\frac{\varepsilon}{b-a}\sum_{\nu=0}^{n-1}\Delta x_\nu=\varepsilon .$$

Since $s\le j\le J\le S$, this forces $J-j<\varepsilon$. As $\varepsilon$ is arbitrary, $j=J$, as required. Any Riemann sum $\sigma=\sum f(t_\nu)\Delta x_\nu$ with $t_\nu\in[x_\nu,x_{\nu+1}]$ lies between $s$ and $S$ for the same partition, so it tends to the same limit as the mesh tends to zero.

The fundamental theorem connects this construction with differentiation. Define $F(x)=\int_a^x f(t)\,dt$. For small $h>0$, $F(x+h)-F(x)=\int_x^{x+h} f(t)\,dt=h f(x)+o(h)$, because continuity gives $f(t)=f(x)+o(1)$ for $t\in[x,x+h]$. The case $h<0$ is similar, so $F'(x)=f(x)$: differentiation undoes integration. Conversely, if $G'=f$ on $[a,b]$, then $(F-G)'=0$, so $F-G$ is constant and

$$\int_a^b f(x)\,dx=F(b)-F(a)=G(b)-G(a).$$

This reduces the evaluation of an integral to finding an antiderivative. For instance, taking $G(x)=x^3/3$ gives $\int_0^1 x^2\,dx=1/3$. The same number emerges from the definition: the right-endpoint sum is $\frac{1}{n^3}\sum_{k=1}^{n} k^2=\frac{(n+1)(2n+1)}{6n^2}\longrightarrow \frac13$.
