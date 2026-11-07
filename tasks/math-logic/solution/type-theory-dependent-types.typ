= Dependent types

In Martin-Löf type theory the basic judgment is $a : A$, read "$a$ is an element of the type $A$". Types are not mere sets of points: in homotopy type theory a type is a space, an element $a : A$ is a point, and an identity proof $p : a attach(=, br: A) b$ is a path from $a$ to $b$.

== Functions and pairs

The dependent function type $product_(x:A) B(x)$ generalizes $A arrow.r B$: its elements are functions sending each $x : A$ to an element of the type $B(x)$, which may depend on $x$. In a universe $cal(U)_i$ its formation rule is

$
  frac(Gamma tack A : cal(U)_i wide Gamma\, x : A tack B(x) : cal(U)_i, Gamma tack product_(x:A) B(x) : cal(U)_i)
$

It is introduced by $lambda$-abstraction and eliminated by application:

$
  frac(Gamma\, x : A tack b : B(x), Gamma tack lambda x. thin b : product_(x:A) B(x)) wide frac(Gamma tack f : product_(x:A) B(x) wide Gamma tack a : A, Gamma tack f(a) : B(a))
$

The two rules are inverse in the sense of the computation equation $(lambda x. thin b)(a) equiv b[a slash x]$. The ordinary function type is the constant family $A arrow.r B equiv product_(x:A) B$.

Dually, the dependent pair type $sum_(x:A) B(x)$ has the same formation rule with $sum$ in place of $product$. It is introduced by pairing and eliminated by projections:

$
  frac(Gamma tack a : A wide Gamma tack b : B(a), Gamma tack (a, b) : sum_(x:A) B(x)) wide frac(Gamma tack p : sum_(x:A) B(x), Gamma tack sans(upright("pr"))_1(p) : A)
$

A term $p : sum_(x:A) B(x)$ therefore behaves like an existential witness together with its certificate, and when $B$ is constant the type degenerates to the cartesian product $A times B$.

== Propositions as types

Under the Curry–Howard correspondence, a proposition is a type and a proof of it is an element of that type. Conjunction is the product $A times B$, disjunction the coproduct $A + B$, implication the function type $A arrow.r B$, truth the unit type $bold(upright(1))$, and falsehood the empty type $bold(upright(0))$. Quantifiers become the dependent types above:

$
  forall x colon A. B(x) arrow.squiggly product_(x:A) B(x), quad quad exists x colon A. B(x) arrow.squiggly sum_(x:A) B(x).
$

The dictionary is exact: $beta$-reduction corresponds to removing a detour in a natural-deduction proof, so type checking verifies proofs.

== Identity types and universes

For a type $A$ and points $x, y : A$ there is an identity type $x attach(=, br: A) y$, whose unique constructor is reflexivity:

$
  frac(Gamma tack a : A, Gamma tack sans(upright("refl"))_a : a attach(=, br: A) a) wide frac(vec(delim: #none, Gamma\, thin x : A\, thin y : A\, thin p : x attach(=, br: A) y tack C(x, y, p), Gamma\, thin z : A tack c : C(z, z, sans(upright("refl"))_z)), Gamma\, thin x : A\, thin y : A\, thin p : x attach(=, br: A) y tack sans(upright("ind"))_(attach(=, br: A))(c; thin x, y, p) : C(x, y, p))
$

The eliminator, called $J$ or path induction, says that to prove a family $C$ of statements about arbitrary identifications it suffices to handle the reflexive case. As a one-line derivation, symmetry of identity is obtained by taking $C(x, y, p) equiv (y attach(=, br: A) x)$ and $c(z) equiv sans(upright("refl"))_z$; then $sans(upright("ind"))_(attach(=, br: A))(c; x, y, p) : y attach(=, br: A) x$ with computation rule $sans(upright("ind"))_(attach(=, br: A))(c; z, z, sans(upright("refl"))_z) equiv c(z)$.

Finally, types themselves live in a cumulative hierarchy of universes $cal(U)_0 : cal(U)_1 : cal(U)_2 : dots.c$, each closed under the type formers. The hierarchy is essential: permitting $cal(U) : cal(U)$ would reintroduce Girard's paradox, so each formation rule records the universe in which its type lives.
