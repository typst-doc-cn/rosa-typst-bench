
# Angular Momentum as the Generator of Rotations

Orbital angular momentum is defined by $\hat{\mathbf L} = \hat{\mathbf r}\times\hat{\mathbf p}$, whose components are $\hat L_i = \varepsilon_{ijk}\hat x_j \hat p_k$. The canonical commutator $[\hat x_i,\hat p_j]=i\hbar\,\delta_{ij}$ turns these components into a closed algebra. For example, with $\hat L_x = \hat y\hat p_z-\hat z\hat p_y$ and $\hat L_y = \hat z\hat p_x-\hat x\hat p_z$, the mixed terms cancel and

$$
[\hat L_x,\hat L_y]
= \hat y[\hat p_z,\hat z]\hat p_x + \hat x[\hat z,\hat p_z]\hat p_y
= i\hbar\left(\hat x\hat p_y-\hat y\hat p_x\right)
= i\hbar\,\hat L_z .
$$

The same computation in cyclic order yields the compact relation

$$
[\hat L_i,\hat L_j] = i\hbar\,\varepsilon_{ijk}\hat L_k ,
$$

which is in fact the defining property of any angular momentum operator, orbital or intrinsic. Because distinct components do not commute, they cannot be diagonalized simultaneously. However, $\hat L^2=\hat L_x^2+\hat L_y^2+\hat L_z^2$ commutes with every $\hat L_i$, so $(\hat L^2,\hat L_z)$ can be diagonalized simultaneously; together with a radial label they form a complete set of commuting observables for a spinless particle.

## Ladder Operators and the Spectrum

Define the raising and lowering operators

$$
\hat L_\pm = \hat L_x \pm i\hat L_y ,
\qquad
[\hat L_z,\hat L_\pm] = \pm\hbar\,\hat L_\pm ,
\qquad
[\hat L^2,\hat L_\pm]=0 .
$$

A common eigenstate $|l,m\rangle$ satisfies

$$
\hat L^2|l,m\rangle = \hbar^2 l(l+1)\,|l,m\rangle,
\qquad
\hat L_z|l,m\rangle = \hbar m\,|l,m\rangle .
$$

Since $\hat L_\pm$ changes the eigenvalue of $\hat L_z$ by $\pm\hbar$ while preserving $l$, repeated raising must terminate. Writing $\hat L^2 = \hat L_z^2 + \hbar\hat L_z + \hat L_-\hat L_+$ and acting on the top state $|l,l\rangle$, where $\hat L_+|l,l\rangle=0$, gives

$$
\langle \hat L^2\rangle = \hbar^2 l^2 + \hbar^2 l = \hbar^2 l(l+1),
$$

which fixes the eigenvalue and shows that $-l \le m \le l$ in integer steps, with

$$
\hat L_\pm |l,m\rangle
= \hbar\sqrt{l(l+1)-m(m\pm 1)}\;|l,m\pm 1\rangle .
$$

## Spin and Addition of Angular Momentum

Intrinsic spin obeys the same algebra. For a spin-$\tfrac12$ particle, $\hat S_i = \tfrac{\hbar}{2}\sigma_i$ with the Pauli matrices

$$
\sigma_x = \begin{pmatrix}0&1\\1&0\end{pmatrix},
\qquad
\sigma_y = \begin{pmatrix}0&-i\\ i&0\end{pmatrix},
\qquad
\sigma_z = \begin{pmatrix}1&0\\0&-1\end{pmatrix},
$$

so that $[\hat S_i,\hat S_j]=i\hbar\,\varepsilon_{ijk}\hat S_k$ and the eigenstates $|\uparrow\rangle,|\downarrow\rangle$ have $m_s=\pm\tfrac12$.

For two spins the state space is the tensor product, and the total operator is $\hat{\mathbf J} = \hat{\mathbf S}_1\otimes\mathbb{I} + \mathbb{I}\otimes\hat{\mathbf S}_2$. The uncoupled basis $|m_1,m_2\rangle$ is related to the coupled basis $|J,M\rangle$ by Clebsch–Gordan coefficients. Starting from the stretched state and applying $\hat J_-=\hat S_{1-}+\hat S_{2-}$,

$$
|1,1\rangle = |\uparrow\uparrow\rangle,
\qquad
\hat J_-|1,1\rangle = \hbar\sqrt{2}\,|1,0\rangle
= \hbar\left(|\downarrow\uparrow\rangle+|\uparrow\downarrow\rangle\right),
$$

so that

$$
|1,0\rangle = \frac{1}{\sqrt2}\left(|\uparrow\downarrow\rangle+|\downarrow\uparrow\rangle\right),
\qquad
|0,0\rangle = \frac{1}{\sqrt2}\left(|\uparrow\downarrow\rangle-|\downarrow\uparrow\rangle\right),
$$

where the singlet $|0,0\rangle$ is the normalized state orthogonal to the triplet. The triplet $J=1$ is symmetric under exchange of the spins, while the singlet $J=0$ is antisymmetric—the simplest instance of the general rule $\mathbf{j}_1\otimes\mathbf{j}_2 = \bigoplus_{J=|j_1-j_2|}^{j_1+j_2}\mathbf{J}$.
