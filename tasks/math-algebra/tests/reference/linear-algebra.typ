= Vector Spaces, Linear Maps, and Rank–Nullity

A vector space is the coordinate-free content of $ℝ^n$. Fix a field $F$, here usually $F = ℝ$, and a set $V$ with an addition and a scalar multiplication. Then $V$ is a vector space when $(V, +)$ is an abelian group and, for all $bold(upright(u)), bold(upright(v)) in V$ and $a, b in F$,

$
  1 bold(upright(v)) = bold(upright(v)), wide a (b bold(upright(v))) = (a b) bold(upright(v)), wide a (bold(upright(u)) + bold(upright(v))) = a bold(upright(u)) + a bold(upright(v)), wide (a + b) bold(upright(v)) = a bold(upright(v)) + b bold(upright(v)).
$

A subset closed under both operations is a subspace. A list is linearly independent when $sum_i c_i bold(upright(v))_i = bold(upright(0))$ forces every $c_i = 0$; a basis is an independent spanning list $⟨arrow(beta)_1, dots, arrow(beta)_n⟩$, and the dimension $dim V$ is the common length of all bases.

== Linear maps and their matrices

A map $h : V arrow.r W$ is linear when $h(c_1 bold(upright(v))_1 + c_2 bold(upright(v))_2) = c_1 h(bold(upright(v))_1) + c_2 h(bold(upright(v))_2)$. Its null space and range space, $cal(N)(h) = {bold(upright(v)) : h(bold(upright(v))) = bold(upright(0))}$ and $cal(R)(h) = {h(bold(upright(v))) : bold(upright(v)) in V}$, are subspaces of $V$ and $W$. Given bases $B = ⟨arrow(beta)_1, dots, arrow(beta)_n⟩$ and $D = ⟨arrow(delta)_1, dots, arrow(delta)_m⟩$, the representing matrix is fixed by $h(arrow(beta)_j) = sum_(i=1)^m h_(i, j) arrow(delta)_i$, vectors are carried by the product $H thin "Rep"_(B)(bold(upright(v)))$, and composition is matrix multiplication, $(H G)_(i, j) = sum_k h_(i, k) g_(k, j)$.

== Rank plus nullity

The rank of $h$ is $dim cal(R)(h)$ and its nullity is $dim cal(N)(h)$. The counting theorem of the chapter is that the two exhaust the domain,

$
  dim V = dim cal(N)(h) + dim cal(R)(h).
$

For the proof, extend a basis $⟨arrow(beta)_1, dots, arrow(beta)_k⟩$ of $cal(N)(h)$ to a basis of $V$. Then $⟨h(arrow(beta)_(k+1)), dots, h(arrow(beta)_n)⟩$ is a basis of $cal(R)(h)$: it spans, since the first $k$ terms of $bold(upright(v)) = sum_i c_i arrow(beta)_i$ vanish under $h$; and a relation $sum_(i > k) c_i h(arrow(beta)_i) = bold(upright(0))$ places $sum_(i > k) c_i arrow(beta)_i$ in $cal(N)(h)$, so independence of the full basis forces every $c_i = 0$. The rank is therefore $n - k$. In particular the rank never exceeds $dim V$, with equality exactly when the null space is trivial, that is, when $h$ is one-to-one. As a check, differentiation $dif \/ dif x : cal(P)_3 arrow.r cal(P)_3$ has a one-dimensional null space, the constants, and range $cal(P)_2$ of dimension three, and $4 = 1 + 3$.

== Eigenvalues

A linear map $t : V arrow.r V$ has eigenvalue $lambda$ when $t(bold(upright(v))) = lambda bold(upright(v))$ for some nonzero eigenvector $bold(upright(v))$. Over a basis this says $T - lambda I$ is singular, so the eigenvalues are the roots of the characteristic polynomial

$
  p(x) = det(T - x I) = det mat(a - x, b; c, d - x) = x^2 - (a + d) x + (a d - b c).
$

The eigenspace $E_lambda = cal(N)(t - lambda thin upright("id"))$ gathers the eigenvectors for $lambda$ together with $bold(upright(0))$, and $t$ is diagonalizable exactly when $V$ has a basis of eigenvectors. If $P$ has those eigenvectors as columns, then $P^(-1) T P$ is diagonal. For $T = mat(2, 1; 1, 2)$ one has $p(x) = (2 - x)^2 - 1 = x^2 - 4 x + 3$, so $lambda = 1, 3$ with $E_1 = ⟨(1, -1)⟩$ and $E_3 = ⟨(1, 1)⟩$; these eigenvectors are independent, and with $P = mat(1, -1; 1, 1)$ one gets $P^(-1) T P = op("diag")(1, 3)$.
