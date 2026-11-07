
# Vector Spaces, Linear Maps, and Rank–Nullity

A vector space is the coordinate-free content of $\mathbb{R}^{n}$. Fix a field $F$, here usually $F=\mathbb{R}$, and a set $V$ with an addition and a scalar multiplication. Then $V$ is a vector space when $(V,+)$ is an abelian group and, for all $\mathbf{u},\mathbf{v}\in V$ and $a,b\in F$,

$$ 1\mathbf{v}=\mathbf{v}, \qquad a(b\mathbf{v})=(ab)\mathbf{v}, \qquad a(\mathbf{u}+\mathbf{v})=a\mathbf{u}+a\mathbf{v}, \qquad (a+b)\mathbf{v}=a\mathbf{v}+b\mathbf{v}. $$

A subset closed under both operations is a subspace. A list is linearly independent when $\sum_{i}c_{i}\mathbf{v}_{i}=\mathbf{0}$ forces every $c_{i}=0$; a basis is an independent spanning list $\langle \vec{\beta}_{1},\dots,\vec{\beta}_{n}\rangle$, and the dimension $\dim V$ is the common length of all bases.

## Linear maps and their matrices

A map $h:V\to W$ is linear when $h(c_{1}\mathbf{v}_{1}+c_{2}\mathbf{v}_{2})=c_{1}h(\mathbf{v}_{1})+c_{2}h(\mathbf{v}_{2})$. Its null space and range space, $\mathcal{N}(h)=\{\mathbf{v}:h(\mathbf{v})=\mathbf{0}\}$ and $\mathcal{R}(h)=\{h(\mathbf{v}):\mathbf{v}\in V\}$, are subspaces of $V$ and $W$. Given bases $B=\langle \vec{\beta}_{1},\dots,\vec{\beta}_{n}\rangle$ and $D=\langle \vec{\delta}_{1},\dots,\vec{\delta}_{m}\rangle$, the representing matrix is fixed by $h(\vec{\beta}_{j})=\sum_{i=1}^{m}h_{i,j}\vec{\delta}_{i}$, vectors are carried by the product $H\,\mathrm{Rep}_{B}(\mathbf{v})$, and composition is matrix multiplication, $(HG)_{i,j}=\sum_{k}h_{i,k}g_{k,j}$.

## Rank plus nullity

The rank of $h$ is $\dim\mathcal{R}(h)$ and its nullity is $\dim\mathcal{N}(h)$. The counting theorem of the chapter is that the two exhaust the domain,

$$ \dim V=\dim\mathcal{N}(h)+\dim\mathcal{R}(h). $$

For the proof, extend a basis $\langle \vec{\beta}_{1},\dots,\vec{\beta}_{k}\rangle$ of $\mathcal{N}(h)$ to a basis of $V$. Then $\langle h(\vec{\beta}_{k+1}),\dots,h(\vec{\beta}_{n})\rangle$ is a basis of $\mathcal{R}(h)$: it spans, since the first $k$ terms of $\mathbf{v}=\sum_{i}c_{i}\vec{\beta}_{i}$ vanish under $h$; and a relation $\sum_{i>k}c_{i}h(\vec{\beta}_{i})=\mathbf{0}$ places $\sum_{i>k}c_{i}\vec{\beta}_{i}$ in $\mathcal{N}(h)$, so independence of the full basis forces every $c_{i}=0$. The rank is therefore $n-k$. In particular the rank never exceeds $\dim V$, with equality exactly when the null space is trivial, that is, when $h$ is one-to-one. As a check, differentiation $d/dx:\mathcal{P}_{3}\to\mathcal{P}_{3}$ has a one-dimensional null space, the constants, and range $\mathcal{P}_{2}$ of dimension three, and $4=1+3$.

## Eigenvalues

A linear map $t:V\to V$ has eigenvalue $\lambda$ when $t(\mathbf{v})=\lambda\mathbf{v}$ for some nonzero eigenvector $\mathbf{v}$. Over a basis this says $T-\lambda I$ is singular, so the eigenvalues are the roots of the characteristic polynomial

$$ p(x)=\det(T-xI)=\det\begin{pmatrix} a-x & b\\ c & d-x\end{pmatrix}=x^{2}-(a+d)x+(ad-bc). $$

The eigenspace $E_{\lambda}=\mathcal{N}(t-\lambda\,\mathrm{id})$ gathers the eigenvectors for $\lambda$ together with $\mathbf{0}$, and $t$ is diagonalizable exactly when $V$ has a basis of eigenvectors. If $P$ has those eigenvectors as columns, then $P^{-1}TP$ is diagonal. For $T=\begin{pmatrix}2&1\\1&2\end{pmatrix}$ one has $p(x)=(2-x)^{2}-1=x^{2}-4x+3$, so $\lambda=1,3$ with $E_{1}=\langle(1,-1)\rangle$ and $E_{3}=\langle(1,1)\rangle$; these eigenvectors are independent, and with $P=\begin{pmatrix}1&-1\\1&1\end{pmatrix}$ one gets $P^{-1}TP=\operatorname{diag}(1,3)$.
