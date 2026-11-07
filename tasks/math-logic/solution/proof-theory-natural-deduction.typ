= Two proof systems

Gentzen's 1935 dissertation introduced two formalizations of first-order logic that remain the reference points for structural proof theory. *Natural deduction* mirrors mathematical practice: each connective has introduction rules that build a formula and elimination rules that consume it, and assumptions may be discharged. *Sequent calculus* instead rewrites whole entailments $Gamma arrow.r.double Delta$, each connective handled by a left and a right rule.

== Natural deduction

Write $Gamma tack A$ for "there is a derivation of $A$ from the undischarged assumptions $Gamma$". The core rules of intuitionistic natural deduction are:

$
  frac(Gamma\, A tack B, Gamma tack A arrow.r B) arrow.r I wide frac(Gamma tack A arrow.r B wide Gamma tack A, Gamma tack B) arrow.r E wide frac(Gamma tack A wide Gamma tack B, Gamma tack A and B) and I wide frac(Gamma tack A and B, Gamma tack A) and E_1
$

$
  frac(Gamma tack A, Gamma tack A or B) or I_1 wide frac(Gamma tack A or B wide Gamma\, A tack C wide Gamma\, B tack C, Gamma tack C) or E wide frac(Gamma tack bot, Gamma tack A) bot E
$

Universal generalization carries the _eigenvariable condition_: from $Gamma tack A(x)$ infer $Gamma tack forall x thin A(x)$ only when $x$ is not free in $Gamma$, lest $forall x thin P(x)$ follow from the assumption $P(x)$.

A short derivation shows double-negation introduction, $tack A arrow.r not not A$:

$
  frac(frac(frac([A]^1 quad [not A]^2, bot) not E, not not A) not I^2, A arrow.r not not A) arrow.r I^1
$

The labels mark discharged assumptions; the conclusion depends on none.

== Sequent calculus and cut

A sequent $Gamma arrow.r.double Delta$ has a list of antecedents and a list of succedents, read as "the conjunction of $Gamma$ entails the disjunction of $Delta$". Logical rules apply only to the principal formula, for example

$
  frac(Gamma\, A arrow.r.double Delta wide Gamma arrow.r.double B\, Delta, Gamma arrow.r.double A arrow.r B\, Delta) arrow.r R wide frac(Gamma arrow.r.double A\, Delta wide Gamma\, B arrow.r.double Delta, Gamma\, A arrow.r B arrow.r.double Delta) arrow.r L
$

Adding the _cut_ rule encapsulates arbitrary lemmas:

$
  frac(Gamma arrow.r.double Delta\, A wide Gamma\, A arrow.r.double Delta, Gamma arrow.r.double Delta) "cut"
$

*Cut elimination theorem (Gentzen).* Every derivation in the sequent calculus can be effectively transformed into a derivation of the same end-sequent containing no application of cut. The proof is a double induction on the cut formula and on derivation height, pushing cuts upward until one premise is an axiom.

Two corollaries explain its centrality. The _subformula property_: a cut-free derivation mentions only subformulas of its end-sequent, giving consistency, since no cut-free derivation ends in $arrow.r.double bot$. And propositional derivability becomes decidable, since proof search need never guess an intermediate formula.

== Normalization

Natural deduction has an analogous result. A proof in which an introduction is immediately followed by the matching elimination contains a _detour_, for instance

$
  frac((frac(frac(dots.v, [A]^1 quad dots.v quad B), A arrow.r B) arrow.r I^1) wide frac(dots.v, A), B) arrow.r E arrow.r.long.bar frac(dots.v, B)
$

Contracting redexes terminates by strong normalization, and the normal form is unique up to the order of independent contractions. This is the proof-theoretic shadow of $beta$-reduction: a cut on $A arrow.r B$ becomes a detour on the corresponding function type.
