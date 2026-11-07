
# Dependent types

In Martin-Löf type theory the basic judgment is $a : A$, read "$a$ is an element of the type $A$". Types are not mere sets of points: in homotopy type theory a type is a space, an element $a : A$ is a point, and an identity proof $p : a =_{A} b$ is a path from $a$ to $b$.

## Functions and pairs

The dependent function type $\prod_{x:A} B(x)$ generalizes $A \to B$: its elements are functions sending each $x : A$ to an element of the type $B(x)$, which may depend on $x$. In a universe $\mathcal{U}_i$ its formation rule is

$$
\frac{\Gamma \vdash A : \mathcal{U}_i \qquad \Gamma,\; x : A \vdash B(x) : \mathcal{U}_i}{\Gamma \vdash \textstyle\prod_{x:A} B(x) : \mathcal{U}_i}
$$

It is introduced by $\lambda$-abstraction and eliminated by application:

$$
\frac{\Gamma,\; x : A \;\vdash\; b : B(x)}{\Gamma \;\vdash\; \lambda x.\, b \;:\; \textstyle\prod_{x:A} B(x)}
\qquad
\frac{\Gamma \;\vdash\; f : \textstyle\prod_{x:A} B(x) \qquad \Gamma \;\vdash\; a : A}{\Gamma \;\vdash\; f(a) : B(a)}
$$

The two rules are inverse in the sense of the computation equation $(\lambda x.\, b)(a) \equiv b[a/x]$. The ordinary function type is the constant family $A \to B \equiv \prod_{x:A} B$.

Dually, the dependent pair type $\sum_{x:A} B(x)$ has the same formation rule with $\sum$ in place of $\prod$. It is introduced by pairing and eliminated by projections:

$$
\frac{\Gamma \;\vdash\; a : A \qquad \Gamma \;\vdash\; b : B(a)}{\Gamma \;\vdash\; (a,b) : \textstyle\sum_{x:A} B(x)}
\qquad
\frac{\Gamma \;\vdash\; p : \textstyle\sum_{x:A} B(x)}{\Gamma \;\vdash\; \mathsf{pr}_1(p) : A}
$$

A term $p : \sum_{x:A} B(x)$ therefore behaves like an existential witness together with its certificate, and when $B$ is constant the type degenerates to the cartesian product $A \times B$.

## Propositions as types

Under the Curry–Howard correspondence, a proposition is a type and a proof of it is an element of that type. Conjunction is the product $A \times B$, disjunction the coproduct $A + B$, implication the function type $A \to B$, truth the unit type $\mathbf{1}$, and falsehood the empty type $\mathbf{0}$. Quantifiers become the dependent types above:

$$
\forall x{:}A.\; B(x) \;\rightsquigarrow\; \textstyle\prod_{x:A} B(x),
\qquad
\exists x{:}A.\; B(x) \;\rightsquigarrow\; \textstyle\sum_{x:A} B(x).
$$

The dictionary is exact: $\beta$-reduction corresponds to removing a detour in a natural-deduction proof, so type checking verifies proofs.

## Identity types and universes

For a type $A$ and points $x, y : A$ there is an identity type $x =_{A} y$, whose unique constructor is reflexivity:

$$
\frac{\Gamma \;\vdash\; a : A}{\Gamma \;\vdash\; \mathsf{refl}_a : a =_{A} a}
\qquad
\frac{
  \begin{array}{c}
  \Gamma,\, x : A,\, y : A,\, p : x =_{A} y \;\vdash\; C(x,y,p) \\[2pt]
  \Gamma,\, z : A \;\vdash\; c : C(z,z,\mathsf{refl}_z)
  \end{array}
}{
  \Gamma,\, x : A,\, y : A,\, p : x =_{A} y \;\vdash\; \mathsf{ind}_{=_{A}}(c;\,x,y,p) : C(x,y,p)
}
$$

The eliminator, called $J$ or path induction, says that to prove a family $C$ of statements about arbitrary identifications it suffices to handle the reflexive case. As a one-line derivation, symmetry of identity is obtained by taking $C(x,y,p) \equiv (y =_{A} x)$ and $c(z) \equiv \mathsf{refl}_z$; then $\mathsf{ind}_{=_{A}}(c; x,y,p) : y =_{A} x$ with computation rule $\mathsf{ind}_{=_{A}}(c; z,z,\mathsf{refl}_z) \equiv c(z)$.

Finally, types themselves live in a cumulative hierarchy of universes $\mathcal{U}_0 : \mathcal{U}_1 : \mathcal{U}_2 : \cdots$, each closed under the type formers. The hierarchy is essential: permitting $\mathcal{U} : \mathcal{U}$ would reintroduce Girard's paradox, so each formation rule records the universe in which its type lives.
