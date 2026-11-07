= Euler Trails, Degrees, and the Handshake Lemma

A graph $G = (V, E)$ consists of a finite vertex set $V$ and an edge set $E$; each edge joins two vertices, and parallel edges are allowed, so $G$ may be a multigraph. The degree $deg(v)$ counts the edge-ends incident with $v$, a loop counting twice. A walk is a sequence $v_0, e_1, v_1, dots, e_k, v_k$ in which each edge $e_i$ joins $v_(i-1)$ to $v_i$. An Euler trail uses every edge exactly once, and an Euler circuit is an Euler trail with $v_0 = v_k$. The bridges of Königsberg form a connected multigraph whose four vertices all have odd degree, so the historical question is exactly whether that graph has an Euler trail.

The first constraint is arithmetic. Counting the two ends of every edge gives the handshake lemma

$
sum_(v in V) deg(v) = 2 abs(E) .
$

Reducing modulo $2$ shows that the number of vertices of odd degree must be even, so no graph has exactly one odd-degree vertex. The same identity gives $abs(E) = frac(1, 2) sum_v deg(v)$, and since every vertex of the complete graph $K_n$ has degree $n - 1$, we get

$
abs(E(K_n)) = binom(n, 2).
$

*Theorem.* Let $G$ be a connected multigraph. Then $G$ has an Euler circuit if and only if every vertex has even degree, and $G$ has an Euler trail that is not a circuit if and only if exactly two vertices have odd degree.

_Proof._ Suppose $v_0, e_1, v_1, dots, e_k, v_k$ is an Euler circuit. Each time the walk visits a vertex it uses one edge to arrive and another to leave, so the edges at that vertex pair up; because $v_0 = v_k$, the opening departure and the closing arrival pair up too. Hence every degree is even. For a trail from $s$ to $t != s$, the same pairing leaves exactly one unpaired edge at $s$ and one at $t$, so precisely those two vertices are odd.

Conversely, assume all degrees are even. Start anywhere and walk without repeating edges. The walk cannot get stuck in the middle: a vertex entered along an unused edge has another unused edge left, since its degree is even. Hence the walk stops only on returning to its start, giving a closed trail $C$. If unused edges remain, some vertex $x$ of $C$ is incident with one; walking from $x$ builds a second closed trail, and splicing at $x$ lengthens $C$. Repeating uses all edges and yields an Euler circuit. If only $s$ and $t$ are odd, add the edge $s t$, apply the circuit case, and delete it; the circuit splits into an Euler trail from $s$ to $t$. $square$

Trees illustrate the same counting: a connected acyclic graph on $n >= 1$ vertices has exactly $n - 1$ edges, and Cayley's formula counts exactly $n^(thin n - 2)$ labelled trees on a fixed vertex set of size $n$.
